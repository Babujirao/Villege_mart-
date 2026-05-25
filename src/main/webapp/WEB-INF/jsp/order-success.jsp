<%@ page contentType="text/html; charset=UTF-8"%>

<jsp:include page="/WEB-INF/jsp/header.jsp" />

<style>
.success-box {
    max-width: 600px;
    margin: 60px auto;
    background: #ffffff;
    padding: 30px;
    border-radius: 12px;
    text-align: center;
    box-shadow: 0 4px 18px rgba(0,0,0,0.15);
}
.success-icon {
    font-size: 60px;
    color: #22c55e;
}
.btn-link {
    display: inline-block;
    margin-top: 20px;
    padding: 12px 18px;
    background: #0ea5e9;
    color: white;
    border-radius: 8px;
    text-decoration: none;
    font-weight: 600;
}
</style>

<div class="success-box">

    <div class="success-icon">✔</div>

    <h2>Your Order Has Been Placed!</h2>

    <p style="color:#6b7280; font-size:16px;">
        Thank you for shopping with VillageMart.
    </p>

    <a href="${pageContext.request.contextPath}/my-orders" class="btn-link">
        View My Orders
    </a>

    <br><br>

    <a href="${pageContext.request.contextPath}/home" 
       style="color:#0ea5e9; text-decoration:none; font-size:16px;">
       Continue Shopping →
    </a>
</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
