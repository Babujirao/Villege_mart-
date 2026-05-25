<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<jsp:include page="/WEB-INF/jsp/header.jsp" />

<style>
:root {
    --primary:#0ea5e9;
    --secondary:#06b6d4;
    --border:#dfe3e9;
    --shadow:0 15px 30px rgba(0,0,0,0.08);
}

body {
    background:#f4f7fb;
    font-family: "Segoe UI", sans-serif;
}

/* FORM BOX */
.form-box {
    max-width:550px;
    margin:40px auto;
    padding:35px;
    background:white;
    border-radius:20px;
    border:1px solid #eee;
    box-shadow:var(--shadow);
    animation:fadeIn .4s ease-out;
}

@keyframes fadeIn {
    from { opacity:0; transform:translateY(10px); }
    to   { opacity:1; transform:translateY(0); }
}

.form-box h2 {
    text-align:center;
    color:var(--primary);
    font-size:1.8rem;
    font-weight:700;
    margin-bottom:25px;
}

/* INPUTS */
.input, select.input, textarea.input {
    width:100%;
    padding:14px;
    margin:10px 0;
    border-radius:12px;
    border:1px solid var(--border);
    background:#fbfcfe;
    font-size:1rem;
}

.input:focus {
    border-color:var(--primary);
    box-shadow:0 0 0 3px rgba(14,165,233,0.35);
    outline:none;
}

textarea.input {
    height:110px;
}

/* BUTTON */
.btn {
    width:100%;
    padding:15px;
    margin-top:20px;
    border-radius:12px;
    background:linear-gradient(135deg, var(--secondary), var(--primary));
    color:white;
    font-size:1.1rem;
    font-weight:700;
    border:none;
    cursor:pointer;
}
.btn:hover {
    transform:translateY(-2px);
}

/* Discount Preview */
#discountPreview {
    text-align:center;
    font-weight:700;
    color:#059669;
    background:#ecfdf5;
    border:1px dashed #bbf7d0;
    padding:6px;
    border-radius:10px;
    margin-bottom:10px;
}
</style>

<!-- ⭐ Dynamic Form Action -->
<c:set var="formAction"
       value="${product.pid == null 
           ? pageContext.request.contextPath.concat('/products/save')
           : pageContext.request.contextPath.concat('/products/update')}"/>

<div class="form-box">

    <h2>
        <c:choose>
            <c:when test="${product.pid == null}">
                ➕ Add New Product
            </c:when>
            <c:otherwise>
                ✏ Edit Product
            </c:otherwise>
        </c:choose>
    </h2>

    <form action="${formAction}" method="post" enctype="multipart/form-data">

        <!-- Hidden ID for Edit -->
        <c:if test="${product.pid != null}">
            <input type="hidden" name="pid" value="${product.pid}">
        </c:if>

        <input class="input" name="pname" value="${product.pname}" placeholder="Product Name" required>

        <input class="input" name="pmodel" value="${product.pmodel}" placeholder="Product Model" required>

        <input class="input" id="price" name="pprice"
               value="${product.pprice}" placeholder="Selling Price"
               type="number" min="0" step="0.01" required>

        <input class="input" id="mrp" name="originalPrice"
               value="${product.originalPrice}" placeholder="Original Price (MRP)"
               type="number" min="0" step="0.01" required>

        <p id="discountPreview"></p>

        <input class="input" name="pquantity" value="${product.pquantity}"
               placeholder="Quantity" type="number" min="0" required>

        <textarea class="input" name="pdescription"
                  placeholder="Product Description">${product.pdescription}</textarea>

        <!-- Category Dropdown -->
        <select class="input" name="category.id" required>
            <option disabled selected value="">-- Select Category --</option>

            <c:forEach items="${categories}" var="cat">
                <option value="${cat.id}"
                    <c:if test="${product.category != null && product.category.id == cat.id}">
                        selected
                    </c:if>
                >${cat.name}</option>
            </c:forEach>
        </select>

        <!-- Image Upload -->
        <label>Upload Product Image:</label>
        <input class="input" type="file" name="imageFile">

        <!-- Submit Button -->
        <button class="btn">
            <c:choose>
                <c:when test="${product.pid == null}">
                    ➕ Add Product
                </c:when>
                <c:otherwise>
                    ♻ Update Product
                </c:otherwise>
            </c:choose>
        </button>

    </form>
</div>

<!-- ⭐ Discount Calculator -->
<script>
const priceInput = document.getElementById("price");
const mrpInput   = document.getElementById("mrp");
const preview    = document.getElementById("discountPreview");

function calculateDiscount() {
    let price = parseFloat(priceInput.value);
    let mrp   = parseFloat(mrpInput.value);

    if (!isNaN(price) && !isNaN(mrp) && mrp > price) {
        let discount = ((mrp - price) / mrp) * 100;
        preview.innerText = `🔥 Save ${discount.toFixed(1)}%`;
    } else {
        preview.innerText = "";
    }
}

priceInput.addEventListener("input", calculateDiscount);
mrpInput.addEventListener("input", calculateDiscount);
window.onload = calculateDiscount;
</script>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
