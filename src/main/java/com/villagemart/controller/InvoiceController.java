package com.villagemart.controller;

import java.io.File;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;

import com.villagemart.model.Orders;
import com.villagemart.service.InvoiceService;
import com.villagemart.service.OrderService;

import jakarta.persistence.criteria.Order;

@Controller
public class InvoiceController {

    @Autowired
    private InvoiceService invoiceService;

    @Autowired
    private OrderService orderService;

    // ✅ AUTO-GENERATE & OPEN PDF IN BROWSER
    @GetMapping("/invoice/{id}")
    public String invoice(@PathVariable Long id) throws Exception {

        Orders order = orderService.findById(id);

        // ✅ Ensure invoices folder exists
        String dir = "src/main/webapp/invoices/";
        new File(dir).mkdirs();

        String path = dir + "invoice_" + id + ".pdf";

        invoiceService.generateInvoice(order, path);

        // ✅ Redirect to display PDF
        return "redirect:/invoices/invoice_" + id + ".pdf";
    }
}
