<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%-- Context path is assumed to be available --%>

<style>
/* ----------------------------------------------------------------- */
/* 1. BASE STYLES & LAYOUT (Desktop - Side by Side)                   */
/* ----------------------------------------------------------------- */
.footer {
    background-color: #212529; /* Dark Background */
    color: #f8f9fa; /* Light text */
    padding: 40px 20px;
    display: flex;
    flex-wrap: wrap; /* Allows columns to wrap on smaller screens */
    justify-content: space-between; /* Spreads columns out */
    gap: 30px 20px; /* Space between rows and columns */
    font-size: 0.95rem;
    line-height: 1.6;
    border-top: 3px solid #007bff; /* Primary color accent line */
    
    /* Apply initial animation state */
    opacity: 0;
    transform: translateY(15px);
    animation: slideUpFooter 0.7s ease-out forwards;
}

/* Individual Column Styling */
.footer .col {
    flex: 1; /* Distributes space equally */
    min-width: 150px; /* Prevents columns from getting too narrow */
    max-width: 250px; 
}

/* Headings */
.footer h4 {
    font-size: 1.1rem;
    font-weight: bold;
    color: #adb5bd; /* Slightly muted heading color */
    margin-bottom: 15px;
    position: relative;
}

/* Underline Effect for Headings */
.footer h4::after {
    content: '';
    display: block;
    width: 30px;
    height: 3px;
    background-color: #007bff; /* Primary Blue underline */
    margin-top: 5px;
}

/* Links */
.footer a {
    color: #dee2e6;
    text-decoration: none;
    display: block; /* Make links take up full width for easier clicking */
    margin-bottom: 8px;
    transition: color 0.2s ease, transform 0.2s ease;
}

.footer a:hover {
    color: #007bff; /* Blue hover highlight */
    transform: translateX(5px); /* Subtle slide animation on hover */
}

/* Copyright/Branding Column (First Column) */
.footer .col:first-child p {
    font-size: 0.85rem;
    color: #adb5bd;
}

/* Copy/Attribution Line */
.footer .copy {
    flex-basis: 100%; /* Takes full width */
    text-align: center;
    padding-top: 20px;
    margin-top: 20px;
    border-top: 1px solid #343a40;
    font-size: 0.8rem;
    color: #6c757d;
}

/* ----------------------------------------------------------------- */
/* 2. RESPONSIVENESS (Mobile & Tablet)                               */
/* ----------------------------------------------------------------- */
@media (max-width: 992px) {
    /* Tablet View: 2 columns per row */
    .footer .col {
        flex-basis: 40%; /* Each column takes up ~40% of the space */
        max-width: unset; /* Remove desktop width restriction */
    }
}

@media (max-width: 600px) {
    /* Mobile View: 1 column per row */
    .footer {
        padding: 30px 15px;
    }
    .footer .col {
        flex-basis: 100%; /* Full width stack */
        text-align: left;
    }
    .footer .col:first-child {
        text-align: center; /* Keep branding centered */
    }
    .footer h4::after {
        margin-left: 0; /* Align underline to left */
    }
}

/* ----------------------------------------------------------------- */
/* 3. ANIMATION KEYFRAMES                                            */
/* ----------------------------------------------------------------- */
@keyframes slideUpFooter {
    from { opacity: 0; transform: translateY(15px); }
    to { opacity: 1; transform: translateY(0); }
}
</style>

<footer class="footer">
  <div class="col">
    <h4 style="color: #007bff;">Village Mart</h4> 
    <p>Simple, trusted shopping experience for local needs.</p>
    <p>© <%= java.time.Year.now() %> Village Mart</p>
    <div class="social-icons" style="margin-top: 15px;">
        <%-- Use SVG icons or an icon font here for a professional look --%>
        <a href="#" aria-label="Twitter"><i class="fab fa-twitter"></i></a>
        <a href="#" aria-label="Instagram"><i class="fab fa-instagram"></i></a>
        <a href="#" aria-label="Facebook"><i class="fab fa-facebook-f"></i></a>
    </div>
  </div>

  <div class="col">
    <h4>Company</h4>
    <a href="${pageContext.request.contextPath}/terms">Terms & Conditions</a>
    <a href="${pageContext.request.contextPath}/privacy">Privacy Policy</a> <%-- Added standard link --%>
    <a href="${pageContext.request.contextPath}/help">Help & Support</a>
    <a href="${pageContext.request.contextPath}/refer">Refer & Earn</a>
  </div>

  <div class="col">
    <h4>Contact</h4>
    <p>Email: support@villagemart.local</p>
    <p>Phone: +91-XXXXXXXXXX</p>
    <p>Address: Local Market Rd, City, India</p> <%-- Added address --%>
  </div>

  <div class="col">
    <h4>Navigation</h4>
    <a href="${pageContext.request.contextPath}/shop">Shop Products</a>
    <a href="${pageContext.request.contextPath}/orders">My Orders</a>
    <a href="${pageContext.request.contextPath}/about">About Us</a>
    <a href="${pageContext.request.contextPath}/sitemap">Sitemap</a>
  </div>

  <div class="copy">Made with <span style="color: #ff414d;">❤️</span> • Fast, modern UI • Responsive Design</div>
</footer>