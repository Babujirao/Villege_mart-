<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/header.jsp"/>

<c:if test="${sessionScope.user == null or sessionScope.user.role ne 'ADMIN'}">
    <script>
        window.location.href = "${pageContext.request.contextPath}/login";
    </script>
</c:if>

<!-- 🔥 GOOGLE FONT -->
<link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;700;800&display=swap" rel="stylesheet">

<style>
    :root {
        --primary: #6366f1;
        --secondary: #8b5cf6;
        --bg-glass: rgba(255,255,255,0.78);
        --border-glass: rgba(255,255,255,0.6);
        --shadow: 0 20px 45px rgba(0,0,0,0.12);
        --text-dark: #1f2937;
        --text-muted: #6b7280;
    }

    body {
        font-family: 'Inter', sans-serif;
        background: #f3f4f6;
        background-image:
            radial-gradient(at 0% 0%, rgba(99,102,241,0.15) 0, transparent 50%),
            radial-gradient(at 100% 0%, rgba(139,92,246,0.15) 0, transparent 50%);
        min-height: 100vh;
    }

    .dashboard-container {
        max-width: 1100px;
        margin: 70px auto;
        padding: 50px;
        border-radius: 28px;
        background: var(--bg-glass);
        backdrop-filter: blur(14px);
        border: 1px solid var(--border-glass);
        box-shadow: var(--shadow);
        animation: fadeIn 0.8s ease;
    }

    .dashboard-header {
        text-align: center;
        margin-bottom: 45px;
    }

    .dashboard-header h2 {
        font-size: 2.8rem;
        font-weight: 800;
        background: linear-gradient(135deg, var(--primary), var(--secondary));
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
    }

    .dashboard-header p {
        color: var(--text-muted);
        font-size: 1rem;
        margin-top: 8px;
    }

    .stats-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(240px, 1fr));
        gap: 28px;
    }

    .stat-card {
        background: white;
        border-radius: 20px;
        padding: 32px 20px;
        text-align: center;
        text-decoration: none;
        color: inherit;
        transition: all 0.35s ease;
        box-shadow: 0 8px 25px rgba(0,0,0,0.08);
        border: 1px solid transparent;
    }

    .stat-card:hover {
        transform: translateY(-10px) scale(1.03);
        box-shadow: 0 25px 50px rgba(99,102,241,0.25);
        border-color: var(--primary);
    }

    .stat-icon {
        font-size: 2.8rem;
        margin-bottom: 14px;
    }

    .stat-label {
        font-size: 0.85rem;
        font-weight: 700;
        color: var(--text-muted);
        text-transform: uppercase;
        letter-spacing: 1.5px;
    }

    .stat-number {
        font-size: 2.4rem;
        font-weight: 800;
        margin-top: 8px;
        color: var(--text-dark);
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(30px); }
        to { opacity: 1; transform: translateY(0); }
    }
</style>

<div class="dashboard-container">
    <div class="dashboard-header">
        <h2>Admin Dashboard</h2>
        <p>Welcome back, Administrator</p>
    </div>

    <div class="stats-grid">

        <!-- USERS -->
        <a href="${pageContext.request.contextPath}/admin/users" class="stat-card">
            <span class="stat-icon">👤</span>
            <div class="stat-label">Total Users</div>
            <div class="stat-number" data-target="${totalUsers}">0</div>
        </a>

        <!-- PRODUCTS -->
        <a href="${pageContext.request.contextPath}/products" class="stat-card">
            <span class="stat-icon">📦</span>
            <div class="stat-label">Total Products</div>
            <div class="stat-number" data-target="${totalProducts}">0</div>
        </a>

        <!-- ORDERS -->
        <a href="${pageContext.request.contextPath}/admin/orders" class="stat-card">
            <span class="stat-icon">🛒</span>
            <div class="stat-label">Total Orders</div>
            <div class="stat-number" data-target="${totalOrders}">0</div>
        </a>

        <!-- REVENUE -->
        <a href="${pageContext.request.contextPath}/admin/revenue" class="stat-card">
            <span class="stat-icon">💰</span>
            <div class="stat-label">Total Revenue</div>
            <div class="stat-number" data-prefix="₹" data-target="${totalRevenue}">0</div>
        </a>

    </div>
</div>

<script>
document.addEventListener("DOMContentLoaded", () => {
    document.querySelectorAll(".stat-number").forEach(counter => {
        const target = +counter.dataset.target;
        const prefix = counter.dataset.prefix || "";
        let count = 0;
        const step = Math.max(1, target / 150);

        const animate = () => {
            if (count < target) {
                count += step;
                counter.innerText = prefix + Math.floor(count);
                requestAnimationFrame(animate);
            } else {
                counter.innerText = prefix + target;
            }
        };
        animate();
    });
});
</script>

<jsp:include page="/WEB-INF/jsp/footer.jsp"/>
