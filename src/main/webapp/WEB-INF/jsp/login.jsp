<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/header.jsp" />

<c:if test="${not empty success}">
    <div style="
        background:#ecfdf5;
        color:#16a34a;
        border-left:4px solid var(--color-success);
        padding:12px;
        margin:10px auto;
        max-width:600px;
        border-radius:8px;
        font-weight:bold;
        text-align:center;
        box-shadow:var(--shadow-md);
    ">
        ${success}
    </div>
</c:if>

<style>
.auth-wrap {
    width: 380px;
    margin: 46px auto;
    background: var(--color-card-bg);
    padding: 24px;
    border-radius: 14px;
    box-shadow: var(--shadow-lg);
    animation: pop .4s cubic-bezier(0.2, 0.8, 0.4, 1.2); /* 💨 BEST ANIMATION: Smoother, slightly bouncy pop */
}

.auth-wrap h2 {
    margin: 0 0 16px;
    color: var(--color-text);
    text-align: center;
}

.input {
    width: 100%;
    padding: 14px;
    border-radius: 10px;
    border: 1px solid #d1d5db;
    margin: 8px 0;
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
    background: linear-gradient(90deg, var(--color-primary-dark), var(--color-primary));
    color: white;
    font-weight: 800;
    border: none;
    cursor: pointer;
    margin-top: 15px;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}

.login-btn:hover {
    transform: translateY(-4px); /* 💨 BEST ANIMATION: Button hover lift */
    box-shadow: 0 15px 35px rgba(6, 90, 120, 0.2);
}

@keyframes pop {
    from {opacity: 0; transform: scale(.9);}
    to {opacity: 1; transform: scale(1);}
}

.error {
    color: var(--color-danger);
    font-size: 13px;
    margin-bottom: 10px;
}

/* 📱 BEST RESPONSIVENESS: Full width on small screens */
@media (max-width: 450px) {
    .auth-wrap {
        width: 90%;
        margin: 30px auto;
        padding: 20px;
    }
}
</style>

<div class="auth-wrap">
    <h2>Welcome back</h2>

    <form action="${pageContext.request.contextPath}/login" method="post">
        <input class="input" name="email" type="email" placeholder="Email" required />
        <input class="input" name="password" type="password" placeholder="Password" required />

        <c:if test="${not empty error}">
            <div class="error">${error}</div>
        </c:if>

        <button class="login-btn">Login</button>
    </form>

    <p style="margin-top: 15px; font-size: 14px; text-align:center;">
        <a href="${pageContext.request.contextPath}/forgot-password"
           style="color:var(--color-primary); font-weight:600; text-decoration:none;">
           Forgot Password?
        </a>
    </p>

    <c:if test="${sessionScope.loginType == 'USER'}">
        <p style="margin-top: 10px; font-size: 14px; text-align:center; color:#555;">
            New here?
            <a href="${pageContext.request.contextPath}/register" 
               style="color:var(--color-primary); font-weight:600; text-decoration:none;">
               Create account
            </a>
        </p>
    </c:if>

</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />