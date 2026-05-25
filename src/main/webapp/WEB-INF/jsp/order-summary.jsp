<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<jsp:include page="/WEB-INF/jsp/header.jsp" />

<style>
.summary-box {
    max-width: 900px;
    margin: 30px auto;
    background: #ffffff;
    padding: 30px;
    border-radius: 14px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.15);
}

.step-header {
    display: flex;
    justify-content: space-between;
    font-size: 16px;
    margin-bottom: 25px;
    font-weight: 700;
}

.address-block {
    padding: 18px;
    border: 1px solid #e5e7eb;
    background: #f8fafc;
    border-radius: 10px;
    margin-bottom: 25px;
}

.address-block h3 {
    margin-bottom: 8px;
}

.product-item {
    display: flex;
    gap: 18px;
    margin-bottom: 20px;
    align-items: center;
}

.product-item img {
    width: 90px;
    height: 90px;
    object-fit: contain;
    border-radius: 8px;
    background: #f3f4f6;
}

.price-row {
    display: flex;
    justify-content: space-between;
    margin: 8px 0;
    font-size: 15px;
}

.total-row {
    display: flex;
    justify-content: space-between;
    font-size: 22px;
    font-weight: 700;
    margin-top: 10px;
}

.continue-btn {
    width: 100%;
    padding: 16px;
    background: #fbbf24;
    border: none;
    border-radius: 10px;
    font-size: 18px;
    font-weight: bold;
    cursor: pointer;
    margin-top: 25px;
    transition: 0.2s;
}

.continue-btn:hover {
    background: #f59e0b;
}
</style>

<div class="summary-box">

    <h2>Order Summary</h2>

    <!-- ================= STEPS ================= -->
    <div class="step-header">
        <span style="color:green;">✔ Address</span>
        <span style="border-bottom:3px solid #0ea5e9; color:#0ea5e9;">
            2️⃣ Summary
        </span>
        <span style="color:#6b7280;">3️⃣ Payment</span>
    </div>

    <!-- ================= ADDRESS ================= -->
    <div class="address-block">
        <h3>Deliver To</h3>

        <p><strong>${selectedAddress.name}</strong></p>

        <p>
            ${selectedAddress.house},
            ${selectedAddress.city},
            ${selectedAddress.state} - ${selectedAddress.pincode}
        </p>

        <p><b>Phone:</b> ${selectedAddress.phone}</p>

        <a href="${pageContext.request.contextPath}/checkout/address"
           style="float:right; color:#0ea5e9; font-weight:600;">
            Change Address
        </a>

        <div style="clear:both;"></div>
    </div>

    <!-- ================= CART ITEMS ================= -->
    <c:forEach var="item" items="${cart}">
        <div class="product-item">

            <img src="${pageContext.request.contextPath}/uploads/${item.productImage}"
                 onerror="this.src='${pageContext.request.contextPath}/images/no_image.png'" />

            <div>
                <strong>${item.productName}</strong><br>
                <small>${item.productModel}</small><br><br>

                Qty: ${item.quantity}<br>

                <span style="color:green; font-size:18px;">
                    ₹${item.totalPrice}
                </span>
            </div>

        </div>
    </c:forEach>

    <hr>

    <!-- ================= PRICE DETAILS ================= -->
    <div class="price-row">
        <span>Subtotal</span>
        <span>₹${subtotal}</span>
    </div>

    <div class="price-row">
        <span>Packaging Fee</span>
        <span>₹${packaging}</span>
    </div>

    <div class="price-row">
        <span>GST (5%)</span>
        <span>₹${gst}</span>
    </div>

    <div class="price-row">
        <span>Delivery Charges</span>
        <span>
            <c:choose>
                <c:when test="${delivery == 0}">
                    <span style="color:green;">FREE</span>
                </c:when>
                <c:otherwise>
                    ₹${delivery}
                </c:otherwise>
            </c:choose>
        </span>
    </div>

    <hr>

    <div class="total-row">
        <span>Total Amount</span>
        <span>₹${grandTotal}</span>
    </div>

    <!-- ================= CONTINUE ================= -->
    <form action="${pageContext.request.contextPath}/checkout/payment" method="get">
        <button class="continue-btn">
            Continue to Payment →
        </button>
    </form>

</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
