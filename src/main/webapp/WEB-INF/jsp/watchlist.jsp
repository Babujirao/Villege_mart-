<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/header.jsp"/>

<style>
.grid {
    max-width:1200px;
    margin:40px auto;
    display:grid;
    grid-template-columns:repeat(auto-fill,minmax(260px,1fr));
    gap:20px;
}
.card {
    background:white;
    border-radius:16px;
    padding:15px;
    box-shadow:0 10px 25px rgba(0,0,0,0.08);
    text-align:center;
}
.card img {
    width:100%;
    height:220px;
    object-fit:contain;
    background:#f1f5f9;
    border-radius:12px;
}
.price {
    color:#16a34a;
    font-weight:700;
    font-size:18px;
}
.actions {
    display:flex;
    justify-content:center;
    gap:10px;
    margin-top:12px;
}
.btn {
    padding:8px 14px;
    border-radius:10px;
    font-weight:bold;
    text-decoration:none;
    font-size:14px;
}
.cart { background:#facc15; color:black; }
.remove { background:#dc2626; color:white; }
</style>

<h2 style="text-align:center;">❤️ My Watchlist</h2>

<c:if test="${empty watchlist}">
    <p style="text-align:center;color:gray;">Your watchlist is empty</p>
</c:if>

<div class="grid">

<c:forEach items="${watchlist}" var="w">
    <div class="card">

        <img src="${pageContext.request.contextPath}/uploads/${w.product.pimage}"
             onerror="this.src='${pageContext.request.contextPath}/images/no_image.png'">

        <h4>${w.product.pname}</h4>
        <div class="price">₹${w.product.pprice}</div>

        <div class="actions">
            <!-- 🛒 ADD TO CART -->
            <a class="btn cart"
               href="${pageContext.request.contextPath}/cart/add?productId=${w.product.pid}">
               🛒 Cart
            </a>

             <!-- 🗑 REMOVE -->
            <a href="${pageContext.request.contextPath}/watchlist/remove?productId=${w.product.pid}"
               class="btn btn-delete"
               onclick="return confirm('Remove from watchlist?')">
               ❌ Remove
            </a>
        </div>

    </div>
</c:forEach>

</div>
<div style="
    max-width:1200px;
    margin:40px auto 20px;
    padding-left:10px;
    text-align:left;
">
    <a href="${pageContext.request.contextPath}/products"
       style="
           color:#2563eb;
           font-size:16px;
           font-weight:600;
           text-decoration:none;
           display:inline-flex;
           align-items:center;
           gap:6px;
       "
       onmouseover="this.style.textDecoration='underline'"
       onmouseout="this.style.textDecoration='none'">
        ← Back to Products
    </a>
</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp"/>
