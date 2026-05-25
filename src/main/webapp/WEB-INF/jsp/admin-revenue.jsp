<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<jsp:include page="/WEB-INF/jsp/header.jsp"/>

<style>
    :root {
        --primary: #4f46e5;
        --secondary: #0f766e;
        --bg-light: #f8fafc;
        --card-bg: #ffffff;
        --text-main: #1e293b;
        --shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.1), 0 8px 10px -6px rgba(0, 0, 0, 0.1);
    }

    body {
        background-color: var(--bg-light);
        font-family: 'Inter', sans-serif;
        color: var(--text-main);
    }

    .admin-container {
        width: 95%;
        max-width: 1100px;
        margin: 50px auto;
        animation: fadeInUp 0.8s ease-out;
    }

    /* Total Revenue Card */
    .revenue-card {
        background: linear-gradient(135deg, #0f766e 0%, #14b8a6 100%);
        color: white;
        padding: 40px;
        border-radius: 24px;
        text-align: center;
        box-shadow: var(--shadow);
        margin-bottom: 40px;
        transition: transform 0.3s ease;
    }

    .revenue-card:hover {
        transform: translateY(-5px);
    }

    .revenue-card h2 {
        font-weight: 400;
        font-size: 1.2rem;
        opacity: 0.9;
        margin: 0;
    }

    .revenue-amount {
        font-size: 3.5rem;
        font-weight: 800;
        margin-top: 10px;
        letter-spacing: -1px;
    }

    /* Modern Table Styling */
    .table-container {
        background: var(--card-bg);
        border-radius: 16px;
        box-shadow: var(--shadow);
        overflow: hidden; /* Rounds the table corners */
        overflow-x: auto; /* Responsive scroll */
    }

    table {
        width: 100%;
        border-collapse: collapse;
        min-width: 600px;
    }

    th {
        background: #f1f5f9;
        padding: 16px;
        text-align: left;
        font-size: 0.85rem;
        text-transform: uppercase;
        letter-spacing: 0.05em;
        color: #64748b;
    }

    td {
        padding: 16px;
        border-bottom: 1px solid #f1f5f9;
        transition: background 0.2s;
    }

    tr:hover td {
        background: #f8fafc;
    }

    /* Status Badges */
    .status-pill {
        padding: 4px 12px;
        border-radius: 99px;
        font-size: 0.8rem;
        font-weight: 600;
        background: #e2e8f0;
    }

    /* Animations */
    @keyframes fadeInUp {
        from { opacity: 0; transform: translateY(20px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .back-link {
        display: inline-block;
        margin-top: 25px;
        color: var(--primary);
        text-decoration: none;
        font-weight: 600;
        transition: transform 0.2s;
    }

    .back-link:hover {
        transform: translateX(-5px);
    }

    /* Responsive adjustments */
    @media (max-width: 600px) {
        .revenue-amount { font-size: 2.5rem; }
        .admin-container { margin: 20px auto; }
    }
</style>

<c:if test="${sessionScope.user == null || sessionScope.user.role ne 'ADMIN'}">
    <script>
        window.location.href = "${pageContext.request.contextPath}/login";
    </script>
</c:if>

<div class="admin-container">

    <div class="revenue-card">
        <h2>Total Revenue</h2>
        <div class="revenue-amount">₹ ${totalRevenue}</div>
    </div>

    <div class="table-container">
        <table>
            <thead>
                <tr>
                    <th>Order ID</th>
                    <th>Status</th>
                    <th>Amount</th>
                    <th>Date</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="o" items="${orders}">
                    <tr>
                        <td style="font-weight: 600; color: #4f46e5;">#${o.orderId}</td>
                        <td><span class="status-pill">${o.status}</span></td>
                        <td>₹ ${o.totalAmount}</td>
                        <td style="color: #64748b;">${o.orderDate}</td>
                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <a href="${pageContext.request.contextPath}/admin/dashboard" class="back-link">
        ← Back to Dashboard
    </a>

</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp"/>