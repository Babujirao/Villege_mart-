<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/header.jsp"/>

<style>
/* 💅 BEST STYLE: Modern Table */
.order-table {
    width: 90%;
    max-width: 1000px;
    margin: 20px auto;
    border-collapse: collapse;
    background: var(--color-card-bg);
    box-shadow: var(--shadow-md);
    border-radius: 12px;
    overflow: hidden;
}
.order-table th, .order-table td {
    padding: 15px;
    text-align: left;
    border-bottom: 1px solid #f1f5f9;
}
.order-table th {
    background: #f1f5f9;
    color: var(--color-text);
    font-size: 14px;
    text-transform: uppercase;
    font-weight: 700;
}
.order-table tr:hover {
    background: #fcfdfe;
}
.status-badge {
    padding: 5px 10px;
    border-radius: 6px;
    font-size: 12px;
    font-weight: bold;
}
.status-badge.DELIVERED {
    background: #d1fae5;
    color: var(--color-success);
}
.status-badge.PENDING, .status-badge.PROCESSING {
    background: #fef3c7;
    color: #f59e0b;
}
.status-badge.CANCELLED {
    background: #fee2e2;
    color: var(--color-danger);
}
.invoice-link {
    color: var(--color-primary);
    text-decoration: none;
    font-weight: 600;
}

/* 📱 BEST RESPONSIVENESS: Stack table rows on small screens */
@media (max-width: 600px) {
    .order-table, .order-table thead, .order-table tbody, .order-table th, .order-table td, .order-table tr { 
		display: block; 
	}
	.order-table thead tr { 
		position: absolute;
		top: -9999px;
		left: -9999px;
	}
	.order-table tr { border: 1px solid #ccc; margin-bottom: 10px; border-radius: 8px;}
	.order-table td { 
		border: none;
		border-bottom: 1px solid #eee; 
		position: relative;
		padding-left: 50%; 
		text-align: right;
	}
	.order-table td:before { 
		position: absolute;
		top: 50%;
        transform: translateY(-50%);
		left: 10px;
		width: 40%; 
		padding-right: 10px; 
		white-space: nowrap;
		text-align: left;
		font-weight: bold;
        color: #475569;
	}
	.order-table td:nth-of-type(1):before { content: "Order ID"; }
	.order-table td:nth-of-type(2):before { content: "Total"; }
	.order-table td:nth-of-type(3):before { content: "Status"; }
	.order-table td:nth-of-type(4):before { content: "Invoice"; }
}
</style>

<h2 style="text-align:center; margin-top: 30px; color:var(--color-text);">My Order History</h2>

<table class="order-table">
<thead>
<tr>
    <th>Order ID</th>
    <th>Total</th>
    <th>Status</th>
    <th>Invoice</th>
</tr>
</thead>

<tbody>
<c:forEach items="${orders}" var="o">
<tr>
    <td>${o.orderId}</td>
    <td>₹${o.totalAmount}</td>
    <td>
        <span class="status-badge ${o.status}">${o.status}</span>
    </td>
    <td>
        <a href="${pageContext.request.contextPath}/invoice/${o.id}" class="invoice-link">
            Download Invoice
        </a>
    </td>
</tr>
</c:forEach>
</tbody>
</table>

<jsp:include page="/WEB-INF/jsp/footer.jsp"/>