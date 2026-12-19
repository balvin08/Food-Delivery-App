<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>AURA | Welcome Back</title>

<!-- Fonts -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&family=Playfair+Display:ital,wght@0,600;0,800;1,400&display=swap"
	rel="stylesheet">

<!-- FontAwesome Icons -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<style>
/* ==========================================================================
   1. PROJECT DESIGN SYSTEM
   ========================================================================== */
:root {
	--bg-main: #050508;
	--bg-card: rgba(255, 255, 255, 0.03);
	--bg-card-hover: rgba(255, 255, 255, 0.06);
	--border-glass: rgba(255, 255, 255, 0.08);
	--border-glass-bright: rgba(255, 255, 255, 0.22);
	--accent-gold: #E2B155;
	--accent-gradient: linear-gradient(135deg, #FF6B35 0%, #E2B155 50%, #9B51E0 100%);
	--accent-orange: #FF6B35;
	--text-primary: #FFFFFF;
	--text-secondary: rgba(255, 255, 255, 0.65);
	--text-muted: rgba(255, 255, 255, 0.4);
	--font-sans: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, sans-serif;
	--font-serif: 'Playfair Display', Georgia, serif;
	--blur-glass: blur(24px);
	--transition-smooth: all 0.4s cubic-bezier(0.16, 1, 0.3, 1);
	--transition-bounce: all 0.5s cubic-bezier(0.34, 1.56, 0.64, 1);
}

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	-webkit-font-smoothing: antialiased;
}

body {
	background-color: var(--bg-main);
	color: var(--text-primary);
	font-family: var(--font-sans);
	min-height: 100vh;
	display: flex;
	align-items: center;
	justify-content: center;
	padding: 40px 20px;
	position: relative;
	overflow-x: hidden;
}

/* ==========================================================================
   2. AMBIENT LIGHTING & ANIMATED BACKGROUND
   ========================================================================== */
.ambient-glow {
	position: fixed;
	border-radius: 50%;
	filter: blur(140px);
	z-index: -1;
	pointer-events: none;
	opacity: 0.5;
	animation: pulseGlow 10s infinite alternate cubic-bezier(0.45, 0.05, 0.55, 0.95);
}

.glow-1 {
	top: -10%;
	right: -10%;
	width: 50vw;
	height: 50vw;
	background: radial-gradient(circle, rgba(255, 107, 53, 0.25) 0%, rgba(0, 0, 0, 0) 70%);
}

.glow-2 {
	bottom: -10%;
	left: -10%;
	width: 50vw;
	height: 50vw;
	background: radial-gradient(circle, rgba(155, 81, 224, 0.25) 0%, rgba(0, 0, 0, 0) 70%);
	animation-delay: -5s;
}

@keyframes pulseGlow { 
	0% { transform: scale(1) translate(0, 0); opacity: 0.4; }
	100% { transform: scale(1.15) translate(3%, 3%); opacity: 0.6; }
}

/* ==========================================================================
   3. LOGIN CARD & FORM
   ========================================================================== */
.login-container {
	width: 100%;
	max-width: 460px;
	position: relative;
	z-index: 10;
	animation: cardEntrance 0.8s cubic-bezier(0.16, 1, 0.3, 1) forwards;
}

@keyframes cardEntrance {
	0% { opacity: 0; transform: translateY(30px) scale(0.97); }
	100% { opacity: 1; transform: translateY(0) scale(1); }
}

.login-card {
	background: rgba(255, 255, 255, 0.03);
	backdrop-filter: var(--blur-glass);
	-webkit-backdrop-filter: var(--blur-glass);
	border: 1px solid var(--border-glass);
	border-radius: 32px;
	padding: 48px 40px;
	box-shadow: 0 30px 60px rgba(0, 0, 0, 0.6), 0 0 40px rgba(226, 177, 85, 0.05);
	position: relative;
	overflow: hidden;
}

/* Top Accent Border Line */
.login-card::before {
	content: '';
	position: absolute;
	top: 0;
	left: 0;
	right: 0;
	height: 3px;
	background: var(--accent-gradient);
}

.brand-header {
	text-align: center;
	margin-bottom: 32px;
}

.logo {
	font-family: var(--font-serif);
	font-size: 2.2rem;
	font-weight: 800;
	color: var(--text-primary);
	text-decoration: none;
	display: inline-flex;
	align-items: center;
	gap: 6px;
	letter-spacing: -0.5px;
	margin-bottom: 8px;
}

.logo span {
	width: 9px;
	height: 9px;
	background: var(--accent-orange);
	border-radius: 50%;
	display: inline-block;
	box-shadow: 0 0 12px var(--accent-orange);
}

.brand-header h2 {
	font-size: 1.5rem;
	font-weight: 700;
	margin-bottom: 6px;
}

.brand-header p {
	color: var(--text-secondary);
	font-size: 0.9rem;
}

/* Form Controls */
.form-group {
	margin-bottom: 22px;
	position: relative;
}

.form-label {
	display: block;
	font-size: 0.85rem;
	font-weight: 600;
	color: var(--text-secondary);
	margin-bottom: 8px;
	letter-spacing: 0.3px;
}

.input-wrapper {
	position: relative;
	display: flex;
	align-items: center;
}

.input-icon {
	position: absolute;
	left: 18px;
	color: var(--text-muted);
	font-size: 1.05rem;
	transition: var(--transition-smooth);
	pointer-events: none;
}

.form-input {
	width: 100%;
	padding: 14px 18px 14px 50px;
	background: rgba(255, 255, 255, 0.04);
	border: 1px solid var(--border-glass);
	border-radius: 16px;
	color: var(--text-primary);
	font-family: var(--font-sans);
	font-size: 0.95rem;
	outline: none;
	transition: var(--transition-smooth);
}

/* Input Focus States & Glow Effects */
.form-input:focus {
	background: rgba(255, 255, 255, 0.07);
	border-color: var(--accent-gold);
	box-shadow: 0 0 20px rgba(226, 177, 85, 0.2);
}

.form-input:focus + .input-icon, 
.input-wrapper:focus-within .input-icon {
	color: var(--accent-gold);
}

.password-toggle {
	position: absolute;
	right: 18px;
	color: var(--text-muted);
	cursor: pointer;
	font-size: 1rem;
	transition: var(--transition-smooth);
}

.password-toggle:hover {
	color: var(--text-primary);
}

/* Options Bar (Remember Me & Forgot Password) */
.form-options {
	display: flex;
	align-items: center;
	justify-content: space-between;
	margin-bottom: 24px;
	font-size: 0.85rem;
}

.remember-me {
	display: flex;
	align-items: center;
	gap: 8px;
	color: var(--text-secondary);
	cursor: pointer;
	user-select: none;
}

.remember-me input {
	accent-color: var(--accent-gold);
	width: 16px;
	height: 16px;
	cursor: pointer;
}

.forgot-link {
	color: var(--accent-gold);
	text-decoration: none;
	font-weight: 600;
	transition: var(--transition-smooth);
}

.forgot-link:hover {
	text-decoration: underline;
}

/* Submit Button */
.btn-submit {
	width: 100%;
	padding: 16px;
	border-radius: 100px;
	background: var(--accent-gradient);
	color: #000;
	font-weight: 700;
	font-size: 1rem;
	border: none;
	cursor: pointer;
	transition: var(--transition-smooth);
	box-shadow: 0 10px 30px rgba(255, 107, 53, 0.25);
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 10px;
}

.btn-submit:hover {
	transform: translateY(-3px) scale(1.02);
	box-shadow: 0 15px 40px rgba(226, 177, 85, 0.4);
}

.btn-submit i {
	transition: transform 0.3s ease;
}

.btn-submit:hover i {
	transform: translateX(4px);
}

/* Card Footer */
.card-footer-text {
	text-align: center;
	margin-top: 24px;
	font-size: 0.9rem;
	color: var(--text-secondary);
}

.card-footer-text a {
	color: var(--accent-gold);
	text-decoration: none;
	font-weight: 600;
	transition: var(--transition-smooth);
}

.card-footer-text a:hover {
	text-decoration: underline;
}
</style>
</head>
<body>

	<!-- Ambient Background Light Drops -->
	<div class="ambient-glow glow-1"></div>
	<div class="ambient-glow glow-2"></div>

	<div class="login-container">
		<div class="login-card">
			
			<div class="brand-header">
				<a href="restaurant.jsp" class="logo">AURA<span></span></a>
				<h2>Welcome Back</h2>
				<p>Sign in to your culinary account</p>
			</div>
				
				
				<!-- Capture redirect parameter from URL (e.g. ?redirect=checkout) -->
			<%
			String redirectTarget = request.getParameter("redirect");
			if (redirectTarget == null) {
				redirectTarget = "";
			}
			%>
			<form action="LoginServlet" method="POST" id="loginForm">
					<!-- Hidden input to pass the redirect target back to LoginServlet -->
    				<input type="hidden" name="redirect" value="<%= redirectTarget %>">
				<!-- Username or Email -->
				<div class="form-group">
					<label class="form-label">Username / Email</label>
					<div class="input-wrapper">
						<input type="text" name="username" class="form-input" placeholder="Enter username or email" required>
						<i class="fa-regular fa-user input-icon"></i>
					</div>
				</div>

				<!-- Password -->
				<div class="form-group">
					<label class="form-label">Password</label>
					<div class="input-wrapper">
						<input type="password" name="password" id="passwordInput" class="form-input" placeholder="••••••••" required>
						<i class="fa-solid fa-lock input-icon"></i>
						<i class="fa-regular fa-eye password-toggle" id="togglePassword"></i>
					</div>
				</div>

				<!-- Remember Me & Forgot Link -->
				<div class="form-options">
					<label class="remember-me">
						<input type="checkbox" name="rememberMe">
						<span>Remember me</span>
					</label>
					<a href="#" class="forgot-link">Forgot Password?</a>
				</div>

				<!-- Submit Button -->
				<button type="submit" class="btn-submit">
					<span>Sign In</span>
					<i class="fa-solid fa-arrow-right"></i>
				</button>

			</form>

			<div class="card-footer-text">
				Don't have an account? <a href="UserRegistration.jsp">Create One</a>
			</div>

		</div>
	</div>

	<!-- Interactive Logic -->
	<script>
		// Password Visibility Toggle
		const togglePassword = document.getElementById('togglePassword');
		const passwordInput = document.getElementById('passwordInput');

		togglePassword.addEventListener('click', function () {
			const type = passwordInput.getAttribute('type') === 'password' ? 'text' : 'password';
			passwordInput.setAttribute('type', type);
			this.classList.toggle('fa-eye');
			this.classList.toggle('fa-eye-slash');
		});
	</script>

</body>
</html>