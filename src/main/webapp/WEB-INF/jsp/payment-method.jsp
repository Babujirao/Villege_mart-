<%@ page contentType="text/html; charset=UTF-8"%>

<jsp:include page="/WEB-INF/jsp/header.jsp" />

<style>
.box {
    max-width: 600px;
    margin: 40px auto;
    background: white;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 4px 15px rgba(0,0,0,0.15);
}
.pay-option {
    padding: 15px;
    border: 1px solid #ccc;
    border-radius: 8px;
    margin-bottom: 15px;
    cursor: pointer;
}
.pay-btn {
    width: 100%;
    padding: 14px;
    background: #22c55e;
    color: white;
    font-size: 18px;
    border-radius: 8px;
    font-weight: bold;
}
</style>

<div class="box">
    <h2>Select Payment Method</h2>

    <div class="pay-option">
        <input type="radio" name="pay" checked> Cash on Delivery (COD)
    </div>

    <div class="pay-option">
        <input type="radio" name="pay"> UPI / GPay / PhonePe
    </div>

    <div class="pay-option">
        <input type="radio" name="pay"> Credit / Debit Card
    </div>

    <form action="${pageContext.request.contextPath}/checkout/place-order" method="post">
        <button class="pay-btn">Place Order</button>
    </form>
</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
