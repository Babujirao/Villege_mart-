<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="/WEB-INF/jsp/header.jsp" />

<style>
.verify-wrap {
    width: 380px;
    margin: 60px auto;
    background: var(--color-card-bg);
    padding: 24px;
    border-radius: 14px;
    box-shadow: var(--shadow-lg);
    text-align: center;
}
.verify-wrap h3 {
    margin-top: 0;
    color: var(--color-text);
    font-size: 24px;
}
.input {
    width: 100%;
    padding: 14px;
    border-radius: 10px;
    border: 1px solid #d1d5db;
    margin: 10px 0;
    box-sizing: border-box;
    text-align: center;
    font-size: 18px;
}
.otp-btn {
    width: 100%;
    padding: 14px;
    border-radius: 10px;
    background: linear-gradient(90deg, var(--color-primary-dark), var(--color-primary));
    color: white;
    font-weight: 800;
    border: none;
    cursor: pointer;
    margin-top: 15px;
    transition: transform 0.3s ease;
}
.otp-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 12px 30px rgba(6, 90, 120, 0.2);
}
@media (max-width: 450px) {
    .verify-wrap {
        width: 90%;
    }
}
</style>

<div class="verify-wrap">
<form action="${pageContext.request.contextPath}/verify-otp" method="post">

    <h3>Verify OTP</h3>
    <p style="color: #64748b; font-size: 14px;">A one-time password has been sent to your email.</p>

    <input name="otp" placeholder="Enter 6-digit OTP" required class="input" maxlength="6" />

    <button class="otp-btn">Verify OTP</button>

    <c:if test="${not empty error}">
        <p style="color:var(--color-danger); margin-top: 10px;">${error}</p>
    </c:if>

</form>
</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />