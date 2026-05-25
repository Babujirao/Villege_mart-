<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c"%>

<jsp:include page="/WEB-INF/jsp/header.jsp" />

<style>
/* ----------------------------------------------------------------- */
/* I. Keyframe Animations (For Smooth Entrance and Message Pop-in) */
/* ----------------------------------------------------------------- */
@keyframes fadeIn {
    from { opacity: 0; transform: translateY(20px); }
    to { opacity: 1; transform: translateY(0); }
}

@keyframes slideDown {
    from { opacity: 0; transform: translateY(-10px); }
    to { opacity: 1; transform: translateY(0); }
}

/* ----------------------------------------------------------------- */
/* II. Base Setup & Box Styling */
/* ----------------------------------------------------------------- */
body {
    background-color: #f9fafb; /* Light page background */
    font-family: 'Inter', system-ui, sans-serif;
    color: #1f2937; /* Dark text */
}

.profile-box {
    max-width: 450px;
    margin: 60px auto;
    padding: 35px;
    background-color: #ffffff;
    border-radius: 12px; /* Smoother corners */
    box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1), 0 3px 8px rgba(0, 0, 0, 0.05); /* Modern, soft shadow */
    animation: fadeIn 0.6s ease-out; /* Entrance animation */
}

.profile-box h2 {
    text-align: center;
    color: #111827;
    margin-bottom: 30px;
    font-size: 1.8rem;
    font-weight: 700;
}

/* ----------------------------------------------------------------- */
/* III. Input Group Styling */
/* ----------------------------------------------------------------- */
.input-group {
    margin-bottom: 20px;
}

.input-group label {
    display: block;
    margin-bottom: 8px;
    font-weight: 600;
    font-size: 0.95rem;
    color: #374151;
}

.input-group input {
    width: 100%;
    padding: 12px;
    border: 1px solid #d1d5db;
    border-radius: 8px;
    box-sizing: border-box;
    font-size: 1rem;
    transition: border-color 0.3s, box-shadow 0.3s;
}

/* Enhanced Focus Animation/Style */
.input-group input:focus {
    outline: none;
    border-color: #06b6d4; /* Accent color border */
    box-shadow: 0 0 0 3px rgba(6, 182, 212, 0.3); /* Stronger focus ring */
}

/* Input validation visual feedback */
.input-group input.is-invalid {
    border-color: #dc2626 !important; /* Red border for errors */
}
.input-group small.error-text {
    color: #dc2626;
    margin-top: 5px;
    display: none; /* Hidden by default */
    font-size: 0.85rem;
}

/* ----------------------------------------------------------------- */
/* IV. Button & Link Styling */
/* ----------------------------------------------------------------- */
.save-btn {
    width: 100%;
    padding: 12px 20px;
    background-color: #06b6d4; /* Main Accent Color */
    color: white;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    font-size: 1rem;
    font-weight: 600;
    transition: background-color 0.3s ease, transform 0.2s ease, box-shadow 0.3s ease;
    margin-top: 10px;
}

.save-btn:hover {
    background-color: #0e7490; /* Darker accent on hover */
    transform: translateY(-2px);
    box-shadow: 0 4px 10px rgba(6, 182, 212, 0.4);
}

.save-btn:active {
    transform: translateY(0);
}

.cancel-link {
    display: block;
    text-align: center;
    margin-top: 15px;
    color: #6b7280;
    text-decoration: none;
    font-size: 0.9rem;
    transition: color 0.3s;
}

.cancel-link:hover {
    color: #4b5563;
    text-decoration: underline;
}

/* ----------------------------------------------------------------- */
/* V. Message Styling (Error/Success) */
/* ----------------------------------------------------------------- */
.message {
    padding: 12px;
    margin-bottom: 20px;
    border-radius: 8px;
    font-weight: 500;
    text-align: center;
    border: 1px solid;
    animation: slideDown 0.4s ease-out;
}

.error-msg {
    background-color: #fef2f2;
    color: #b91c1c;
    border-color: #fca5a5;
}

.success-msg {
    background-color: #ecfdf5;
    color: #047857;
    border-color: #a7f3d0;
}

/* ----------------------------------------------------------------- */
/* VI. Responsiveness (Mobile Optimization) */
/* ----------------------------------------------------------------- */
@media (max-width: 600px) {
    .profile-box {
        margin: 30px 15px; /* Smaller margin on small screens */
        padding: 25px; /* Slightly less padding */
        border-radius: 0; /* Optional: Remove border-radius on full-screen mobile */
        box-shadow: none; /* Optional: Remove shadow on full-screen mobile */
    }
}
</style>

