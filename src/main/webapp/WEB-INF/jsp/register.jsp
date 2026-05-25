<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>

<jsp:include page="/WEB-INF/jsp/header.jsp" />

<style>
.reg-wrap {
	width: 450px;
	margin: 40px auto;
	background: var(--color-card-bg);
	padding: 24px; /* More padding */
	border-radius: 14px;
	box-shadow: var(--shadow-lg);
    animation: pop .4s cubic-bezier(0.2, 0.8, 0.4, 1.2); /* Inherit pop animation from login */
}
.reg-wrap h2 { margin: 0 0 16px; color: var(--color-text); text-align: center;}
.input {
	width: 100%;
	padding: 14px;
	border-radius: 10px;
	border: 1px solid #d1d5db;
	margin: 10px 0;
    box-sizing: border-box;
    transition: border-color 0.2s;
}
.input:focus {
    border-color: var(--color-primary);
}

.row { 
    display: flex; 
    gap: 10px; /* Increased gap */
    align-items: center;
    margin: 10px 0;
}
.otp-btn {
	padding: 12px 16px; /* Larger button */
	border-radius: 10px;
	background: linear-gradient(90deg, var(--color-primary-dark), var(--color-primary));
	color: white;
	border: none;
	cursor: pointer;
	font-weight: 700;
    white-space: nowrap; /* Prevent "Send OTP" from wrapping */
    transition: transform 0.2s;
}
.otp-btn:hover {
    transform: translateY(-2px);
}

.submit-btn {
	width: 100%;
    padding: 14px;
    border-radius: 10px;
    background: linear-gradient(90deg, var(--color-success), #16a34a); /* Different color for Register/Submit */
    color: white;
    font-weight: 800;
    border: none;
    cursor: pointer;
    transition: transform 0.3s ease, box-shadow 0.3s ease;
}
.submit-btn:hover {
    transform: translateY(-4px);
    box-shadow: 0 15px 35px rgba(34, 197, 94, 0.2);
}

.hint {
    font-size: 13px;
    color: #64748b;
    margin-bottom: 12px;
}

/* 📱 BEST RESPONSIVENESS */
@media (max-width: 500px) {
    .reg-wrap {
        width: 90%;
        margin: 30px auto;
    }
    .row {
        flex-direction: column; /* Stack OTP fields vertically */
    }
    .row input {
        margin: 0; /* Remove vertical margin in the row */
    }
    .otp-btn {
        width: 100%;
        padding: 10px;
    }
}
</style>

<div class="reg-wrap">
	<h2>Create Account</h2>

	<form action="${pageContext.request.contextPath}/register" method="post">

		<input class="input" name="name" placeholder="Full Name" required />
		<input class="input" name="email" id="reg-email" type="email"
               placeholder="Email" required />

		<p style="color:var(--color-danger); font-size:13px;">${emailError}</p>

		<div class="row">
			<input class="input" name="otp" placeholder="Enter OTP" style="flex: 1; margin: 0;" />
			<button type="button" class="otp-btn"
					data-send-otp data-email-selector="#reg-email">
				Send OTP
			</button>
		</div>

		<input class="input" name="password" type="password"
			   placeholder="Password" required />

		<div class="hint">Use a strong password. We’ll never share your info.</div>

		<button class="submit-btn">Create Account</button>

        <p style="margin-top: 15px; font-size: 14px; text-align:center; color:#555;">
            Already have an account?
            <a href="${pageContext.request.contextPath}/login" 
               style="color:var(--color-primary); font-weight:600; text-decoration:none;">
               Log In
            </a>
        </p>
	</form>
</div>

<script>
// Logic to send OTP (assuming necessary backend endpoint exists)
document.addEventListener('click', function(e){
  const el = e.target.closest('[data-send-otp]');
  if(!el) return;

  const selector = el.getAttribute('data-email-selector') || '#reg-email';
  const email = document.querySelector(selector)?.value;

  if(!email){ alert('Please enter email'); return; }

  el.disabled = true; 
  el.innerText = 'Sending...';
  
  // Placeholder for fetch call
  setTimeout(() => {
    // Replace with your actual fetch call to /send-email-otp
    alert(`OTP simulation: Sending OTP to ${email}`);
    el.innerText = 'Resend OTP';
    el.disabled = false;
  }, 2000); 

  /*
  fetch('${pageContext.request.contextPath}/send-email-otp', {
    method:'POST',
    headers:{'Content-Type':'application/x-www-form-urlencoded'},
    body: 'email=' + encodeURIComponent(email)
  }).then(r=>r.json()).then(data=>{
    alert(data.message || 'OTP sent successfully!');
    el.innerText = 'Resend OTP';
    el.disabled = false;
  }).catch(e=>{
    alert('Failed to send OTP. Try again.');
    el.innerText = 'Send OTP';
    el.disabled = false;
  });
  */
});
</script>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />