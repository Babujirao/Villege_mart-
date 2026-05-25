<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<jsp:include page="/WEB-INF/jsp/header.jsp" />

<style>
/* 💅 BEST STYLE: Profile Card */
.profile {
    max-width: 820px;
    margin: 36px auto;
    background: var(--color-card-bg);
    padding: 24px; /* More padding */
    border-radius: 16px; /* Softer edges */
    box-shadow: var(--shadow-lg);
    display: flex;
    gap: 30px; /* More space */
    align-items: flex-start;
}

.avatar-img {
    width: 120px;
    height: 120px;
    border-radius: 50%; /* Circular image */
    object-fit: cover;
    box-shadow: 0 4px 22px rgba(0,0,0,0.2);
    border: 4px solid var(--color-background);
}

.avatar {
    width: 120px;
    height: 120px;
    border-radius: 50%;
    background: linear-gradient(135deg, #ffd166, var(--color-primary));
    display: flex;
    align-items: center;
    justify-content: center;
    font-size: 40px; /* Larger letter */
    font-weight: 900;
    color: var(--color-text);
}

.info {
    flex: 1;
}
.info h3 {
    margin: 0 0 8px;
    font-size: 24px;
    color: var(--color-text);
}
.info p {
    color: #475569;
    margin-bottom: 6px;
}

.edit-btn {
    display: inline-block;
    padding: 8px 16px;
    margin-top: 15px;
    border-radius: 8px;
    background: var(--color-primary);
    color: white;
    text-decoration: none;
    font-weight: 600;
    transition: background 0.2s;
}

/* 💅 BEST STYLE: Upload Box */
.upload-box {
    max-width: 820px;
    margin: 20px auto 40px;
    background: var(--color-card-bg);
    padding: 24px;
    border-radius: 16px;
    box-shadow: var(--shadow-md);
}

.upload-box h2 {
    margin-top: 0;
    font-size: 20px;
}

.upload-box button {
    padding: 10px 18px;
    border-radius: 8px;
    background: var(--color-success);
    color: white;
    border: none;
    cursor: pointer;
    font-weight: bold;
    transition: opacity 0.2s;
}
.upload-box button:hover {
    opacity: 0.9;
}

/* 📱 BEST RESPONSIVENESS: Stack Profile on Mobile */
@media (max-width: 600px) {
    .profile {
        flex-direction: column;
        align-items: center;
        text-align: center;
        padding: 20px;
        gap: 20px;
    }
    .profile .info {
        margin-top: 10px;
    }
}
</style>

<div class="profile">
    
    <c:if test="${not empty sessionScope.user.profileImage}">
        <img src="${pageContext.request.contextPath}/uploads/${sessionScope.user.profileImage}" 
             class="avatar-img">
    </c:if>

    <c:if test="${empty sessionScope.user.profileImage}">
        <div class="avatar">
            ${sessionScope.user.name.substring(0,1).toUpperCase()}
        </div>
    </c:if>

    <div class="info">
        <h3>${sessionScope.user.name}</h3>
        <p>Email: ${sessionScope.user.email}</p>
        <p>Member Role: <strong>${sessionScope.user.role}</strong></p>
        <p>Member since: 2024</p>

        <a class="edit-btn" href="${pageContext.request.contextPath}/profile/edit">
            Edit Profile
        </a>
    </div>
</div>

<div class="upload-box">

    <h2>Profile Photo Upload</h2>

    <c:if test="${not empty msg}">
        <div style="color: var(--color-success); font-weight: bold; margin-bottom: 10px;">${msg}</div>
    </c:if>
    <c:if test="${not empty error}">
        <div style="color: var(--color-danger); font-weight: bold; margin-bottom: 10px;">${error}</div>
    </c:if>

    <form action="${pageContext.request.contextPath}/profile/upload" 
          method="post" 
          enctype="multipart/form-data">

        <input type="file" name="image" required style="margin-bottom: 12px;" />
        <button type="submit">
            Upload Photo
        </button>
    </form>
</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />