<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<jsp:include page="header.jsp"/>

<c:if test="${not empty sessionScope.welcomeMessage}">
    <div style="
        background: #D4EDDA;
        color: #155724;
        border-left: 5px solid var(--color-success);
        padding: 12px;
        border-radius: 10px;
        margin: 12px auto;
        width: 80%;
        text-align: center;
        font-weight: bold;">
        ${sessionScope.welcomeMessage}
    </div>
    <c:remove var="welcomeMessage" scope="session"/>
</c:if>

<style>
.hero {
    display: flex;
    gap: 28px;
    align-items: center;
    justify-content: space-between;
    padding: 36px 6%;
    background: linear-gradient(90deg, var(--color-background), #eef6ff);
    border-radius: 14px;
    margin: 20px auto;
    max-width: 1200px;
    box-shadow: var(--shadow-lg);
}

.hero .left {
    flex: 1;
}

.hero h1 {
    margin: 0 0 12px;
    font-size: 42px; /* Larger heading */
    color: var(--color-text);
}

.hero p {
    color: #475569;
    font-size: 18px;
    margin: 0 0 24px;
}

.cta {
    padding: 14px 24px;
    border-radius: 12px;
    background: linear-gradient(90deg, var(--color-primary-dark), var(--color-primary));
    color: white;
    font-weight: 800;
    text-decoration: none;
    box-shadow: 0 12px 30px rgba(6, 90, 120, 0.2);
    transition: transform 0.3s ease; /* 💨 BEST ANIMATION: CTA lift */
}

.cta:hover {
    transform: translateY(-5px);
    box-shadow: 0 15px 40px rgba(6, 90, 120, 0.3);
}

.hero .right {
    width: 360px;
    min-width: 250px;
}

.feature-grid {
    max-width: 1200px;
    margin: 26px auto;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
    gap: 18px;
    padding: 0 6%;
}

.feature {
    background: var(--color-card-bg);
    border-radius: 12px;
    padding: 18px;
    box-shadow: var(--shadow-md);
    transition: transform .25s ease; /* 💨 BEST ANIMATION: Feature Card lift */
    border-left: 5px solid var(--color-primary);
}

.feature:hover {
    transform: translateY(-10px);
    box-shadow: 0 12px 40px rgba(6, 20, 40, 0.1);
}

/* 📱 BEST RESPONSIVENESS: Stack Hero on Mobile */
@media (max-width: 800px) {
    .hero {
        flex-direction: column;
        padding: 30px 5%;
        text-align: center;
    }

    .hero .left {
        order: 2;
    }

    .hero .right {
        order: 1;
        width: 100%;
        max-width: 400px;
        margin-bottom: 20px;
    }
    
    .hero h1 {
        font-size: 30px;
    }

    .feature-grid {
        padding: 0 5%;
    }
}
</style>

<div class="hero">
    <div class="left">
        <h1>Shop Local. Save Big.</h1>
        <p>
            Discover thousands of products from local sellers.
            Fast delivery and trusted service.
        </p>
        <a class="cta" href="${pageContext.request.contextPath}/products">
            Shop Now
        </a>
    </div>

    <div class="right">
        <img src="${pageContext.request.contextPath}/uploads/vegetable.jpg"
            alt="banner"
            style="width: 100%; border-radius: 10px;
            box-shadow: 0 12px 40px rgba(6, 20, 40, 0.08);"
        />
    </div>
</div>

<div class="feature-grid">
    <div class="feature">
        <h3>⚡ Fast Delivery</h3>
        <p>Delivery usually within 48 hours.</p>
    </div>

    <div class="feature">
        <h3>🔒 Secure Payments</h3>
        <p>We use industry-standard encryption.</p>
    </div>

    <div class="feature">
        <h3>🤝 Local Sellers</h3>
        <p>Supporting small businesses in your area.</p>
    </div>
</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp"/>