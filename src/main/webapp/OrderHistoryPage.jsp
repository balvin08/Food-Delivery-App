<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.food.Model.Order, com.food.Model.OrderItem"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>AURA | Order History</title>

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
   SYSTEM DESIGN & VARIABLES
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

/* Ambient Background Glows */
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
	background: radial-gradient(circle, rgba(255, 107, 53, 0.2) 0%, rgba(0, 0, 0, 0) 70%);
}

.glow-2 {
	bottom: -10%;
	left: -10%;
	width: 50vw;
	height: 50vw;
	background: radial-gradient(circle, rgba(155, 81, 224, 0.2) 0%, rgba(0, 0, 0, 0) 70%);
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

/* Order History Cards */
.order-card {
	padding: 28px;
	margin-bottom: 28px;
	transition: var(--transition-smooth);
}

.order-card:hover {
	border-color: var(--border-glass-bright);
	box-shadow: 0 10px 30px rgba(0, 0, 0, 0.5);
}

.order-card-header {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding-bottom: 18px;
	border-bottom: 1px solid var(--border-glass);
	margin-bottom: 20px;
}

.order-meta-info {
	display: flex;
	flex-direction: column;
	gap: 4px;
}

.order-id-title {
	font-size: 1.15rem;
	font-weight: 700;
	color: var(--accent-gold);
	display: flex;
	align-items: center;
	gap: 8px;
}

.order-timestamp {
	font-size: 0.85rem;
	color: var(--text-muted);
}

.status-badge {
	padding: 6px 16px;
	border-radius: 100px;
	font-size: 0.8rem;
	font-weight: 600;
	background: rgba(36, 150, 63, 0.15);
	color: #3CD070;
	border: 1px solid rgba(36, 150, 63, 0.3);
	display: inline-flex;
	align-items: center;
	gap: 6px;
}

/* Items List */
.order-items-container {
	margin-bottom: 20px;
}

.order-item-row {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding: 10px 0;
	font-size: 0.95rem;
	border-bottom: 1px dashed rgba(255, 255, 255, 0.05);
}

.order-item-row:last-child {
	border-bottom: none;
}

.item-title-qty {
	display: flex;
	align-items: center;
	gap: 12px;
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

.item-price {
	color: var(--text-secondary);
}

/* Footer Details */
.order-card-footer {
	display: flex;
	justify-content: space-between;
	align-items: center;
	padding-top: 18px;
	border-top: 1px solid var(--border-glass);
	margin-top: 10px;
}

.payment-mode-tag {
	font-size: 0.85rem;
	color: var(--text-secondary);
	display: flex;
	align-items: center;
	gap: 8px;
}

.payment-mode-tag strong {
	color: var(--text-primary);
}

.grand-total-amount {
	font-size: 1.35rem;
	font-weight: 800;
	color: var(--accent-gold);
}

/* Empty State */
.empty-history-card {
	padding: 60px 20px;
	text-align: center;
}

.empty-icon-circle {
	width: 80px;
	height: 80px;
	border-radius: 50%;
	background: rgba(255, 255, 255, 0.03);
	border: 1px solid var(--border-glass);
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 2rem;
	color: var(--text-muted);
	margin: 0 auto 20px;
}

.btn-explore {
	display: inline-flex;
	align-items: center;
	gap: 10px;
	padding: 14px 28px;
	margin-top: 24px;
	border-radius: 100px;
	background: var(--accent-gradient);
	color: #000;
	font-weight: 700;
	text-decoration: none;
	transition: var(--transition-smooth);
}

.btn-explore:hover {
	transform: translateY(-2px);
	box-shadow: 0 10px 25px rgba(226, 177, 85, 0.3);
}

@media (max-width: 600px) {
	.order-card-header, .order-card-footer {
		flex-direction: column;
		align-items: flex-start;
		gap: 12px;
	}
}
</style>
</head>
<body id="top">

	<!-- Ambient Glows -->
	<div class="ambient-glow glow-1"></div>
	<div class="ambient-glow glow-2"></div>

	<!-- Header Nav -->
	<header id="header">
		<div class="container nav-container">
			<a href="callRestaurantServlet#top" class="logo">AURA<span></span></a>
			<a href="callRestaurantServlet" class="back-link">
				<i class="fa-solid fa-arrow-left"></i> Back to Kitchens
			</a>
		</div>
	</header>

	<main>
		<div class="container">
			
			<div class="page-title-section">
				<div class="title-icon">
					<i class="fa-solid fa-clock-rotate-left"></i>
				</div>
				<div>
					<h1>Order History</h1>
					<p style="color: var(--text-secondary); font-size: 0.9rem;">View your past culinary experiences and order receipts</p>
				</div>
			</div>

			<%
			List<Order> orderList = (List<Order>) request.getAttribute("orderList");

			if (orderList != null && !orderList.isEmpty()) {
				for (Order order : orderList) {
			%>

			<!-- ORDER CARD -->
			<div class="glass-panel order-card">
				
				<div class="order-card-header">
					<div class="order-meta-info">
						<span class="order-id-title">
							<i class="fa-solid fa-receipt"></i> Order #AURA-<%= order.getOrderId() %>
						</span>
						<span class="order-timestamp">
							Placed on <%= order.getCreatedDate() != null ? order.getCreatedDate() : "Recently" %>
						</span>
					</div>

					<span class="status-badge">
						<i class="fa-solid fa-circle-check"></i> <%= order.getStatus() %>
					</span>
				</div>

				<div class="order-items-container">
					<%
					if (order.getOrderItems() != null && !order.getOrderItems().isEmpty()) {
						for (OrderItem item : order.getOrderItems()) {
					%>
					<div class="order-item-row">
						<div class="item-title-qty">
							<span class="qty-badge"><%= item.getQuantity() %>x</span>
							<span><%= item.getItemName() %></span>
						</div>
						<span class="item-price">₹<%= item.getTotalPrice() %></span>
					</div>
					<%
						}
					} else {
					%>
					<p style="color: var(--text-muted); font-size: 0.85rem;">Items breakdown unavailable.</p>
					<%
					}
					%>
				</div>

				<div class="order-card-footer">
					<div class="payment-mode-tag">
						<i class="fa-solid fa-credit-card" style="color: var(--accent-gold);"></i>
						<span>Payment: <strong><%= order.getPaymentMode() %></strong></span>
					</div>

					<div class="grand-total-amount">
						₹<%= order.getTotalAmount() %>
					</div>
				</div>

			</div>

			<%
				}
			} else {
			%>

			<!-- EMPTY ORDER HISTORY VIEW -->
			<div class="glass-panel empty-history-card">
				<div class="empty-icon-circle">
					<i class="fa-solid fa-utensils"></i>
				</div>
				<h2 style="font-family: var(--font-serif); font-size: 1.8rem; margin-bottom: 8px;">No Orders Placed Yet</h2>
				<p style="color: var(--text-secondary); max-width: 450px; margin: 0 auto; font-size: 0.95rem;">
					Looks like you haven't indulged in an AURA dining experience yet. Explore our curated partner kitchens.
				</p>
				<a href="callRestaurantServlet#menu" class="btn-explore">
					<span>Explore Menus</span>
					<i class="fa-solid fa-arrow-right"></i>
				</a>
			</div>

			<%
			}
			%>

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
	</script>
</body>
</html>