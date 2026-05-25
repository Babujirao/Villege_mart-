<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<style>
/* 🎨 BEST STYLE: CSS Variables for easy theming (Dark Mode Prep) */
:root {
    --color-primary: #0ea5e9;
    --color-primary-dark: #06b6d4;
    --color-success: #22c55e;
    --color-danger: #ef4444;
    --color-background: #f5f7fa;
    --color-card-bg: white;
    --color-text: #07284a;
    --shadow-md: 0 8px 30px rgba(6, 20, 40, 0.06);
    --shadow-lg: 0 18px 50px rgba(6, 20, 40, 0.08);
}

body {
    font-family: 'Inter', sans-serif;
    background: var(--color-background);
    color: var(--color-text);
}

.navbar {
    background: linear-gradient(90deg, #1e293b, #0f172a);
    padding: 12px 22px;
    display: flex;
    align-items: center;
    justify-content: space-between;
    box-shadow: 0 4px 18px rgba(0,0,0,0.28);
    position: sticky;
    top: 0;
    z-index: 999;
    color: white;
}

.brand {
    font-size: 24px;
    font-weight: bold;
    color: white;
    text-decoration: none;
}

.nav-right {
    display: flex;
    gap: 18px;
    transition: transform 0.3s ease-out;
}

.nav-right a {
    color: white;
    text-decoration: none;
    font-size: 16px;
    padding: 8px 12px;
    border-radius: 8px;
}

.nav-right a:hover {
    background: rgba(255,255,255,0.18);
}

.menu-toggle {
    display: none;
    cursor: pointer;
    font-size: 24px;
    background: none;
    border: none;
    color: white;
}

@media (max-width: 768px) {
    .menu-toggle {
        display: block;
    }
    .nav-right {
        position: fixed;
        top: 0;
        right: 0;
        height: 100vh;
        width: 70%;
        max-width: 250px;
        background: #0f172a;
        flex-direction: column;
        padding: 80px 20px;
        transform: translateX(100%);
        box-shadow: -4px 0 10px rgba(0,0,0,0.4);
    }
    .nav-right.open {
        transform: translateX(0);
    }
    .nav-right a {
        width: 100%;
        padding: 12px;
        margin-bottom: 5px;
        border-bottom: 1px solid rgba(255,255,255,0.1);
    }
}
</style>

<header class="navbar">

    <a class="brand" href="${pageContext.request.contextPath}/home">
        🏪 Village Mart
    </a>

    <button class="menu-toggle" id="menuToggle">☰</button>

    <div class="nav-right" id="navRight">

        <!-- Not logged in -->
        <c:if test="${sessionScope.user == null and sessionScope.loginType == null}">
            <a href="${pageContext.request.contextPath}/select-admin">Admin</a>
            <a href="${pageContext.request.contextPath}/select-user">User</a>
        </c:if>

        <!-- Admin Login Page -->
        <c:if test="${sessionScope.user == null and sessionScope.loginType == 'ADMIN'}">
            <a href="${pageContext.request.contextPath}/login">Login</a>
        </c:if>

        <!-- User Login Page -->
        <c:if test="${sessionScope.user == null and sessionScope.loginType == 'USER'}">
            <a href="${pageContext.request.contextPath}/register">Register</a>
            <a href="${pageContext.request.contextPath}/login">Login</a>
        </c:if>

        <!-- ✅ USER MENU ONLY: Show HOME here -->
        <c:if test="${sessionScope.user != null and sessionScope.user.role eq 'USER'}">

            <a href="${pageContext.request.contextPath}/home">Home</a>  <!-- ADDED -->

            <a href="${pageContext.request.contextPath}/cart">Cart</a>
            <a href="${pageContext.request.contextPath}/watchlist">Watchlist</a>
            <a href="${pageContext.request.contextPath}/my-orders">My Orders</a>
            <a href="${pageContext.request.contextPath}/profile">Profile</a>
            <a href="${pageContext.request.contextPath}/logout">Logout</a>
        </c:if>

        <!-- ADMIN MENU (NO HOME HERE) -->
        <c:if test="${sessionScope.user != null and sessionScope.user.role eq 'ADMIN'}">
            <a href="${pageContext.request.contextPath}/admin/dashboard">Dashboard</a>
            <a href="${pageContext.request.contextPath}/profile">Profile</a>
            <a href="${pageContext.request.contextPath}/logout">Logout</a>
        </c:if>

    </div>

</header>

<script>
document.getElementById('menuToggle').onclick = function() {
    const navRight = document.getElementById('navRight');
    navRight.classList.toggle('open');
    this.innerHTML = navRight.classList.contains('open') ? '✕' : '☰';
};
</script>
