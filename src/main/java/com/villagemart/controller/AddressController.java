package com.villagemart.controller;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.villagemart.model.Address;
import com.villagemart.model.User;
import com.villagemart.service.AddressService;

import jakarta.servlet.http.HttpSession;

@Controller
@RequestMapping("/checkout")
public class AddressController {

    @Autowired
    private AddressService addressService;

    // 🔐 Helper
    private User getLoggedUser(HttpSession session) {
        return (User) session.getAttribute("user");
    }

    // ================= ADDRESS LIST =================
    @GetMapping("/address")
    public String addressPage(
            @RequestParam(value = "productId", required = false) Long productId,
            @RequestParam(value = "fromCart", required = false) Boolean fromCart,
            HttpSession session,
            Model model) {

        User user = getLoggedUser(session);
        if (user == null) return "redirect:/login";

        // Buy-Now flow
        if (productId != null) {
            session.setAttribute("checkoutProductId", productId);
            session.removeAttribute("checkoutFromCart");
        }

        // Cart flow
        if (Boolean.TRUE.equals(fromCart)) {
            session.setAttribute("checkoutFromCart", true);
            session.removeAttribute("checkoutProductId");
        }

        List<Address> addresses = addressService.getAddressesByUser(user);
        model.addAttribute("addresses", addresses);

        return "address";
    }

    // ================= ADD FORM =================
    @GetMapping("/address/add")
    public String addAddressForm(HttpSession session, Model model) {

        if (getLoggedUser(session) == null) return "redirect:/login";

        model.addAttribute("address", new Address());

        // ✅ FIXED
        return "addressForm";
    }

    // ================= SAVE =================
    @PostMapping("/address/add")
    public String saveAddress(@ModelAttribute Address address,
                              HttpSession session,
                              RedirectAttributes ra) {

        User user = getLoggedUser(session);
        if (user == null) return "redirect:/login";

        address.setUser(user);
        Address saved = addressService.saveAddress(address);

        session.setAttribute("selectedAddressId", saved.getId());
        ra.addFlashAttribute("success", "Address added successfully");

        return "redirect:/checkout/address";
    }

    // ================= EDIT FORM =================
    @GetMapping("/address/edit/{id}")
    public String editAddress(@PathVariable Long id,
                              HttpSession session,
                              Model model) {

        User user = getLoggedUser(session);
        if (user == null) return "redirect:/login";

        Address address = addressService.getAddressById(id);

        if (address == null || !address.getUser().getId().equals(user.getId())) {
            return "redirect:/checkout/address";
        }

        model.addAttribute("address", address);

        // ✅ FIXED
        return "addressForm";
    }

    // ================= UPDATE =================
    @PostMapping("/address/update")
    public String updateAddress(@ModelAttribute Address formAddress,
                                HttpSession session,
                                RedirectAttributes ra) {

        User user = getLoggedUser(session);
        if (user == null) return "redirect:/login";

        Address dbAddress = addressService.getAddressById(formAddress.getId());

        if (dbAddress == null || !dbAddress.getUser().getId().equals(user.getId())) {
            return "redirect:/checkout/address";
        }

        dbAddress.setName(formAddress.getName());
        dbAddress.setPhone(formAddress.getPhone());
        dbAddress.setHouse(formAddress.getHouse());
        dbAddress.setCity(formAddress.getCity());
        dbAddress.setState(formAddress.getState());
        dbAddress.setPincode(formAddress.getPincode());

        addressService.updateAddress(dbAddress);

        session.setAttribute("selectedAddressId", dbAddress.getId());
        ra.addFlashAttribute("success", "Address updated successfully");

        return "redirect:/checkout/address";
    }

    // ================= DELETE =================
    @PostMapping("/address/delete")
    public String deleteAddress(@RequestParam Long addressId,
                                HttpSession session,
                                RedirectAttributes ra) {

        User user = getLoggedUser(session);
        if (user == null) return "redirect:/login";

        Address address = addressService.getAddressById(addressId);

        if (address == null || !address.getUser().getId().equals(user.getId())) {
            return "redirect:/checkout/address";
        }

        addressService.deleteAddress(addressId, user);
        ra.addFlashAttribute("success", "Address deleted successfully");

        return "redirect:/checkout/address";
    }

    // ================= SET DEFAULT =================
    @PostMapping("/address/set-default")
    public String setDefault(@RequestParam Long addressId,
                             HttpSession session,
                             RedirectAttributes ra) {

        User user = getLoggedUser(session);
        if (user == null) return "redirect:/login";

        addressService.setDefaultAddress(user, addressId);
        ra.addFlashAttribute("success", "Default address updated");

        return "redirect:/checkout/address";
    }

    // ================= SELECT ADDRESS (AJAX) =================
    @GetMapping("/select-address")
    @ResponseBody
    public void selectAddress(@RequestParam Long id,
                              HttpSession session) {

        User user = getLoggedUser(session);
        if (user == null) return;

        session.setAttribute("selectedAddressId", id);
    }
}