<div class="profile-box">
    <h2>📝 Edit Profile</h2>

    <%-- Server-side Messages --%>
    <c:if test="${not empty error}">
        <div class="message error-msg">${error}</div>
    </c:if>
    <c:if test="${not empty msg}">
        <div class="message success-msg">${msg}</div>
    </c:if>

    <form id="profileForm" action="${pageContext.request.contextPath}/profile/update" method="post" novalidate>
        
        <div class="input-group">
            <label for="name">Full Name</label>
            <input type="text" id="name" name="name" value="${userForm.name}" required minlength="3" />
            <small id="nameError" class="error-text">Name must be at least 3 characters long.</small>
        </div>

        <div class="input-group">
            <label for="email">Email</label>
            <input type="email" id="email" name="email" value="${userForm.email}" required />
            <small id="emailError" class="error-text">Please enter a valid email address.</small>
        </div>

        <div class="input-group">
            <label for="password">New Password (leave blank to keep current password)</label>
            <input type="password" id="password" name="password" placeholder="New password" minlength="8" />
            <small id="passwordError" class="error-text">Password must be at least 8 characters long.</small>
        </div>

        <button type="submit" class="save-btn">Save Changes</button>
        <a href="${pageContext.request.contextPath}/profile" class="cancel-link">Cancel</a>
    </form>
</div>

<script>
    document.addEventListener('DOMContentLoaded', function() {
        const form = document.getElementById('profileForm');
        const nameInput = document.getElementById('name');
        const emailInput = document.getElementById('email');
        const passwordInput = document.getElementById('password');

        // Helper function to show/hide validation error
        function validateInput(inputElement, errorMessageElement, validationCondition, defaultMessage) {
            if (validationCondition) {
                inputElement.classList.remove('is-invalid');
                errorMessageElement.style.display = 'none';
                return true;
            } else {
                inputElement.classList.add('is-invalid');
                errorMessageElement.textContent = defaultMessage || inputElement.validationMessage;
                errorMessageElement.style.display = 'block';
                return false;
            }
        }

        // Real-time validation listeners
        nameInput.addEventListener('input', function() {
            // Name is required and must be at least 3 chars
            validateInput(nameInput, document.getElementById('nameError'), nameInput.value.trim().length >= 3, "Full Name is required and must be at least 3 characters.");
        });

        emailInput.addEventListener('input', function() {
            // Email validation using browser's built-in check
            validateInput(emailInput, document.getElementById('emailError'), emailInput.checkValidity(), "Please enter a valid email address (e.g., user@example.com).");
        });

        passwordInput.addEventListener('input', function() {
            // Password only validates if it's NOT blank
            if (passwordInput.value.length > 0) {
                 validateInput(passwordInput, document.getElementById('passwordError'), passwordInput.value.length >= 8, "New Password must be at least 8 characters long.");
            } else {
                // Clear validation if left blank
                passwordInput.classList.remove('is-invalid');
                document.getElementById('passwordError').style.display = 'none';
            }
        });

        // Form Submission Validation
        form.addEventListener('submit', function(event) {
            let isValid = true;

            // Check Name
            if (!validateInput(nameInput, document.getElementById('nameError'), nameInput.value.trim().length >= 3, "Full Name is required and must be at least 3 characters.")) {
                isValid = false;
            }

            // Check Email
            if (!validateInput(emailInput, document.getElementById('emailError'), emailInput.checkValidity(), "Please enter a valid email address (e.g., user@example.com).")) {
                isValid = false;
            }

            // Check Password (only if it's NOT blank)
            if (passwordInput.value.length > 0) {
                 if (!validateInput(passwordInput, document.getElementById('passwordError'), passwordInput.value.length >= 8, "New Password must be at least 8 characters long.")) {
                    isValid = false;
                }
            }
            
            if (!isValid) {
                event.preventDefault(); // Stop the form submission
                // Scroll to the first invalid field
                const firstInvalid = document.querySelector('.is-invalid');
                if (firstInvalid) {
                    firstInvalid.scrollIntoView({ behavior: 'smooth', block: 'center' });
                    firstInvalid.focus();
                }
            }
        });
    });
</script>

<jsp:include page="/WEB-INF/jsp/footer.jsp" />