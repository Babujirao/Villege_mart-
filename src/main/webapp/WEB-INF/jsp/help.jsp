<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<jsp:include page="/WEB-INF/jsp/header.jsp" />

<style>
/* (Styles omitted for brevity, see the 'help.jsp' block in my thought process for the full CSS which includes the .q-button and .a-content toggle styles) */
    .help-container { 
        /* ... styles ... */
        animation: fadeIn 0.6s ease-out;
    }
    .q-button.active .icon {
        transform: rotate(180deg);
    }
    .a-content {
        max-height: 0;
        transition: max-height 0.4s ease-out, padding 0.4s ease-out;
    }
    .a-content.open {
        max-height: 200px; /* Expands smoothly */
        /* ... styles ... */
    }
</style>

<div class="help-container">
  <h2>❓ Help & Support Center</h2>

  <div class="faq-list">
      
    <div class="faq-item">
      <button class="q-button">
        How can I contact support?
        <span class="icon">&#x25BC;</span>
      </button>
      <div class="a-content">
        <p>Email us at support@villagemart.local. Please include your order ID if your query relates to a purchase.</p>
      </div>
    </div>

    <div class="faq-item">
      <button class="q-button">
        What are the typical delivery times?
        <span class="icon">&#x25BC;</span>
      </button>
      <div class="a-content">
        <p>Delivery typically takes 2–4 business days from the date of shipment, depending on your location.</p>
      </div>
    </div>

    <div class="faq-item">
      <button class="q-button">
        Can I cancel my order?
        <span class="icon">&#x25BC;</span>
      </button>
      <div class="a-content">
        <p>Orders can be cancelled only before they are marked as 'SHIPPED'. Please contact support immediately to request a cancellation.</p>
      </div>
    </div>
    
  </div>

  <p style="text-align:center; margin-top:30px; font-style: italic; color:#6b7280;">
    For personalized assistance, contact us and include your order id.
  </p>
</div>

<script>
    document.querySelectorAll('.q-button').forEach(button => {
        button.addEventListener('click', () => {
            const content = button.nextElementSibling;
            
            document.querySelectorAll('.a-content.open').forEach(openContent => {
                if (openContent !== content) {
                    openContent.classList.remove('open');
                    openContent.previousElementSibling.classList.remove('active');
                }
            });

            button.classList.toggle('active');
            content.classList.toggle('open');
        });
    });
</script>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />