<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<style>
.step {
    display:flex;
    gap:20px;
    margin-bottom:15px;
}
.step div {
    padding:10px 15px;
    border-radius:6px;
    background:#f1f5f9;
}
.done {
    background:#22c55e !important;
    color:white;
}
</style>

<h2 style="text-align:center;">Order Tracking</h2>

<div style="max-width:700px; margin:auto;">

    <h3>Order ID: ${order.orderId}</h3>
    <p><b>Delivery Address:</b> ${order.fullAddress}</p>

    <h3>Status Timeline</h3>

    <div class="step">
        <div class="${order.status != 'PLACED' ? 'done' : 'done'}">Order Placed</div>
    </div>

    <div class="step">
        <div class="${order.status == 'SHIPPED' || order.status == 'OUT_FOR_DELIVERY' || order.status == 'DELIVERED' ? 'done' : ''}">
            Shipped
        </div>
    </div>

    <div class="step">
        <div class="${order.status == 'OUT_FOR_DELIVERY' || order.status == 'DELIVERED' ? 'done' : ''}">
            Out For Delivery
        </div>
    </div>

    <div class="step">
        <div class="${order.status == 'DELIVERED' ? 'done' : ''}">
            Delivered
        </div>
    </div>

</div>
