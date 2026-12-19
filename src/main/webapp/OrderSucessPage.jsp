<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.food.Model.Cart, com.food.Model.CartItem"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>AURA | Order Confirmed</title>

<!-- Fonts -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;0,800;1,400&family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">

<!-- FontAwesome Icons -->
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<!-- Lenis Smooth Scroll CSS -->
<link rel="stylesheet" href="https://unpkg.com/lenis@1.1.18/dist/lenis.css">

<style>
/* ==========================================================================
   1. SYSTEM DESIGN & VARIABLES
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
	--font-sans: 'Poppins', 'Plus Jakarta Sans', sans-serif;
	--font-serif: 'Playfair Display', Georgia, serif;
	--blur-glass: blur(24px);
	--transition-smooth: all 0.4s cubic-bezier(0.16, 1, 0.3, 1);
}

* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
	-webkit-font-smoothing: antialiased;
}

html {
	font-size: 16px;
	background-color: var(--bg-main);
	color: var(--text-primary);
	font-family: var(--font-sans);
	overflow-x: hidden;
}

body {
	position: relative;
	min-height: 100vh;
	display: flex;
	flex-direction: column;
}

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
	left: 20%;
	width: 50vw;
	height: 50vw;
	background: radial-gradient(circle, rgba(36, 150, 63, 0.2) 0%, rgba(0, 0, 0, 0) 70%);
}

.glow-2 {
	bottom: -10%;
	right: -10%;
	width: 50vw;
	height: 50vw;
	background: radial-gradient(circle, rgba(226, 177, 85, 0.2) 0%, rgba(0, 0, 0, 0) 70%);
	animation-delay: -5s;
}

@keyframes pulseGlow { 
	0% { transform: scale(1) translate(0, 0); opacity: 0.4; }
	100% { transform: scale(1.15) translate(3%, 3%); opacity: 0.6; }
}

.container {
	max-width: 1000px;
	margin: 0 auto;
	padding: 0 24px;
	width: 100%;
}

.glass-panel {
	background: var(--bg-card);
	backdrop-filter: var(--blur-glass);
	-webkit-backdrop-filter: var(--blur-glass);
	border: 1px solid var(--border-glass);
	border-radius: 32px;
}

/* Header */
header {
	padding: 24px 0;
	border-bottom: 1px solid var(--border-glass);
}

.nav-container {
	display: flex;
	align-items: center;
	justify-content: space-between;
}

.logo {
	font-family: var(--font-serif);
	font-size: 1.8rem;
	font-weight: 800;
	color: var(--text-primary);
	text-decoration: none;
	display: flex;
	align-items: center;
	gap: 8px;
}

.logo span {
	width: 8px;
	height: 8px;
	background: var(--accent-orange);
	border-radius: 50%;
	box-shadow: 0 0 10px var(--accent-orange);
}

/* Hero Section */
main {
	padding: 60px 0 80px;
	flex: 1;
}

.success-hero {
	text-align: center;
	margin-bottom: 48px;
}

.success-icon-badge {
	width: 90px;
	height: 90px;
	border-radius: 50%;
	background: rgba(36, 150, 63, 0.15);
	border: 2px solid #24963f;
	color: #3CD070;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 2.8rem;
	margin: 0 auto 24px;
	box-shadow: 0 0 40px rgba(36, 150, 63, 0.3);
	animation: popIn 0.6s cubic-bezier(0.34, 1.56, 0.64, 1) forwards;
}

@keyframes popIn {
	0% { transform: scale(0); opacity: 0; }
	100% { transform: scale(1); opacity: 1; }
}

.success-title {
	font-family: var(--font-serif);
	font-size: 2.8rem;
	font-weight: 800;
	margin-bottom: 8px;
}

.order-id-tag {
	color: var(--accent-gold);
	font-size: 1.1rem;
	font-weight: 600;
}

.delivery-timer-card {
	display: inline-flex;
	align-items: center;
	gap: 20px;
	padding: 16px 36px;
	margin-top: 28px;
	border-radius: 100px;
	background: rgba(255, 255, 255, 0.04);
	border: 1px solid var(--border-glass-bright);
	box-shadow: 0 20px 40px rgba(0, 0, 0, 0.5);
}

.timer-label { font-size: 0.9rem; color: var(--text-secondary); }

.timer-value {
	font-size: 1.8rem;
	font-weight: 800;
	color: var(--text-primary);
	font-family: monospace;
}

/* Scooter Tracker */
.tracker-card {
	padding: 40px;
	margin-bottom: 40px;
	position: relative;
	overflow: hidden;
}

.track-container {
	position: relative;
	padding: 50px 20px 20px;
}

.track-bar-bg {
	width: 100%;
	height: 6px;
	background: rgba(255, 255, 255, 0.1);
	border-radius: 10px;
	position: relative;
}

.track-bar-fill {
	width: 65%;
	height: 100%;
	background: var(--accent-gradient);
	border-radius: 10px;
	box-shadow: 0 0 15px var(--accent-orange);
}

.scooter-wrapper {
	position: absolute;
	top: 10px;
	left: calc(65% - 30px);
	animation: rideVibe 0.6s infinite alternate ease-in-out;
}

@keyframes rideVibe {
	0% { transform: translateY(0); }
	100% { transform: translateY(-4px); }
}

.scooter-icon {
	font-size: 2.2rem;
	color: var(--accent-gold);
	filter: drop-shadow(0 0 10px rgba(226, 177, 85, 0.6));
}

.status-steps-grid {
	display: grid;
	grid-template-columns: repeat(4, 1fr);
	margin-top: 36px;
	text-align: center;
}

.step-node {
	display: flex;
	flex-direction: column;
	align-items: center;
	gap: 10px;
	opacity: 0.4;
}

.step-node.completed, .step-node.active { opacity: 1; }

.step-circle {
	width: 44px;
	height: 44px;
	border-radius: 50%;
	background: rgba(255, 255, 255, 0.05);
	border: 1px solid var(--border-glass-bright);
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 1.1rem;
	color: var(--text-muted);
}

.step-node.completed .step-circle {
	background: #24963f;
	border-color: #3CD070;
	color: #FFF;
	box-shadow: 0 0 15px rgba(36, 150, 63, 0.4);
}

.step-node.active .step-circle {
	background: var(--accent-gradient);
	border-color: transparent;
	color: #000;
	box-shadow: 0 0 20px rgba(255, 107, 53, 0.5);
}

.step-title { font-size: 0.85rem; font-weight: 600; }

.receipt-grid {
	display: grid;
	grid-template-columns: 1.2fr 0.8fr;
	gap: 32px;
}

.receipt-card { padding: 32px; }

.card-title {
	font-size: 1.2rem;
	font-weight: 700;
	margin-bottom: 20px;
	padding-bottom: 12px;
	border-bottom: 1px solid var(--border-glass);
	display: flex;
	align-items: center;
	gap: 10px;
}

.card-title i { color: var(--accent-gold); }

.receipt-info-row {
	display: flex;
	justify-content: space-between;
	margin-bottom: 14px;
	font-size: 0.9rem;
	color: var(--text-secondary);
}

.receipt-info-row strong { color: var(--text-primary); }

.btn-home {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	gap: 10px;
	width: 100%;
	padding: 16px;
	margin-top: 24px;
	border-radius: 100px;
	background: rgba(255, 255, 255, 0.05);
	border: 1px solid var(--border-glass-bright);
	color: var(--text-primary);
	font-weight: 700;
	text-decoration: none;
	transition: var(--transition-smooth);
}

.btn-home:hover {
	background: var(--text-primary);
	color: var(--bg-main);
	transform: translateY(-2px);
}

@media (max-width: 768px) {
	.receipt-grid { grid-template-columns: 1fr; }
	.status-steps-grid { grid-template-columns: repeat(2, 1fr); gap: 20px; }
	.success-title { font-size: 2rem; }
}
</style>
</head>
<body>

	<!-- Ambient Glows -->
	<div class="ambient-glow glow-1"></div>
	<div class="ambient-glow glow-2"></div>

	<!-- Header -->
	<header>
		<div class="container nav-container">
			<a href="callRestaurantServlet" class="logo">AURA<span></span></a>
			<span style="font-size: 0.9rem; color: var(--text-secondary);">Order Status</span>
		</div>
	</header>

	<main>
		<div class="container">
			
			<!-- Hero Success Header -->
			<div class="success-hero">
				<div class="success-icon-badge">
					<i class="fa-solid fa-check"></i>
				</div>
				<h1 class="success-title">Order Placed Successfully!</h1>
				<p class="order-id-tag">Order ID: #AURA-<%= (int)(Math.random() * 90000) + 10000 %></p>

				<div class="delivery-timer-card">
					<i class="fa-solid fa-clock-rotate-left" style="color: var(--accent-gold); font-size: 1.4rem;"></i>
					<div style="text-align: left;">
						<div class="timer-label">Estimated Delivery Time</div>
						<div class="timer-value" id="countdownTimer">28:00</div>
					</div>
				</div>
			</div>

			<!-- SCOOTER TRACKER CARD -->
			<div class="glass-panel tracker-card">
				<div class="track-container">
					<div class="track-bar-bg">
						<div class="track-bar-fill"></div>
					</div>
					<div class="scooter-wrapper">
						<i class="fa-solid fa-motorcycle scooter-icon"></i>
					</div>
				</div>

				<div class="status-steps-grid">
					<div class="step-node completed">
						<div class="step-circle"><i class="fa-solid fa-check"></i></div>
						<span class="step-title">Order Placed</span>
					</div>

					<div class="step-node completed">
						<div class="step-circle"><i class="fa-solid fa-fire"></i></div>
						<span class="step-title">Preparing Dish</span>
					</div>

					<div class="step-node active">
						<div class="step-circle"><i class="fa-solid fa-shield-halved"></i></div>
						<span class="step-title">In Thermal Vault</span>
					</div>

					<div class="step-node">
						<div class="step-circle"><i class="fa-solid fa-house-chimney"></i></div>
						<span class="step-title">Delivered</span>
					</div>
				</div>
			</div>

			<!-- ORDER RECEIPT DETAILS -->
			<div class="receipt-grid">
				
				<div class="glass-panel receipt-card">
					<h3 class="card-title">
						<i class="fa-solid fa-location-dot"></i> Delivery Details
					</h3>
					
					<div class="receipt-info-row">
						<span>Customer Name:</span>
						<strong><%= request.getParameter("fullName") != null ? request.getParameter("fullName") : "Valued Guest" %></strong>
					</div>

					<div class="receipt-info-row">
						<span>Contact Number:</span>
						<strong><%= request.getParameter("mobileNumber") != null ? request.getParameter("mobileNumber") : "Not Provided" %></strong>
					</div>

					<div class="receipt-info-row">
						<span>Payment Mode:</span>
						<strong><%= request.getParameter("paymentMode") != null ? request.getParameter("paymentMode") : "UPI" %></strong>
					</div>

					<div class="receipt-info-row" style="margin-top: 16px; flex-direction: column; gap: 6px;">
						<span>Delivery Destination:</span>
						<strong style="line-height: 1.5; color: var(--text-secondary);">
							<%= request.getParameter("deliveryAddress") != null ? request.getParameter("deliveryAddress") : "Provided at Checkout" %>
						</strong>
					</div>
				</div>

				<div class="glass-panel receipt-card" style="display: flex; flex-direction: column; justify-content: space-between;">
					<div>
						<h3 class="card-title">
							<i class="fa-solid fa-headset"></i> Need Help?
						</h3>
						<p style="color: var(--text-muted); font-size: 0.9rem; line-height: 1.6;">
							Your dish is securely sealed in a active thermal vault. Our white-glove concierge is available 24/7.
						</p>
					</div>

					<a href="callRestaurantServlet" class="btn-home">
						<i class="fa-solid fa-utensils"></i> Order More Dishes
					</a>
				</div>

			</div>

		</div>
	</main>

	<!-- Lenis Smooth Scroll -->
	<script src="https://unpkg.com/lenis@1.1.18/dist/lenis.min.js"></script>

	<script>
		const lenis = new Lenis({
			duration: 1.2,
			easing: (t) => Math.min(1, 1.001 - Math.pow(2, -10 * t)),
			smoothWheel: true
		});

		function raf(time) {
			lenis.raf(time);
			requestAnimationFrame(raf);
		}
		requestAnimationFrame(raf);

		// Countdown Timer
		let duration = 28 * 60;
		const timerDisplay = document.getElementById('countdownTimer');

		const countdownInterval = setInterval(() => {
			let minutes = Math.floor(duration / 60);
			let seconds = duration % 60;

			minutes = minutes < 10 ? "0" + minutes : minutes;
			seconds = seconds < 10 ? "0" + seconds : seconds;

			timerDisplay.textContent = minutes + ":" + seconds;

			if (--duration < 0) {
				clearInterval(countdownInterval);
				timerDisplay.textContent = "Arriving Any Moment!";
			}
		}, 1000);
	</script>
</body>
</html>