<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/header.jsp"/>

<h2 style="text-align:center;">✏ Edit User</h2>

<form action="${pageContext.request.contextPath}/admin/users/update"
      method="post"
      style="width:400px;margin:30px auto;background:white;padding:25px;border-radius:10px;">

    <input type="hidden" name="id" value="${user.id}" />

    Name:
    <input type="text" name="name" value="${user.name}" required><br><br>

    Email:
    <input type="email" name="email" value="${user.email}" required><br><br>

    Phone:
    <input type="text" name="phone" value="${user.phone}" required><br><br>

    Role:
    <select name="role">
        <option value="USER" ${user.role == 'USER' ? 'selected' : ''}>USER</option>
        <option value="ADMIN" ${user.role == 'ADMIN' ? 'selected' : ''}>ADMIN</option>
    </select><br><br>

    <button type="submit">Update User</button>
</form>

<jsp:include page="/WEB-INF/jsp/footer.jsp"/>
