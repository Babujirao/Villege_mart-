<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<jsp:include page="/WEB-INF/jsp/header.jsp" />

<style>
/* Reuses styles from login.jsp for consistency */
.reset-wrap {
    width: 380px;
    margin: 60px auto;
    background: var(--color-card-bg);
    padding: 24px;
    border-radius: 14px;
    box-shadow: var(--shadow-lg);
    text-align: center;
}
.reset-wrap h3 {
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
    transition: border-color 0.2s;
}
.input:focus {
    border-color: var(--color-primary);
}

.login-btn {
    width: 100%;
    padding: 14px;
    border-radius: 10px;
    background: linear-gradient(90deg, var(--color-success), #16a34a);
    color: white;
    font-weight: 800;
    border: none;
    cursor: pointer;
    margin-top: 15px;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}
.login-btn:hover {
    transform: translateY(-3px);
    box-shadow: 0 12px 30px rgba(34, 197, 94, 0.2);
}
@media (max-width: 450px) {
    .reset-wrap {
        width: 90%;
    }
}
</style>

<div class="reset-wrap">
<h3>Reset Password</h3>
<form action="${pageContext.request.contextPath}/reset-password" method="post">

    <input name="password" type="password" placeholder="New Password" required class="input"/>
    <input name="confirmPassword" type="password" placeholder="Confirm Password" required class="input"/>

    <c:if test="${not empty error}">
        <p style="color:var(--color-danger); margin-top: 10px;">${error}</p>
    </c:if>

    <button class="login-btn">Update Password</button>

</form>
</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />