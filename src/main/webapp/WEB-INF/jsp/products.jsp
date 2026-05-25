<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<jsp:include page="/WEB-INF/jsp/header.jsp" />

<!-- 🔐 SECURITY CHECK -->
<c:if test="${sessionScope.user == null}">
	<script>
        window.location.href = "${pageContext.request.contextPath}/login";
    </script>
</c:if>

<!-- ===================== SEARCH BAR ===================== -->
<div
	style="display: flex; justify-content: center; align-items: center; gap: 12px; padding: 18px; background: white; position: sticky; top: 60px; z-index: 998; box-shadow: 0 4px 12px rgba(0, 0, 0, 0.08);">
	<input type="text" id="searchInput"
		placeholder="🔍 Search product name..." onkeyup="filterCards()"
		style="width: 320px; padding: 12px; border-radius: 10px; border: 1px solid #d1d5db; font-size: 15px; outline: none;">
	<button onclick="filterCards()"
		style="padding: 12px 22px; border-radius: 10px; border: none; background: #2563eb; color: white; font-weight: 700; cursor: pointer;">
		Search</button>
</div>

<!-- ===================== STYLES ===================== -->
<style>
.card-grid {
	max-width: 1300px;
	margin: 30px auto;
	display: grid;
	grid-template-columns: repeat(auto-fill, minmax(260px, 1fr));
	gap: 22px;
}

.product-card {
	background: white;
	border-radius: 18px;
	padding: 14px;
	box-shadow: 0 6px 18px rgba(0, 0, 0, 0.08);
	transition: 0.3s;
	position: relative;
}

.product-card:hover {
	transform: translateY(-6px);
	box-shadow: 0 18px 35px rgba(0, 0, 0, 0.15);
}

.card-img {
	width: 100%;
	height: 220px;
	object-fit: contain;
	background: #f1f5f9;
	border-radius: 14px;
}

/* BADGE */
.badge {
	position: absolute;
	top: 12px;
	left: 12px;
	background: #0ea5e9;
	color: white;
	font-size: 12px;
	padding: 4px 10px;
	border-radius: 6px;
	font-weight: 700;
}

/* WISHLIST */
.wishlist {
    position: absolute;
    top: 12px;
    right: 12px;
    font-size: 20px;
    cursor: pointer;
    color: #cbd5f5;
    text-decoration: none;
    transition: 0.3s;
}

.wishlist:hover {
    color: #ef4444;
    transform: scale(1.2);
}


.card-body {
	padding: 10px;
}

.card-title {
	font-weight: 700;
	font-size: 15px;
	margin-top: 10px;
}

.card-model {
	color: #64748b;
	font-size: 13px;
}

/* RATING */
.rating {
	display: flex;
	align-items: center;
	gap: 6px;
	margin: 6px 0;
}

.rating-box {
	background: #16a34a;
	color: white;
	padding: 2px 6px;
	border-radius: 6px;
	font-size: 13px;
	font-weight: bold;
}

.review-count {
	font-size: 13px;
	color: #64748b;
}

/* PRICE */
.card-price {
	color: #16a34a;
	font-size: 18px;
	font-weight: 800;
}

.card-old {
	text-decoration: line-through;
	color: #94a3b8;
	font-size: 13px;
	margin-left: 6px;
}

.card-off {
	color: #059669;
	font-size: 13px;
	font-weight: 700;
}

.card-actions {
	display: flex;
	justify-content: center;
	gap: 10px;
	margin-top: 12px;
}

.btn {
	padding: 8px 14px;
	border-radius: 10px;
	font-weight: bold;
	font-size: 14px;
	text-decoration: none;
}

.btn-cart {
	background: #facc15;
	color: black;
}

.btn-buy {
	background: #22c55e;
	color: white;
}

.btn-edit {
	background: #2563eb;
	color: white;
}

.btn-delete {
	background: #dc2626;
	color: white;
}
</style>

<h2 style="text-align: center;">🛍 Product List</h2>

<!-- ===================== PRODUCT CARDS ===================== -->
<div class="card-grid" id="cardGrid">

	<c:forEach items="${products}" var="p">
		<div class="product-card" data-name="${p.pname}">

			<span class="badge">Bestseller</span>
			
			 <a href="${pageContext.request.contextPath}/watchlist/add?productId=${p.pid}"
				class="wishlist" title="Add to Watchlist"> ❤️ </a> 
				
				<img src="${pageContext.request.contextPath}/uploads/${p.pimage}"
				class="card-img"
				onerror="this.src='${pageContext.request.contextPath}/images/no_image.png'">

			<div class="card-body">
				<div class="card-title">${p.pname}</div>
				<div class="card-model">${p.pmodel}</div>

				<div class="rating">
					<div class="rating-box">4.4 ★</div>
					<div class="review-count">(24,031)</div>
				</div>

				<div>
					<span class="card-price">₹${p.pprice}</span> <span class="card-old">₹${p.pprice + 1200}</span>
					<span class="card-off">23% off</span>
				</div>

				<div style="font-size: 13px;">Stock: ${p.pquantity}</div>

				<!-- ADMIN -->
				<c:if test="${sessionScope.user.role eq 'ADMIN'}">
					<div class="card-actions">
						<a
							href="${pageContext.request.contextPath}/products/edit/${p.pid}"
							class="btn btn-edit">✏ Edit</a> <a
							href="${pageContext.request.contextPath}/products/delete/${p.pid}"
							class="btn btn-delete"
							onclick="return confirm('Delete product?')">🗑 Delete</a>
					</div>
				</c:if>

				<!-- USER -->
				<c:if test="${sessionScope.user.role eq 'USER'}">
					<div class="card-actions">
						<a
							href="${pageContext.request.contextPath}/cart/add?productId=${p.pid}"
							class="btn btn-cart">🛒 Cart</a> <a
							href="${pageContext.request.contextPath}/checkout/address?productId=${p.pid}"
							class="btn btn-buy">⚡ Buy</a>
					</div>
				</c:if>
			</div>
		</div>
	</c:forEach>

</div>

<!-- 🔙 BACK TO DASHBOARD (ADMIN ONLY) -->
<c:if test="${sessionScope.user.role eq 'ADMIN'}">
	<div style="margin: 30px auto; max-width: 1300px;">
		<a href="${pageContext.request.contextPath}/admin/dashboard"
			style="color: #4f46e5; font-size: 16px; font-weight: 600; text-decoration: none;">
			← Back to Dashboard </a>
	</div>
</c:if>

<!-- ===================== SEARCH SCRIPT ===================== -->
<script>
function filterCards() {
    let filter = document.getElementById("searchInput").value.toLowerCase();
    document.querySelectorAll(".product-card").forEach(card => {
        let name = card.getAttribute("data-name").toLowerCase();
        card.style.display = name.includes(filter) ? "" : "none";
    });
}
</script>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
