<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/header.jsp" />

<style>
.refer { 
    max-width:900px; 
    margin:40px auto; 
    background:var(--color-card-bg); 
    padding:30px; 
    border-radius:16px; 
    box-shadow:var(--shadow-lg); 
    text-align: center;
}
.refer h2 {
    color: var(--color-text);
    font-size: 32px;
    margin-top: 0;
}
.code { 
    display:inline-block; 
    background:#f1f5f9; 
    padding:12px 18px; 
    border-radius:10px; 
    font-weight:900; 
    color: var(--color-primary-dark);
    font-size: 20px;
    margin: 15px 0;
    border: 1px dashed #cbd5e1;
}
.share-btn {
    padding: 10px 20px;
    border-radius: 8px;
    background: var(--color-success);
    color: white;
    border: none;
    cursor: pointer;
    font-weight: 700;
    margin-top: 20px;
    transition: transform 0.2s;
}
.share-btn:hover {
    transform: translateY(-2px);
}
</style>

<div class="refer">
  <h2>Refer & Earn</h2>
  <p style="font-size: 18px; color: #475569;">
    Share your unique code with friends and earn credit when they make their first purchase!
  </p>
  <p style="font-weight: 600; color: var(--color-text);">Your Referral Code:</p>
  <div class="code">VM-ABCD12</div>
  <p style="font-weight: bold; color: var(--color-primary); font-size: 17px;">
    💰 When your friend places their first order, you get ₹100 off!
  </p>
  <button class="share-btn" onclick="alert('Link copied to clipboard!')">Copy Code & Share</button>
</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />