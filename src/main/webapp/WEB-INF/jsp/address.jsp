<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/header.jsp"/>

<style>
.container {
    width: 60%;
    margin: 30px auto;
    background: white;
    padding: 20px;
    border-radius: 8px;
    box-shadow: 0 0 10px gray;
}

.address-box {
    border: 1px solid #ccc;
    padding: 15px;
    margin-bottom: 15px;
    border-radius: 6px;
}

.default-tag {
    color: green;
    font-weight: bold;
    font-size: 14px;
}

.btn {
    padding: 10px 18px;
    border-radius: 6px;
    text-decoration: none;
    display: inline-block;
    border: none;
    cursor: pointer;
}

.btn-primary { background: green; color: white; }
.btn-add { background: #007bff; color: white; }
</style>

<div class="container">

    <h2>Select Delivery Address</h2>
    <hr>

    <!-- Success Message -->
    <c:if test="${not empty success}">
        <p style="color: green; font-weight: bold;">${success}</p>
    </c:if>

    <!-- Error Message -->
    <c:if test="${not empty error}">
        <p style="color: red; font-weight: bold;">${error}</p>
    </c:if>

    <!-- No address -->
    <c:if test="${empty addresses}">
        <p>No address found. Please add a delivery address.</p>
    </c:if>

    <!-- List addresses -->
    <c:forEach var="addr" items="${addresses}">
        <div class="address-box">

            <!-- Radio button -->
            <input type="radio"
                   name="selectedAddress"
                   value="${addr.id}"
                   onclick="setAddress(${addr.id})"
                   <c:if test="${addr.defaultAddress}">checked</c:if>
            />

            <b>${addr.name}</b> — ${addr.phone}<br>
            ${addr.house}, ${addr.city}, ${addr.state} - ${addr.pincode}
            <br>

            <!-- Default Address Label -->
            <c:if test="${addr.defaultAddress}">
                <span class="default-tag">✔ Default</span>
            </c:if>

        </div>
    </c:forEach>

    <!-- Add New Address -->
    <a href="${pageContext.request.contextPath}/checkout/address/add"
       class="btn btn-add">+ Add New Address</a>

    <!-- Continue Button -->
    <form action="${pageContext.request.contextPath}/checkout/summary"
          method="get"
          style="margin-top: 20px;"
          onsubmit="return validateSelection()">
        <button type="submit" class="btn btn-primary">Continue</button>
    </form>

</div>

<script>
let selected = false;

function setAddress(id) {
    selected = true;
    fetch("${pageContext.request.contextPath}/checkout/select-address?id=" + id);
}

function validateSelection() {
    if (!selected) {
        alert("Please select a delivery address");
        return false;
    }
    return true;
}
</script>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
