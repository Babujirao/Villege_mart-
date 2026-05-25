<%@ page contentType="text/html; charset=UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<jsp:include page="/WEB-INF/jsp/header.jsp"/>

<style>
.popup-box {
    width: 420px;
    margin: 80px auto;
    background: white;
    padding: 25px;
    border-radius: 12px;
    box-shadow: 0 5px 25px rgba(0,0,0,0.25);
    text-align: center;
    animation: fadeIn 0.4s ease-in-out;
}

@keyframes fadeIn {
    from { opacity: 0; transform: scale(0.9); }
    to { opacity: 1; transform: scale(1); }
}

.ok-btn {
    margin-top: 15px;
    padding: 10px 18px;
    background: #10b981;
    color: white;
    border-radius: 8px;
    font-size: 16px;
    font-weight: bold;
    text-decoration: none;
}

.ok-btn:hover {
    background: #059669;
}
</style>

<div class="popup-box">
    <h2 style="color:green;">✔ Success</h2>

    <p style="font-size:18px;">
        ${success}
    </p>

    <p style="color:#6b7280; margin-top:10px;">
        Redirecting to payment page...
    </p>

    <a href="${pageContext.request.contextPath}/payment-method" class="ok-btn">
        Continue
    </a>
</div>

<script>
    setTimeout(function(){
        window.location.href = "<c:url value='/payment-method'/>";
    }, 2000);   // Auto redirect in 2 seconds
</script>

<jsp:include page="/WEB-INF/jsp/footer.jsp"/>
