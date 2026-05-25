<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<jsp:include page="/WEB-INF/jsp/header.jsp"/>

<!-- 🔐 LOGIN CHECK -->
<c:if test="${sessionScope.user == null}">
    <script>
        window.location.href = "${pageContext.request.contextPath}/login";
    </script>
</c:if>

<!-- ===================== SEARCH BAR ===================== -->
<div style="
    display:flex;
    justify-content:center;
    gap:12px;
    padding:18px;
    background:white;
    position:sticky;
    top:60px;
    z-index:998;
    box-shadow:0 4px 12px rgba(0,0,0,0.08);
">
    <input 
        type="text" 
        id="searchInput" 
        placeholder="🔍 Search product name..."
        onkeyup="filterProducts()"
        style="width:320px;padding:12px;border-radius:10px;border:1px solid #d1d5db;">
</div>

<!-- ===================== CSS ===================== -->
<style>
.products-table {
    width:100%;
    border-collapse:collapse;
    background:white;
    border-radius:12px;
    box-shadow:0 4px 12px rgba(0,0,0,0.08);
}
.products-table th, .products-table td {
    padding:14px;
    text-align:center;
    border-bottom:1px solid #f1f5f9;
}
.products-table th {
    background:#f1f5f9;
    font-weight:700;
}
.products-table tr:hover {
    background:#fcfdfe;
}
.zoom-img {
    width:90px;
    height:90px;
    object-fit:cover;
    border-radius:8px;
    transition:0.3s;
}
.zoom-img:hover {
    transform:scale(1.6);
}
.table-wrap {
    width:95%;
    max-width:1200px;
    margin:25px auto;
}
.add-btn {
    display:inline-block;
    padding:10px 18px;
    background:#0284c7;
    color:white;
    font-weight:700;
    border-radius:8px;
    text-decoration:none;
    margin-bottom:15px;
}
</style>

<h2 style="text-align:center;margin-top:25px;"> Product List</h2>

<div class="table-wrap">

    <!-- ✅ ADMIN: ADD PRODUCT -->
    <c:if test="${sessionScope.user.role eq 'ADMIN'}">
        <a href="${pageContext.request.contextPath}/products/add" class="add-btn">
            ➕ Add New Product
        </a>
    </c:if>

    <!-- ===================== PRODUCT TABLE ===================== -->
    <table class="products-table" id="productTable">
        <tr>
            <th>Image</th>
            <th>Name</th>
            <th>Model</th>
            <th>Price</th>
            <th>Qty</th>
            <th>Action</th>
        </tr>

        <c:forEach items="${products}" var="p">
            <tr>
                <td>
                    <img src="${pageContext.request.contextPath}/uploads/${p.pimage}"
                         class="zoom-img"
                         onerror="this.src='${pageContext.request.contextPath}/images/no_image.png'">
                </td>

                <td>${p.pname}</td>
                <td>${p.pmodel}</td>
                <td><strong>₹${p.pprice}</strong></td>
                <td>${p.pquantity}</td>

                <td>
                    <!-- ADMIN -->
                    <c:if test="${sessionScope.user.role eq 'ADMIN'}">
                        <a href="${pageContext.request.contextPath}/products/edit/${p.pid}"
                           style="color:#2563eb;font-weight:700;">Edit</a>
                        |
                        <a href="${pageContext.request.contextPath}/products/delete/${p.pid}"
                           onclick="return confirm('Delete product?')"
                           style="color:#dc2626;font-weight:700;">Delete</a>
                    </c:if>

                    <!-- USER -->
                    <c:if test="${sessionScope.user.role eq 'USER'}">
                        <a href="${pageContext.request.contextPath}/cart/add?productId=${p.pid}"
                           style="padding:6px 12px;background:#facc15;border-radius:8px;color:black;font-weight:700;text-decoration:none;">
                            🛒 Cart
                        </a>
                        <a href="${pageContext.request.contextPath}/checkout/address?productId=${p.pid}"
                           style="padding:6px 12px;background:#22c55e;border-radius:8px;color:white;font-weight:700;text-decoration:none;">
                            ⚡ Buy
                        </a>
                    </c:if>
                </td>
            </tr>
        </c:forEach>
    </table>

    <!-- 🔙 BACK TO DASHBOARD (ADMIN ONLY – TEXT STYLE) -->
    <c:if test="${sessionScope.user.role eq 'ADMIN'}">
        <div style="margin:25px 0;">
            <a href="${pageContext.request.contextPath}/admin/dashboard"
               style="color:#4f46e5;font-size:18px;font-weight:600;text-decoration:none;">
                ← Back to Dashboard
            </a>
        </div>
    </c:if>

</div>

<!-- ===================== SEARCH SCRIPT ===================== -->
<script>
function filterProducts() {
    let search = document.getElementById("searchInput").value.toLowerCase();
    document.querySelectorAll("#productTable tr").forEach((row, i) => {
        if (i === 0) return;
        row.style.display =
            row.cells[1].innerText.toLowerCase().includes(search) ? "" : "none";
    });
}
</script>

<jsp:include page="/WEB-INF/jsp/footer.jsp"/>
