<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/header.jsp"/>

<style>
.payment-box {
    max-width: 500px;
    margin: 50px auto;
    background: #ffffff;
    padding: 30px;
    border-radius: 16px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.15);
    animation: slideUp 0.6s ease-out;
}

.payment-box h2 {
    text-align: center;
    margin-bottom: 20px;
}

.amount {
    text-align: center;
    font-size: 22px;
    font-weight: bold;
    color: green;
    margin-bottom: 25px;
}

.payment-option {
    display: block;
    margin: 10px 0;
    font-size: 16px;
}

button {
    width: 100%;
    padding: 14px;
    margin-top: 20px;
    background: #16a34a;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 18px;
    font-weight: 600;
    cursor: pointer;
    transition: 0.2s;
}

button:hover {
    background: #15803d;
    transform: translateY(-2px);
}

@keyframes slideUp {
    from {
        transform: translateY(30px);
        opacity: 0;
    }
    to {
        transform: translateY(0);
        opacity: 1;
    }
}
</style>

<div class="payment-box">

    <!-- ❌ Prevent page load if amount missing -->
    <c:if test="${empty totalAmount}">
        <p style="color:red; text-align:center;">
            Invalid checkout session. Please try again.
        </p>
        <a href="/checkout/address">Go Back</a>
    </c:if>

    <c:if test="${not empty totalAmount}">

        <form action="${pageContext.request.contextPath}/place-order"
              method="post"
              onsubmit="return validateOrder()">

            <input type="hidden" name="totalAmount" value="${totalAmount}" />

            <h2>Final Step</h2>

            <div class="amount">
                Total Payable: ₹${totalAmount}
            </div>

            <h3>Select Payment Method</h3>

            <label class="payment-option">
                <input type="radio" name="paymentMethod" value="COD" required>
                Cash on Delivery
            </label>

            <label class="payment-option">
                <input type="radio" name="paymentMethod" value="CARD">
                Credit / Debit Card
            </label>

            <label class="payment-option">
                <input type="radio" name="paymentMethod" value="NETBANKING">
                Net Banking
            </label>

            <label class="payment-option">
                <input type="radio" name="paymentMethod" value="UPI">
                UPI (GPay / PhonePe / Paytm)
            </label>

            <button type="submit">✅ Place Order</button>

        </form>

    </c:if>

</div>

<script>
function validateOrder() {
    // backend will still validate, this is UX only
    return true;
}
</script>

<jsp:include page="/WEB-INF/jsp/footer.jsp"/>
