<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.food.Model.Cart, com.food.Model.CartItem"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>AURA | Secure Checkout</title>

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
	--transition-bounce: all 0.5s cubic-bezier(0.34, 1.56, 0.64, 1);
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

/* Custom Scrollbar */
::-webkit-scrollbar {
	width: 10px;
}

::-webkit-scrollbar-track {
	background: rgba(5, 5, 8, 0.8);
}

::-webkit-scrollbar-thumb {
	background: rgba(255, 255, 255, 0.15);
	border-radius: 5px;
	border: 2px solid var(--bg-main);
}

/* Ambient Background Lighting Drops */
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

.container {
	max-width: 1280px;
	margin: 0 auto;
	padding: 0 24px;
	width: 100%;
}

.glass-panel {
	background: var(--bg-card);
	backdrop-filter: var(--blur-glass);
	-webkit-backdrop-filter: var(--blur-glass);
	border: 1px solid var(--border-glass);
	border-radius: 24px;
}

/* Header */
header {
	position: fixed;
	top: 0;
	left: 0;
	width: 100%;
	z-index: 1000;
	padding: 20px 0;
	transition: var(--transition-smooth);
}

header.scrolled {
	padding: 12px 0;
	background: rgba(5, 5, 8, 0.85);
	backdrop-filter: blur(20px);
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

.back-link {
	color: var(--text-secondary);
	text-decoration: none;
	font-size: 0.95rem;
	font-weight: 500;
	display: inline-flex;
	align-items: center;
	gap: 8px;
	transition: var(--transition-smooth);
}

.back-link:hover {
	color: var(--accent-gold);
	transform: translateX(-4px);
}

/* Layout */
main {
	padding-top: 130px;
	padding-bottom: 80px;
	flex: 1;
}

.page-title-section {
	margin-bottom: 36px;
	display: flex;
	align-items: center;
	gap: 16px;
}

.title-icon {
	width: 52px;
	height: 52px;
	border-radius: 16px;
	background: rgba(226, 177, 85, 0.15);
	color: var(--accent-gold);
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 1.4rem;
	border: 1px solid rgba(226, 177, 85, 0.3);
}

.page-title-section h1 {
	font-family: var(--font-serif);
	font-size: 2.2rem;
	font-weight: 800;
}

.checkout-grid {
	display: grid;
	grid-template-columns: 1fr 420px;
	gap: 32px;
	align-items: start;
}

.checkout-form-card {
	padding: 36px;
}

.section-legend {
	font-size: 1.25rem;
	font-weight: 700;
	margin-bottom: 24px;
	display: flex;
	align-items: center;
	gap: 10px;
	color: var(--text-primary);
}

.section-legend i { color: var(--accent-gold); }

.form-group { margin-bottom: 22px; }

.form-label {
	display: block;
	font-size: 0.85rem;
	font-weight: 600;
	color: var(--text-secondary);
	margin-bottom: 8px;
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
	pointer-events: none;
}

.form-input, .form-textarea {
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

.form-textarea {
	padding-top: 14px;
	resize: vertical;
	min-height: 90px;
}

.form-input:focus, .form-textarea:focus {
	background: rgba(255, 255, 255, 0.07);
	border-color: var(--accent-gold);
	box-shadow: 0 0 20px rgba(226, 177, 85, 0.2);
}

.payment-grid {
	display: grid;
	grid-template-columns: repeat(2, 1fr);
	gap: 16px;
	margin-top: 10px;
}

.payment-option {
	position: relative;
	cursor: pointer;
}

.payment-option input[type="radio"] {
	position: absolute;
	opacity: 0;
	width: 0;
	height: 0;
}

.payment-box {
	display: flex;
	align-items: center;
	gap: 14px;
	padding: 16px 20px;
	background: rgba(255, 255, 255, 0.03);
	border: 1px solid var(--border-glass);
	border-radius: 16px;
	transition: var(--transition-smooth);
}

.payment-option input[type="radio"]:checked + .payment-box {
	background: rgba(226, 177, 85, 0.1);
	border-color: var(--accent-gold);
	box-shadow: 0 0 20px rgba(226, 177, 85, 0.2);
}

.payment-icon {
	font-size: 1.3rem;
	color: var(--text-muted);
}

.payment-option input[type="radio"]:checked + .payment-box .payment-icon {
	color: var(--accent-gold);
}

.payment-info h4 { font-size: 0.95rem; font-weight: 600; }
.payment-info p { font-size: 0.75rem; color: var(--text-muted); }

/* Order Summary */
.order-summary-panel {
	padding: 32px 28px;
	position: sticky;
	top: 100px;
}

.summary-title {
	font-size: 1.35rem;
	font-weight: 700;
	margin-bottom: 24px;
	padding-bottom: 16px;
	border-bottom: 1px solid var(--border-glass);
	display: flex;
	align-items: center;
	gap: 10px;
}

.summary-title i { color: var(--accent-gold); }

.summary-items-list {
	max-height: 240px;
	overflow-y: auto;
	margin-bottom: 20px;
}

.summary-item-row {
	display: flex;
	align-items: center;
	justify-content: space-between;
	margin-bottom: 14px;
	font-size: 0.9rem;
}

.item-name-qty {
	display: flex;
	align-items: center;
	gap: 10px;
	color: var(--text-primary);
}

.qty-badge {
	background: rgba(255, 255, 255, 0.08);
	border: 1px solid var(--border-glass-bright);
	padding: 2px 8px;
	border-radius: 100px;
	font-size: 0.75rem;
	color: var(--accent-gold);
	font-weight: 700;
}

.summary-row {
	display: flex;
	justify-content: space-between;
	margin-bottom: 14px;
	font-size: 0.95rem;
	color: var(--text-secondary);
}

.summary-row.total-row {
	margin-top: 20px;
	padding-top: 18px;
	border-top: 1px dashed var(--border-glass-bright);
	font-size: 1.25rem;
	font-weight: 800;
	color: var(--text-primary);
}

.grand-total-amount { color: var(--accent-gold); font-size: 1.5rem; }

.btn-place-order {
	width: 100%;
	padding: 18px;
	margin-top: 24px;
	border-radius: 100px;
	background: var(--accent-gradient);
	color: #000;
	font-weight: 700;
	font-size: 1.05rem;
	border: none;
	cursor: pointer;
	transition: var(--transition-smooth);
	box-shadow: 0 10px 30px rgba(255, 107, 53, 0.3);
	display: flex;
	align-items: center;
	justify-content: center;
	gap: 12px;
}

.btn-place-order:hover {
	transform: translateY(-3px) scale(1.02);
	box-shadow: 0 18px 45px rgba(226, 177, 85, 0.4);
}

/* ==========================================================================
   2. FULLSCREEN ZOMATO-STYLE SUCCESS ANIMATION OVERLAY
   ========================================================================== */
.order-overlay {
	position: fixed;
	top: 0;
	left: 0;
	width: 100vw;
	height: 100vh;
	background: #050508;
	z-index: 99999;
	display: flex;
	flex-direction: column;
	align-items: center;
	justify-content: center;
	opacity: 0;
	pointer-events: none;
	transform: scale(1.1);
	transition: transform 0.6s cubic-bezier(0.16, 1, 0.3, 1), opacity 0.4s ease;
}

.order-overlay.active {
	opacity: 1;
	pointer-events: all;
	transform: scale(1);
}

.order-overlay.zoom-out {
	transform: scale(0.85);
	opacity: 0;
}

.success-circle-container {
	position: relative;
	width: 140px;
	height: 140px;
	display: flex;
	align-items: center;
	justify-content: center;
	margin-bottom: 28px;
}

.ring-pulse {
	position: absolute;
	width: 100%;
	height: 100%;
	border-radius: 50%;
	border: 3px solid var(--accent-gold);
	animation: pulseRing 1.5s infinite cubic-bezier(0.215, 0.61, 0.355, 1);
}

@keyframes pulseRing {
	0% { transform: scale(0.8); opacity: 0.8; }
	100% { transform: scale(1.6); opacity: 0; }
}

.success-icon-box {
	width: 120px;
	height: 120px;
	border-radius: 50%;
	background: var(--accent-gradient);
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 3.5rem;
	color: #000;
	box-shadow: 0 0 50px rgba(226, 177, 85, 0.6);
	animation: popCheck 0.5s cubic-bezier(0.34, 1.56, 0.64, 1) forwards;
}

@keyframes popCheck {
	0% { transform: scale(0); opacity: 0; }
	100% { transform: scale(1); opacity: 1; }
}

.overlay-title {
	font-family: var(--font-serif);
	font-size: 2.5rem;
	font-weight: 800;
	margin-bottom: 10px;
	background: var(--accent-gradient);
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
	animation: fadeInUp 0.5s 0.2s ease forwards;
	opacity: 0;
}

.overlay-subtitle {
	color: var(--text-secondary);
	font-size: 1.1rem;
	animation: fadeInUp 0.5s 0.3s ease forwards;
	opacity: 0;
}

@keyframes fadeInUp {
	from { opacity: 0; transform: translateY(15px); }
	to { opacity: 1; transform: translateY(0); }
}

@media (max-width: 992px) {
	.checkout-grid { grid-template-columns: 1fr; }
	.payment-grid { grid-template-columns: 1fr; }
}
</style>
</head>
<body id="top">

	<!-- FULLSCREEN SUCCESS ANIMATION OVERLAY -->
	<div class="order-overlay" id="orderOverlay">
		<div class="success-circle-container">
			<div class="ring-pulse"></div>
			<div class="success-icon-box">
				<i class="fa-solid fa-check"></i>
			</div>
		</div>
		<h2 class="overlay-title">Order Confirmed!</h2>
		<p class="overlay-subtitle">Preparing your culinary experience...</p>
	</div>

	<!-- Ambient Glows -->
	<div class="ambient-glow glow-1"></div>
	<div class="ambient-glow glow-2"></div>

	<!-- Header Nav -->
	<header id="header">
		<div class="container nav-container">
			<a href="callRestaurantServlet#top" class="logo">AURA<span></span></a>
			<a href="CartPage.jsp" class="back-link">
				<i class="fa-solid fa-arrow-left"></i> Back to Cart
			</a>
		</div>
	</header>

	<main>
		<div class="container">
			
			<div class="page-title-section">
				<div class="title-icon">
					<i class="fa-solid fa-shield-halved"></i>
				</div>
				<div>
					<h1>Checkout & Delivery</h1>
					<p style="color: var(--text-secondary); font-size: 0.9rem;">Complete your details to confirm the culinary order</p>
				</div>
			</div>

			<div class="checkout-grid">
				
				<!-- Left Form: Delivery & Contact Details -->
				<div class="glass-panel checkout-form-card">
					<form action="OrderServlet" method="POST" id="checkoutForm">
						
						<!-- Section 1: Customer Details -->
						<div class="section-legend">
							<i class="fa-regular fa-user"></i> Customer Details
						</div>

						<div class="form-group">
							<label class="form-label">Full Name</label>
							<div class="input-wrapper">
								<input type="text" name="fullName" class="form-input" placeholder="e.g. Alexander Pierce" 
								       value="<%= session.getAttribute("username") != null ? session.getAttribute("username") : "" %>" required>
								<i class="fa-regular fa-user input-icon"></i>
							</div>
						</div>

						<div class="form-group">
							<label class="form-label">Mobile Number</label>
							<div class="input-wrapper">
								<input type="tel" name="mobileNumber" class="form-input" placeholder="+91 98765 43210" pattern="[0-9]{10}" title="Please enter a valid 10-digit mobile number" required>
								<i class="fa-solid fa-mobile-screen input-icon"></i>
							</div>
						</div>

						<!-- Section 2: Delivery Address -->
						<div class="section-legend" style="margin-top: 36px;">
							<i class="fa-solid fa-location-dot"></i> Delivery Address
						</div>

						<div class="form-group">
							<label class="form-label">Street Address & Landmark</label>
							<div class="input-wrapper">
								<textarea name="deliveryAddress" class="form-textarea" placeholder="Provide complete house/flat address with landmark..." required></textarea>
								<i class="fa-solid fa-house-chimney input-icon" style="top: 18px;"></i>
							</div>
						</div>

						<!-- Section 3: Payment Method -->
						<div class="section-legend" style="margin-top: 36px;">
							<i class="fa-solid fa-credit-card"></i> Select Payment Mode
						</div>

						<div class="payment-grid">
							<label class="payment-option">
								<input type="radio" name="paymentMode" value="UPI" checked>
								<div class="payment-box">
									<i class="fa-solid fa-qrcode payment-icon"></i>
									<div class="payment-info">
										<h4>UPI / GPay / PhonePe</h4>
										<p>Instant digital payment</p>
									</div>
								</div>
							</label>

							<label class="payment-option">
								<input type="radio" name="paymentMode" value="CARD">
								<div class="payment-box">
									<i class="fa-solid fa-credit-card payment-icon"></i>
									<div class="payment-info">
										<h4>Credit / Debit Card</h4>
										<p>Visa, Mastercard, Amex</p>
									</div>
								</div>
							</label>

							<label class="payment-option">
								<input type="radio" name="paymentMode" value="NET_BANKING">
								<div class="payment-box">
									<i class="fa-solid fa-building-columns payment-icon"></i>
									<div class="payment-info">
										<h4>Net Banking</h4>
										<p>All major banks supported</p>
									</div>
								</div>
							</label>

							<label class="payment-option">
								<input type="radio" name="paymentMode" value="COD">
								<div class="payment-box">
									<i class="fa-solid fa-hand-holding-dollar payment-icon"></i>
									<div class="payment-info">
										<h4>Cash on Delivery</h4>
										<p>Pay when food arrives</p>
									</div>
								</div>
							</label>
						</div>

					</form>
				</div>

				<!-- Right Panel: Live Order Summary -->
				<div class="glass-panel order-summary-panel">
					
					<h2 class="summary-title">
						<i class="fa-solid fa-receipt"></i> Order Summary
					</h2>

					<%
					Cart cart = (Cart) session.getAttribute("cart");
					double subtotal = 0;
					double deliveryFee = 25.0;
					double tax = 27.92;
					double grandTotal = 0;

					if (cart != null && !cart.getItems().isEmpty()) {
					%>
					
					<div class="summary-items-list">
						<%
						for (CartItem item : cart.getItems().values()) {
							subtotal += item.getTotalPrice();
						%>
						<div class="summary-item-row">
							<div class="item-name-qty">
								<span class="qty-badge"><%= item.getQuantity() %>x</span>
								<span><%= item.getName() %></span>
							</div>
							<span style="color: var(--text-secondary);">₹<%= item.getTotalPrice() %></span>
						</div>
						<%
						}
						grandTotal = subtotal + deliveryFee + tax;
						%>
					</div>

					<div class="summary-row" style="border-top: 1px solid var(--border-glass); padding-top: 14px;">
						<span>Items Subtotal</span>
						<span>₹<%= subtotal %></span>
					</div>

					<div class="summary-row">
						<span>Climate Delivery Vault Fee</span>
						<span>₹<%= deliveryFee %></span>
					</div>

					<div class="summary-row">
						<span>Taxes & Service Charge</span>
						<span>₹<%= tax %></span>
					</div>

					<div class="summary-row total-row">
						<span>Grand Total</span>
						<span class="grand-total-amount">₹<%= grandTotal %></span>
					</div>

					<!-- Direct Button call without invalid <a> wrapper -->
					<button type="button" class="btn-place-order" onclick="triggerOrderAnimation()">
						<span>Confirm & Place Order</span>
						<i class="fa-solid fa-arrow-right"></i>
					</button>

					<%
					} else {
					%>
					<p style="color: var(--text-muted); text-align: center; padding: 20px 0;">
						No items in cart to checkout.
					</p>
					<a href="callRestaurantServlet#menu" class="btn-place-order" style="text-decoration: none;">
						<span>Browse Menu</span>
					</a>
					<%
					}
					%>

				</div>

			</div>

		</div>
	</main>

	<!-- Lenis Smooth Scroll Script -->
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

		const header = document.getElementById("header");
		lenis.on("scroll", ({ scroll }) => {
			if (scroll > 30) {
				header.classList.add("scrolled");
			} else {
				header.classList.remove("scrolled");
			}
		});

		function triggerOrderAnimation() {
		    const form = document.getElementById('checkoutForm');
		    
		    if (!form.checkValidity()) {
		        form.reportValidity();
		        return;
		    }

		    const overlay = document.getElementById('orderOverlay');

		    if (overlay) {
		        overlay.classList.add('active');

		        setTimeout(() => {
		            overlay.classList.add('zoom-out');
		        }, 1800);
		    }

		    setTimeout(() => {
		        form.action = "OrderServlet";
		        form.submit();
		    }, 2200);
		}
	</script>
</body>
</html>