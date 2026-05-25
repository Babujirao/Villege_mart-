<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<jsp:include page="/WEB-INF/jsp/header.jsp" />

<style>
.form-container {
    max-width: 600px;
    margin: 40px auto;
    padding: 30px;
    background: #ffffff;
    border-radius: 16px;
    box-shadow: 0 10px 30px rgba(0,0,0,0.15);
    border-top: 5px solid #0ea5e9;
}

.form-container h2 {
    text-align: center;
    margin-bottom: 30px;
    font-size: 2em;
    color: #333;
    font-weight: 700;
}

.form-group { 
    margin-bottom: 20px; 
}

.form-input {
    width: 100%;
    padding: 14px 18px;
    border: 2px solid #e0e0e0;
    border-radius: 8px;
    font-size: 16px;
    transition: 0.3s;
}

.form-input:focus {
    border-color: #0ea5e9;
    outline: none;
    box-shadow: 0 0 0 3px rgba(14,165,233,0.2);
}

.submit-button {
    width: 100%;
    padding: 15px;
    background: #0ea5e9;
    color: white;
    border: none;
    border-radius: 8px;
    font-size: 18px;
    font-weight: 600;
    cursor: pointer;
    transition: 0.2s;
}

.submit-button:hover {
    background: #007bb6;
}
</style>

<div class="form-container">

    <h2>
        <c:choose>
            <c:when test="${empty address.id}">Add New Address</c:when>
            <c:otherwise>Edit Address</c:otherwise>
        </c:choose>
    </h2>

    <!-- ✅ FORM ACTION FIXED (NO HARD-CODED PATHS) -->
    <c:choose>
        <c:when test="${empty address.id}">
            <form action="${pageContext.request.contextPath}/checkout/address/add"
                  method="post">
        </c:when>
        <c:otherwise>
            <form action="${pageContext.request.contextPath}/checkout/address/update"
                  method="post">
        </c:otherwise>
    </c:choose>

        <!-- Hidden ID for edit -->
        <c:if test="${not empty address.id}">
            <input type="hidden" name="id" value="${address.id}" />
        </c:if>

        <div class="form-group">
            <input class="form-input"
                   name="name"
                   placeholder="Full Name"
                   value="${address.name}"
                   required />
        </div>

        <div class="form-group">
            <input class="form-input"
                   name="house"
                   placeholder="House / Street"
                   value="${address.house}"
                   required />
        </div>

        <div class="form-group">
            <input class="form-input"
                   name="city"
                   placeholder="City"
                   value="${address.city}"
                   required />
        </div>

        <div class="form-group">
            <input class="form-input"
                   name="state"
                   placeholder="State"
                   value="${address.state}"
                   required />
        </div>

        <div class="form-group">
            <input class="form-input"
                   name="pincode"
                   placeholder="Pincode"
                   value="${address.pincode}"
                   pattern="[0-9]{6}"
                   title="Enter 6-digit pincode"
                   required />
        </div>

        <div class="form-group">
            <input class="form-input"
                   name="phone"
                   placeholder="Phone Number"
                   value="${address.phone}"
                   pattern="[6-9][0-9]{9}"
                   title="Enter valid 10-digit mobile number"
                   required />
        </div>

        <!-- Optional: Set default -->
        <div class="form-group">
            <label>
                <input type="checkbox"
                       name="default"
                       <c:if test="${address.defaultAddress}">checked</c:if> />
                Set as default address
            </label>
        </div>

        <button type="submit" class="submit-button">
            Save Address
        </button>

    </form>

</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
