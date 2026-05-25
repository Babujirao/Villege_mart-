<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/header.jsp"/>

<c:if test="${sessionScope.user == null || sessionScope.user.role ne 'ADMIN'}">
    <script>window.location.href='${pageContext.request.contextPath}/login';</script>
</c:if>

<h2 style="text-align:center; margin-top:30px;">🛒 Order Details</h2>

<div style="width:95%; max-width:1200px; margin:30px auto;">

<table style="width:100%; border-collapse:collapse; background:white;
              box-shadow:0 5px 15px rgba(0,0,0,0.08); border-radius:12px;">
    <tr style="background:#f1f5f9;">
        <th style="padding:14px;">Order ID</th>
        <th>User</th>
        <th>Total</th>
        <th>Payment</th>
        <th>Status</th>
        <th>Date</th>
    </tr>

    <c:forEach items="${orders}" var="o">
        <tr style="text-align:center; border-bottom:1px solid #e5e7eb;">
            <td style="padding:12px;">${o.orderId}</td>
            <td>${o.user.name}</td>
            <td>₹${o.totalAmount}</td>
            <td>${o.paymentMethod}</td>
            <td><strong>${o.status}</strong></td>
            <td>${o.createdAt}</td>
        </tr>
    </c:forEach>
</table>

<!-- BACK -->
<div style="text-align:center; margin:40px;">
    <a href="${pageContext.request.contextPath}/admin/dashboard"
       style="padding:14px 30px; background:#6366f1; color:white;
              border-radius:30px; text-decoration:none; font-weight:700;">
        ⬅ Back to Dashboard
    </a>
</div>

</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp"/>
