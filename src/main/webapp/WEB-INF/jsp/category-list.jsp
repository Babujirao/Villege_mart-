<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/header.jsp"/>

<style>
/* (Styles omitted for brevity, see the 'category-list.jsp' block in my thought process for the full CSS which includes all responsiveness and form styling) */
    
    /* MOBILE RESPONSIVE STYLES (Card Layout) */
    @media (max-width: 768px) {
        .categories-table, .categories-table thead, .categories-table tbody, .categories-table th, .categories-table td, .categories-table tr { display: block; }
        .categories-table thead { display: none; }
        /* ... more mobile card styling ... */
    }
</style>

<div class="container">
    <h2>📂 Product Categories List</h2>

    <div class="categories-table-wrapper">
        <table class="categories-table">
            <thead>
                <tr>
                    <th>Name</th>
                    <th>Description</th>
                    <th>View Products + Total</th>

                    <c:if test="${sessionScope.user != null && sessionScope.user.role == 'ADMIN'}">
                        <th>Delete</th>
                    </c:if>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${categories}" var="c">
                    <tr>
                        <td data-label="Category Name">${c.name}</td>
                        <td data-label="Description">${c.description}</td>

                        <td data-label="Products">
                            <a class="view-link" href="${pageContext.request.contextPath}/products/category-total/${c.id}">
                                View Products + Total
                            </a>
                        </td>

                        <c:if test="${sessionScope.user != null && sessionScope.user.role == 'ADMIN'}">
                            <td data-label="Admin Action">
                                <a href="${pageContext.request.contextPath}/categories/delete/${c.id}"
                                   onclick="return confirm('Are you sure you want to delete the category: ${c.name}?')"
                                   class="delete-link">
                                    Delete
                                </a>
                            </td>
                        </c:if>

                    </tr>
                </c:forEach>
            </tbody>
        </table>
    </div>

    <c:if test="${sessionScope.user != null && sessionScope.user.role == 'ADMIN'}">
        <div class="add-category-form">
            <h3>Add New Category</h3>
            <form action="${pageContext.request.contextPath}/categories/save" method="post">
                <div class="form-inputs">
                    <select name="name" required>
                        <option value="">-- Select Category --</option>
                        <option value="Electronics">Electronics</option>
                        <option value="Clothes">Clothes</option>
                        <option value="Groceries">Groceries</option>
                        <option value="Mobile Accessories">Mobile Accessories</option>
                    </select>

                    <input type="text"
                           name="description"
                           placeholder="Category Description"
                           required />
                </div>
                
                <button type="submit">Add Category</button>
            </form>
        </div>
    </c:if>

</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp"/>