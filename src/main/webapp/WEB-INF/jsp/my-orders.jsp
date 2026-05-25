<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>
<jsp:include page="/WEB-INF/jsp/header.jsp" />
<style>
body {
    background: #f5f5f5;
    font-family: Arial, sans-serif;
}

.orders-container {
    max-width: 900px;
    margin: 30px auto;
}

.order-card {
    background: #ffffff;
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
    margin-bottom: 25px;
}

.order-header {
    display: flex;
    justify-content: space-between;
    font-size: 17px;
    font-weight: bold;
}

.order-status {
    padding: 5px 12px;
    border-radius: 20px;
    font-size: 14px;
    font-weight: bold;
}

.status-PLACED { background: #dbeafe; color:#1d4ed8; }
.status-SHIPPED { background: #e0f2fe; color:#0284c7; }
.status-OUT_FOR_DELIVERY { background:#fef9c3; color:#ca8a04; }
.status-DELIVERED { background:#dcfce7; color:#16a34a; }
.status-CANCELLED { background:#fee2e2; color:#dc2626; }

.address-box {
    background:#f8fafc;
    padding:15px;
    border-radius:8px;
    margin-top:10px;
    font-size: 14px;
}

.item-box {
    display: flex;
    gap:18px;
    margin-top:15px;
    padding-bottom:12px;
    border-bottom:1px solid #e5e7eb;
}

.item-box img {
    width:90px;
    height:90px;
    object-fit:cover;
    border-radius:8px;
}

.track-btn {
    padding:10px 18px;
    background:#0ea5e9;
    color:white;
    border-radius:6px;
    font-weight:bold;
    text-decoration:none;
}
.track-btn:hover {
    background:#0284c7;
}
</style>


<h2 style="text-align:center; margin-top:20px;">My Orders</h2>

<div class="orders-container">

<c:if test="${empty orders}">
    <h3 style="text-align:center; color:#6b7280;">You have no orders yet.</h3>
</c:if>

<c:forEach var="o" items="${orders}">

    <div class="order-card">

        <!-- ORDER HEADER -->
        <div class="order-header">
            <span>Order ID: ${o.orderId}</span>
            <span class="order-status status-${o.status}">
                ${o.status}
            </span>
        </div>

        <!-- ADDRESS -->
        <div class="address-box">
            <b>Deliver to:</b><br>
            ${o.fullAddress}
        </div>

        <!-- ITEMS LIST -->
        <h4 style="margin-top:18px;">Items:</h4>

        <c:forEach var="i" items="${o.items}">
            <div class="item-box">
                <img src="${pageContext.request.contextPath}/uploads/${i.productImage}" />

                <div>
                    <b>${i.productName}</b><br>
                    <small>${i.productModel}</small><br><br>
                    Qty: ${i.quantity}<br>
                    Price: ₹${i.price}
                </div>
            </div>
        </c:forEach>

        <h3 style="margin-top:18px;">Total: ₹${o.totalAmount}</h3>

        <a href="${pageContext.request.contextPath}/track-order/${o.id}" class="track-btn">
            Track Order →
        </a>
<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<style>
body {
    background: #f5f6f8;
    font-family: Arial, sans-serif;
}

.track-container {
    max-width: 900px;
    margin: 30px auto;
    background: #ffffff;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
}

/* ---------- ORDER HEADER ---------- */
.order-header {
    display: flex;
    justify-content: space-between;
    font-size: 18px;
    font-weight: bold;
}

/* ---------- PROGRESS BAR ---------- */
.progress-wrapper {
    margin: 40px 0;
    display: flex;
    justify-content: space-between;
    position: relative;
}

.progress-line {
    position: absolute;
    top: 22px;
    left: 50px;
    right: 50px;
    height: 4px;
    background: #d1d5db;
    z-index: 1;
}

.progress-fill {
    position: absolute;
    top: 22px;
    left: 50px;
    height: 4px;
    background: #22c55e;
    z-index: 2;
    transition: width 0.4s ease;
}

.step {
    text-align: center;
    width: 25%;
    z-index: 3;
}

.step-icon {
    width: 40px;
    height: 40px;
    background: #d1d5db;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    margin: auto;
    font-weight: bold;
    color: white;
}

.step.completed .step-icon {
    background: #22c55e;
}

.step-label {
    margin-top: 8px;
    font-size: 14px;
}

/* ---------- PRODUCT BOX ---------- */
.product-box {
    display: flex;
    gap: 15px;
    margin-top: 25px;
    padding-bottom: 15px;
}

.product-box img {
    width: 110px;
    height: 110px;
    object-fit: cover;
    border-radius: 10px;
}

/* ---------- ADDRESS BOX ---------- */
.address-box {
    background: #f1f5f9;
    padding: 15px;
    border-radius: 10px;
    margin-top: 20px;
}

.back-btn {
    padding: 10px 18px;
    background: #0ea5e9;
    color: white;
    border-radius: 8px;
    font-weight: bold;
    text-decoration: none;
}
.back-btn:hover {
    background: #0284c7;
}
</style>


<div class="track-container">

    <div class="order-header">
        <span>Order ID: ${order.orderId}</span>
        <span>Status: <b>${order.status}</b></span>
    </div>

    <hr style="margin: 20px 0;">


    <!-- ================================
         ORDER TRACKING PROGRESS BAR
         ================================ -->
    <div class="progress-wrapper">

        <!-- Progress Line Background -->
        <div class="progress-line"></div>

        <!-- Dynamic Progress Fill -->
        <c:set var="status" value="${order.status}" />

        <div class="progress-fill"
             style="
                width: 
                <c:choose>
                    <c:when test='${status == "PLACED"}'>0%</c:when>
                    <c:when test='${status == "SHIPPED"}'>33%</c:when>
                    <c:when test='${status == "OUT_FOR_DELIVERY"}'>66%</c:when>
                    <c:when test='${status == "DELIVERED"}'>100%</c:when>
                </c:choose>;
            ">
        </div>

        <!-- Steps -->
        <div class="step ${status == 'PLACED' || status == 'SHIPPED' || status == 'OUT_FOR_DELIVERY' || status == 'DELIVERED' ? 'completed' : ''}">
            <div class="step-icon">1</div>
            <div class="step-label">Order Placed</div>
        </div>

        <div class="step ${status == 'SHIPPED' || status == 'OUT_FOR_DELIVERY' || status == 'DELIVERED' ? 'completed' : ''}">
            <div class="step-icon">2</div>
            <div class="step-label">Shipped</div>
        </div>

        <div class="step ${status == 'OUT_FOR_DELIVERY' || status == 'DELIVERED' ? 'completed' : ''}">
            <div class="step-icon">3</div>
            <div class="step-label">Out for Delivery</div>
        </div>

        <div class="step ${status == 'DELIVERED' ? 'completed' : ''}">
            <div class="step-icon">4</div>
            <div class="step-label">Delivered</div>
        </div>

    </div>


    <!-- ================================
         PRODUCT DETAILS
         ================================ -->
    <h3>Items in Order</h3>

    <c:forEach var="i" items="${order.items}">
        <div class="product-box">
            <img src="${pageContext.request.contextPath}/uploads/${i.productImage}">
            <div>
                <b>${i.productName}</b><br>
                <small>${i.productModel}</small><br><br>
                Qty: ${i.quantity}<br>
                Price: ₹${i.price}
            </div>
        </div>
    </c:forEach>


    <!-- ================================
         DELIVERY ADDRESS
         ================================ -->
    <div class="address-box">
        <h4>Delivery Address</h4>
        ${order.fullAddress}
    </div>


    <br>

    <a href="${pageContext.request.contextPath}/my-orders" class="back-btn">
        ← Back to My Orders
    </a>

</div>

    </div>

</c:forEach>

</div>
<jsp:include page="/WEB-INF/jsp/footer.jsp" />
