<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<jsp:include page="/WEB-INF/jsp/header.jsp" />

<style>
.page-box {
    max-width: 850px;
    margin: auto;
    background: #fff;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.1);
}
.title {
    font-size: 22px;
    font-weight: bold;
    margin-bottom: 20px;
}
.input {
    width: 100%;
    padding: 12px;
    border: 1px solid #cbd5e1;
    border-radius: 8px;
    margin-bottom: 12px;
    font-size: 15px;
}
.row {
    display: flex;
    gap: 12px;
}
.btn-save {
    width: 100%;
    padding: 12px;
    background: #facc15;
    border: none;
    font-weight: bold;
    border-radius: 8px;
    font-size: 18px;
    cursor: pointer;
}
.btn-save:hover {
    background: #eab308;
}
</style>

<div class="page-box">

    <div class="title">Edit Delivery Address</div>

    <form action="${pageContext.request.contextPath}/update-address" method="post">

        <input class="input" type="text" name="name" value="${loggedUser.name}" placeholder="Full Name" required>

        <input class="input" type="text" name="phone" value="${loggedUser.phone}" placeholder="Phone Number" required>

        <textarea class="input" name="address" placeholder="House No, Area, Road" required>${loggedUser.address}</textarea>

        <div class="row">
            <input class="input" type="text" name="city" value="${loggedUser.city}" placeholder="City" required>
            <input class="input" type="text" name="state" value="${loggedUser.state}" placeholder="State" required>
        </div>

        <input class="input" type="text" name="pincode" value="${loggedUser.pincode}" placeholder="Pincode" required>

        <button class="btn-save">Save Address</button>
    </form>

</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />
