<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/header.jsp" />

<style>
.cart-container {
    width: 90%;
    max-width: 1100px;
    margin: 30px auto;
    background: white;
    padding: 25px;
    border-radius: 14px;
    box-shadow: 0 8px 25px rgba(0,0,0,0.08);
}
.cart-title {
    text-align: center;
    font-size: 26px;
    font-weight: bold;
    margin-bottom: 25px;
}
.cart-table {
    width: 100%;
    border-collapse: collapse;
}
.cart-table th, .cart-table td {
    padding: 14px;
    text-align: center;
    border-bottom: 1px solid #e2e8f0;
}
.cart-table th {
    background: #f1f5f9;
    font-weight: bold;
}
.cart-img {
    width: 80px;
    height: 80px;
    border-radius: 10px;
    object-fit: cover;
}
.qty-box {
    display: flex;
    justify-content: center;
    align-items: center;
    gap: 8px;
}
.qty-btn {
    padding: 6px 10px;
    border-radius: 6px;
    background: #e2e8f0;
    text-decoration: none;
    color: black;
    font-weight: bold;
}
.qty-btn:hover { background: #cbd5e1; }
.remove-btn {
    padding: 6px 12px;
    color: white;
    background: #ef4444;
    border-radius: 8px;
    text-decoration: none;
    font-weight: bold;
}
.remove-btn:hover { background: #dc2626; }
.buy-btn {
    padding: 14px 18px;
    background: #22c55e;
    color: white;
    border-radius: 10px;
    font-size: 18px;
    font-weight: bold;
    text-decoration: none;
}
.total-box {
    text-align:right;
    margin-top:20px;
    font-size:20px;
    font-weight:bold;
}
</style>

<div class="cart-container">

    <h2 class="cart-title">🛒 Cart</h2>

    <!-- EMPTY CART -->
    <c:if test="${empty cartItems}">
        <h3 style="text-align:center; color:#6b7280;">
            Your cart is empty.
        </h3>
    </c:if>

    <!-- CART ITEMS -->
    <c:if test="${not empty cartItems}">

        <table class="cart-table">
            <tr>
                <th>Image</th>
                <th>Name</th>
                <th>Model</th>
                <th>Price</th>
                <th>Qty</th>
                <th>Total</th>
                <th>Remove</th>
            </tr>

            <c:set var="grandTotal" value="0" />

            <c:forEach items="${cartItems}" var="c">
                <tr>
                    <td>
                        <img src="${pageContext.request.contextPath}/uploads/${c.productImage}"
                             class="cart-img"
                             onerror="this.src='${pageContext.request.contextPath}/images/no_image.png'">
                    </td>

                    <td>${c.productName}</td>
                    <td>${c.productModel}</td>
                    <td>₹${c.unitPrice}</td>

                    <td>
                        <div class="qty-box">
                            <!-- DECREASE -->
                            <a class="qty-btn"
                               href="${pageContext.request.contextPath}/cart/updateQty?pid=${c.productId}&action=dec">
                               −
                            </a>

                            <span>${c.quantity}</span>

                            <!-- INCREASE -->
                            <a class="qty-btn"
                               href="${pageContext.request.contextPath}/cart/updateQty?pid=${c.productId}&action=inc">
                               +
                            </a>
                        </div>
                    </td>

                    <td>
                        ₹${c.totalPrice}
                        <c:set var="grandTotal" value="${grandTotal + c.totalPrice}" />
                    </td>

                    <td>
                        <a class="remove-btn"
                           href="${pageContext.request.contextPath}/cart/remove?pid=${c.productId}">
                           Remove
                        </a>
                    </td>
                </tr>
            </c:forEach>
        </table>

        <div class="total-box">
            Grand Total: ₹${grandTotal}
        </div>

        <div style="text-align:right; margin-top:20px;">
            <a class="buy-btn"
               href="${pageContext.request.contextPath}/checkout/address?fromCart=true">
                Proceed to Buy →
            </a>
        </div>

    </c:if>

</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
