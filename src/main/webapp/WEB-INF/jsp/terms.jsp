<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/header.jsp" />

<style>
.legal { 
    max-width:900px; 
    margin:28px auto; 
    background:var(--color-card-bg); 
    padding:30px; /* More padding */
    border-radius:16px; 
    box-shadow:var(--shadow-md); 
    line-height:1.7; 
    color:#243b55; 
}
.legal h2{ 
    margin-top:0;
    font-size: 30px;
    color: var(--color-text);
}
.legal h3 {
    margin-top: 25px;
    color: var(--color-primary-dark);
    border-bottom: 1px dashed #eee;
    padding-bottom: 5px;
}
.legal p {
    margin-bottom: 15px;
    color: #475569;
}
</style>

<div class="legal">
  <h2>Terms & Conditions</h2>
  <p>Welcome to Village Mart. Please read these terms carefully before using our services.</p>
  
  <h3>1. Use of Service</h3>
  <p>By using the site you agree to our terms of service. You must be 18 or older, or have parental consent, to place an order. Misuse of the platform may result in account termination.</p>
  
  <h3>2. Payments</h3>
  <p>Payments are processed via secure third-party gateways; we do not store your full card information. All transactions are subject to validation checks and authorization by the payment provider.</p>
  
  <h3>3. Product Listings</h3>
  <p>We strive for accuracy in product descriptions, pricing, and availability. However, errors may occur, and we reserve the right to correct them at any time.</p>

  <p style="font-style: italic; margin-top: 30px;">
    For demo purposes, these terms are short. Please replace with your full, legally compliant content.
  </p>
</div>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />