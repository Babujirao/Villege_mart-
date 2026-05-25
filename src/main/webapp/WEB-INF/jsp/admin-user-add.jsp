<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/header.jsp"/>

<!-- 🔐 ADMIN SECURITY CHECK -->
<c:if test="${sessionScope.user == null || sessionScope.user.role ne 'ADMIN'}">
    <script>
        window.location.href = "${pageContext.request.contextPath}/login";
    </script>
</c:if>

<style>
.form-container {
    max-width: 520px;
    margin: 50px auto;
    background: white;
    padding: 30px;
    border-radius: 12px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.1);
}

.form-container h2 {
    text-align: center;
    margin-bottom: 25px;
    color: #1f2937;
}

.form-group {
    margin-bottom: 18px;
}

.form-group label {
    display: block;
    font-weight: 600;
    margin-bottom: 6px;
}

.form-group input,
.form-group select {
    width: 100%;
    padding: 10px;
    border-radius: 8px;
    border: 1px solid #d1d5db;
    font-size: 14px;
}

.btn {
    padding: 12px 20px;
    border-radius: 8px;
    border: none;
    font-weight: bold;
    cursor: pointer;
    font-size: 15px;
}

.btn-save {
    background: #16a34a;
    color: white;
}

.btn-back {
    background: #e5e7eb;
    color: #111827;
    margin-left: 10px;
    text-decoration: none;
}
</style>

<div class="form-container">
    <h2>➕ Add New User</h2>

    <form action="${pageContext.request.contextPath}/admin/users/save"
          method="post">

        <!-- NAME -->
        <div class="form-group">
            <label>Name</label>
            <input type="text" name="name" required>
        </div>

        <!-- EMAIL -->
        <div class="form-group">
            <label>Email</label>
            <input type="email" name="email" required>
        </div>

        <!-- PHONE -->
        <div class="form-group">
            <label>Phone</label>
            <input type="text" name="phone" required>
        </div>

        <!-- PASSWORD -->
        <div class="form-group">
            <label>Password</label>
            <input type="password" name="password" required>
        </div>

        <!-- ROLE -->
        <div class="form-group">
            <label>Role</label>
            <select name="role" required>
                <option value="USER">USER</option>
                <option value="ADMIN">ADMIN</option>
            </select>
        </div>

        <!-- BUTTONS -->
        <div style="text-align:center; margin-top:25px;">
            <button type="submit" class="btn btn-save">
                Save User
            </button>

            <a href="${pageContext.request.contextPath}/admin/users"
               class="btn btn-back">
                Cancel
            </a>
        </div>
    </form>
</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp"/>
