<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>   

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Forgot Password</title>
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<style>
:root {
    --primary-color: #0ea5e9;
    --success-color: #22c55e;
    --error-color: #ef4444;
    --bg-color: #f1f5f9;
    --card-bg: #ffffff;
}

body {
    margin: 0;
    padding: 0;
    font-family: "Segoe UI", sans-serif;
    background: linear-gradient(135deg, #0ea5e9, #2563eb);
    min-height: 100vh;
    display: flex;
    align-items: center;
    justify-content: center;
}

.form-container {
    background: var(--card-bg);
    padding: 35px 30px;
    border-radius: 12px;
    width: 100%;
    max-width: 400px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    animation: fadeIn 0.6s ease-out;
}

.form-container h3 {
    text-align: center;
    margin-bottom: 25px;
    color: #1f2933;
}

.input {
    width: 100%;
    padding: 12px 14px;
    font-size: 15px;
    border: 1px solid #cbd5e1;
    border-radius: 8px;
    margin-bottom: 18px;
    transition: 0.3s;
}

.input:focus {
    border-color: var(--primary-color);
    outline: none;
    box-shadow: 0 0 0 3px rgba(14, 165, 233, 0.2);
}

.login-btn {
    width: 100%;
    padding: 12px;
    background: var(--primary-color);
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 16px;
    font-weight: 600;
    cursor: pointer;
    transition: 0.3s;
}

.login-btn:hover {
    background: #0284c7;
    transform: translateY(-1px);
}

.message {
    margin-top: 15px;
    text-align: center;
    font-weight: 600;
}

.success-msg {
    color: var(--success-color);
}

.error-msg {
    color: var(--error-color);
}

@keyframes fadeIn {
    from {
        opacity: 0;
        transform: translateY(15px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@media (max-width: 480px) {
    .form-container {
        margin: 15px;
        padding: 30px 22px;
    }
}
</style>

</head>
<body>

<div class="form-container">
    <form action="${pageContext.request.contextPath}/send-otp" method="post">
        <h3>Forgot Password</h3>

        <input 
            name="email" 
            type="email" 
            placeholder="Enter your registered email" 
            required 
            class="input"/>

        <button type="submit" class="login-btn">Send OTP</button>

        <c:if test="${not empty msg}">
            <p class="message success-msg">${msg}</p>
        </c:if>

        <c:if test="${not empty error}">
            <p class="message error-msg">${error}</p>
        </c:if>
    </form>
</div>

</body>
</html>
