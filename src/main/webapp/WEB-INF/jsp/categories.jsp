<%@ page contentType="text/html; charset=UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/header.jsp"/>

<style>
    /* Global Styles */
    :root {
        --primary-color: #0ea5e9;
        --secondary-color: #f1f5f9;
        --delete-color: #ef4444;
    }

    body {
        background: #f8fafc;
        font-family: 'Segoe UI', sans-serif;
    }

    .container {
        max-width: 800px;
        margin: 40px auto;
        padding: 0 20px;
    }

    h2 {
        text-align: center;
        font-size: 2rem;
        color: #1f2937;
        margin-bottom: 30px;
        font-weight: 800;
    }

    /* TABLE STYLES (Desktop) */
    .categories-table-wrapper {
        background: #ffffff;
        border-radius: 12px;
        box-shadow: 0 10px 30px rgba(0,0,0,0.08);
        overflow: hidden; /* Ensures borders/shadows look clean */
    }

    .categories-table {
        width: 100%;
        border-collapse: collapse;
        text-align: left;
    }

    .categories-table th {
        background: var(--secondary-color);
        padding: 15px;
        font-size: 0.8rem;
        font-weight: 700;
        text-transform: uppercase;
        color: #475569;
        border-bottom: 2px solid #e2e8f0;
    }

    .categories-table td {
        padding: 15px;
        border-bottom: 1px solid #f1f5f9;
        vertical-align: middle;
        font-size: 0.95rem;
        animation: slideIn 0.3s ease-out forwards;
    }
    
    .categories-table tr:hover td {
        background: #f8fafc;
    }

    .categories-table tr:last-child td {
        border-bottom: none;
    }

    /* Action Links */
    .view-link {
        color: var(--primary-color);
        text-decoration: none;
        font-weight: 600;
        transition: color 0.2s;
    }

    .view-link:hover {
        color: #0369a1;
    }

    .delete-link {
        color: var(--delete-color);
        text-decoration: none;
        font-weight: 600;
        transition: color 0.2s;
    }

    .delete-link:hover {
        color: #b91c1c;
    }

    /* ADD CATEGORY FORM STYLES */
    .add-category-form {
        text-align: center;
        margin-top: 30px;
        padding: 20px;
        background: #ffffff;
        border-radius: 12px;
        box-shadow: 0 5px 15px rgba(0,0,0,0.05);
    }

    .add-category-form input[type="text"] {
        padding: 12px;
        border: 1px solid #cbd5e1;
        border-radius: 8px;
        width: 250px;
        max-width: 100%;
        margin-right: 10px;
        font-size: 0.95rem;
        transition: border-color 0.2s;
    }

    .add-category-form input[type="text"]:focus {
        border-color: var(--primary-color);
        outline: none;
        box-shadow: 0 0 0 3px rgba(14, 165, 233, 0.2);
    }

    .add-category-form button {
        padding: 12px 20px;
        background: var(--primary-color);
        color: white;
        border: none;
        border-radius: 8px;
        font-weight: 700;
        cursor: pointer;
        transition: background 0.2s, transform 0.2s;
    }

    .add-category-form button:hover {
        background: #0ea5e9;
        transform: translateY(-1px);
    }

    /* ANIMATION */
    @keyframes slideIn {
        from { opacity: 0; transform: translateX(-10px); }
        to { opacity: 1; transform: translateX(0); }
    }


    /* MOBILE RESPONSIVE STYLES (Card Layout) */
    @media (max-width: 768px) {
        .categories-table, .categories-table thead, .categories-table tbody, .categories-table th, .categories-table td, .categories-table tr {
            display: block;
        }

        .categories-table thead {
            display: none; /* Hide standard headers */
        }

        .categories-table-wrapper {
             box-shadow: none; /* Remove wrapper shadow */
             background: transparent;
        }

        .categories-table tr {
            margin-bottom: 15px;
            background: #ffffff;
            border-radius: 10px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.05);
            padding: 10px;
            border: 1px solid #e2e8f0;
        }

        .categories-table td {
            border-bottom: none;
            padding: 10px 5px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            text-align: right;
        }
        
        .categories-table tr:hover td {
            background: #ffffff; /* Disable hover background on mobile cards */
        }


        /* Use data-label attribute to create headers for cards */
        .categories-table td[data-label]::before {
            content: attr(data-label);
            font-weight: 700;
            color: #64748b;
            text-transform: uppercase;
            font-size: 0.8rem;
            margin-right: 15px;
        }
        
        .add-category-form input[type="text"] {
            margin-right: 0;
            margin-bottom: 10px;
        }
        
        .add-category-form button {
            width: 100%;
        }
    }
</style>

<div class="container">
    <h2>Product Categories</h2>

    <div class="categories-table-wrapper">
        <table class="categories-table">
            <thead>
                <tr>
                    <th>Name</th>
                    <th>View Products</th>

                    <c:if test="${sessionScope.user != null && sessionScope.user.role == 'ADMIN'}">
                        <th>Delete</th>
                    </c:if>
                </tr>
            </thead>
            <tbody>
                <c:forEach items="${categories}" var="c">
                    <tr>
                        <td data-label="Category Name">${c.name}</td>

                        <td data-label="View Action">
                            <a class="view-link" 
                               href="${pageContext.request.contextPath}/products/category/${c.id}">
                                View Products
                            </a>
                        </td>

                        <c:if test="${sessionScope.user != null && sessionScope.user.role == 'ADMIN'}">
                            <td data-label="Admin Action">
                                <a href="${pageContext.request.contextPath}/categories/delete?id=${c.id}"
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
                <input type="text" name="name" placeholder="Category Name (e.g., Electronics)" required />
                <button type="submit">Add Category</button>
            </form>
        </div>
    </c:if>

</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp"/>