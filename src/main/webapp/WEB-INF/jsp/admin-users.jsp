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
    .table-wrap {
        width: 95%;
        max-width: 1200px;
        margin: 30px auto;
        background: white;
        padding: 20px;
        border-radius: 12px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.08);
    }

    table {
        width: 100%;
        border-collapse: collapse;
    }

    th, td {
        padding: 14px;
        text-align: center;
        border-bottom: 1px solid #e5e7eb;
    }

    th {
        background: #f3f4f6;
        font-weight: 700;
    }

    .btn {
        padding: 6px 14px;
        border-radius: 6px;
        text-decoration: none;
        font-weight: 600;
        font-size: 14px;
    }

    .btn-edit {
        background: #2563eb;
        color: white;
    }

    .btn-delete {
        background: #dc2626;
        color: white;
    }

    .btn-add {
        background: #16a34a;
        color: white;
        padding: 10px 18px;
        border-radius: 8px;
        text-decoration: none;
        font-weight: 700;
    }

    .top-bar {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 20px;
    }
</style>

<div class="table-wrap">

    <!-- 🔝 TOP BAR -->
    <div class="top-bar">
        <h2>👥 Registered Users</h2>

        <!-- ➕ ADD USER BUTTON -->
        <a href="${pageContext.request.contextPath}/admin/users/add"
           class="btn-add">
            ➕ Add User
        </a>
    </div>

    <!-- ================= USER TABLE ================= -->
    <table>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Email</th>
            <th>Phone</th>
            <th>Role</th>
            <th>Action</th>
        </tr>

        <c:forEach var="u" items="${users}">
            <tr>
                <td>${u.id}</td>
                <td>${u.name}</td>
                <td>${u.email}</td>
                <td>${u.phone}</td>
                <td>${u.role}</td>

                <td>
                    <!-- ✏ EDIT -->
                    <a href="${pageContext.request.contextPath}/admin/users/edit/${u.id}"
                       class="btn btn-edit">
                        Edit
                    </a>

                    <!-- 🗑 DELETE -->
                    <a href="${pageContext.request.contextPath}/admin/users/delete/${u.id}"
                       class="btn btn-delete"
                       onclick="return confirm('Delete this user?');">
                        Delete
                    </a>
                </td>
            </tr>
        </c:forEach>
    </table>

    <!-- 🔙 BACK TO DASHBOARD -->
    <div style="margin-top:25px;">
        <a href="${pageContext.request.contextPath}/admin/dashboard"
           style="color:#4f46e5; font-weight:600; text-decoration:none;">
            ← Back to Dashboard
        </a>
    </div>

</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp"/>
