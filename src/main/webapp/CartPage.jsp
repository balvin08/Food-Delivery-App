<%@page import="com.food.DAOImplemention.RestaurantDAO_IMP"%>
<%@page import="com.sun.jdi.Value"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page import="com.food.Model.Cart, com.food.Model.CartItem"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>AURA | Your Culinary Cart</title>

<!-- Fonts -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=Playfair+Display:ital,wght@0,600;0,800;1,400&family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&family=Poppins:wght@300;400;500;600;700&display=swap"
	rel="stylesheet">

<!-- FontAwesome Icons -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<!-- Lenis Smooth Scroll CSS -->
<link rel="stylesheet"
	href="https://unpkg.com/lenis@1.1.18/dist/lenis.css">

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

/* Reset & Base Styles */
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

::-webkit-scrollbar-thumb:hover {
	background: var(--accent-gold);
}

/* Ambient Background Lighting Drops */
.ambient-glow {
	position: fixed;
	border-radius: 50%;
	filter: blur(140px);
	z-index: -1;
	pointer-events: none;
	opacity: 0.5;
	animation: pulseGlow 10s infinite alternate
		cubic-bezier(0.45, 0.05, 0.55, 0.95);
}

.glow-1 {
	top: -10%;
	left: -10%;
	width: 50vw;
	height: 50vw;
	background: radial-gradient(circle, rgba(255, 107, 53, 0.25) 0%,
		rgba(0, 0, 0, 0) 70%);
}

.glow-2 {
	bottom: -10%;
	right: -10%;
	width: 50vw;
	height: 50vw;
	background: radial-gradient(circle, rgba(155, 81, 224, 0.25) 0%,
		rgba(0, 0, 0, 0) 70%);
	animation-delay: -5s;
}

@
keyframes pulseGlow { 0% {
	transform: scale(1) translate(0, 0);
	opacity: 0.4;
}

100
%
{
transform
:
scale(
1.15
)
translate(
3%
,
3%
);
opacity
:
0.6;
}
}
.container {
	max-width: 1280px;
	margin: 0 auto;
	padding: 0 24px;
	width: 100%;
}

/* Glassmorphism Panel */
.glass-panel {
	background: var(--bg-card);
	backdrop-filter: var(--blur-glass);
	-webkit-backdrop-filter: var(--blur-glass);
	border: 1px solid var(--border-glass);
	border-radius: 24px;
}

/* ==========================================================================
   2. HEADER & NAVIGATION
   ========================================================================== */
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
	letter-spacing: -0.5px;
}

.logo span {
	width: 8px;
	height: 8px;
	background: var(--accent-orange);
	border-radius: 50%;
	display: inline-block;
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

/* ==========================================================================
   3. CART PAGE LAYOUT
   ========================================================================== */
main {
	padding-top: 130px;
	padding-bottom: 80px;
	flex: 1;
}

.page-title-section {
	margin-bottom: 36px;
	display: flex;
	align-items: center;
	justify-content: space-between;
	flex-wrap: wrap;
	gap: 16px;
}

.title-group {
	display: flex;
	align-items: center;
	gap: 16px;
}

.title-icon {
	width: 52px;
	height: 52px;
	border-radius: 16px;
	background: rgba(255, 107, 53, 0.15);
	color: var(--accent-orange);
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 1.4rem;
	border: 1px solid rgba(255, 107, 53, 0.3);
}

.page-title-section h1 {
	font-family: var(--font-serif);
	font-size: 2.2rem;
	font-weight: 800;
}

.cart-item-count-badge {
	background: rgba(226, 177, 85, 0.15);
	color: var(--accent-gold);
	border: 1px solid rgba(226, 177, 85, 0.3);
	padding: 6px 16px;
	border-radius: 100px;
	font-size: 0.85rem;
	font-weight: 600;
}

.cart-layout {
	display: grid;
	grid-template-columns: 1fr 380px;
	gap: 32px;
	align-items: start;
}

/* ==========================================================================
   4. CART ITEMS LIST
   ========================================================================== */
.cart-items-container {
	display: flex;
	flex-direction: column;
	gap: 20px;
}

.cart-card {
	display: grid;
	grid-template-columns: 110px 1fr auto;
	gap: 20px;
	padding: 20px;
	align-items: center;
	position: relative;
	transition: var(--transition-bounce);
	animation: fadeInRow 0.4s ease forwards;
}

@
keyframes fadeInRow {from { opacity:0;
	transform: translateY(15px);
}

to {
	opacity: 1;
	transform: translateY(0);
}

}
.cart-card:hover {
	background: var(--bg-card-hover);
	border-color: var(--border-glass-bright);
	transform: translateY(-3px);
	box-shadow: 0 15px 35px rgba(0, 0, 0, 0.4);
}

.item-img-wrapper {
	width: 110px;
	height: 100px;
	border-radius: 16px;
	overflow: hidden;
	position: relative;
}

.item-img-wrapper img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	transition: var(--transition-smooth);
}

.cart-card:hover .item-img-wrapper img {
	transform: scale(1.08);
}

.item-info {
	display: flex;
	flex-direction: column;
	gap: 6px;
}

.item-title {
	font-size: 1.15rem;
	font-weight: 700;
	color: var(--text-primary);
}

.item-unit-price {
	font-size: 0.9rem;
	color: var(--text-muted);
}

.item-actions-subtotal {
	display: flex;
	align-items: center;
	gap: 28px;
}

/* Quantity Controls */
.qty-control {
	display: flex;
	align-items: center;
	background: rgba(0, 0, 0, 0.4);
	border: 1px solid var(--border-glass-bright);
	border-radius: 100px;
	padding: 4px;
}

.qty-btn {
	width: 32px;
	height: 32px;
	border-radius: 50%;
	background: rgba(255, 255, 255, 0.08);
	border: none;
	color: var(--text-primary);
	display: flex;
	align-items: center;
	justify-content: center;
	cursor: pointer;
	transition: var(--transition-smooth);
	font-size: 0.85rem;
}

.qty-btn:hover {
	background: var(--accent-gold);
	color: #000;
}

.qty-val {
	width: 36px;
	text-align: center;
	font-size: 0.95rem;
	font-weight: 700;
}

.item-subtotal {
	font-size: 1.25rem;
	font-weight: 800;
	color: var(--accent-gold);
	min-width: 90px;
	text-align: right;
}

.btn-remove {
	background: rgba(255, 82, 82, 0.1);
	border: 1px solid rgba(255, 82, 82, 0.2);
	color: #FF5252;
	width: 40px;
	height: 40px;
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	cursor: pointer;
	transition: var(--transition-smooth);
}

.btn-remove:hover {
	background: #FF5252;
	color: #FFF;
	transform: scale(1.1) rotate(8deg);
	box-shadow: 0 8px 20px rgba(255, 82, 82, 0.3);
}

.cart-bottom-bar {
	margin-top: 12px;
	display: flex;
	justify-content: space-between;
	align-items: center;
}

.btn-continue {
	display: inline-flex;
	align-items: center;
	gap: 10px;
	padding: 14px 28px;
	border-radius: 100px;
	background: rgba(255, 255, 255, 0.04);
	border: 1px solid var(--border-glass-bright);
	color: var(--text-primary);
	font-size: 0.95rem;
	font-weight: 600;
	text-decoration: none;
	transition: var(--transition-smooth);
}

.btn-continue:hover {
	background: rgba(255, 255, 255, 0.12);
	border-color: var(--accent-gold);
	transform: translateY(-2px);
}

/* ==========================================================================
   5. ORDER SUMMARY CARD
   ========================================================================== */
.order-summary-card {
	padding: 32px 28px;
	position: sticky;
	top: 100px;
	box-shadow: 0 20px 50px rgba(0, 0, 0, 0.5);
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

.summary-title i {
	color: var(--accent-gold);
}

.summary-row {
	display: flex;
	justify-content: space-between;
	align-items: center;
	margin-bottom: 16px;
	font-size: 0.95rem;
	color: var(--text-secondary);
}

.summary-row.total-row {
	margin-top: 24px;
	padding-top: 20px;
	border-top: 1px dashed var(--border-glass-bright);
	font-size: 1.25rem;
	font-weight: 800;
	color: var(--text-primary);
}

.grand-total-amount {
	color: var(--accent-gold);
	font-size: 1.5rem;
}

.btn-checkout {
	width: 100%;
	padding: 18px;
	margin-top: 28px;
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

.btn-checkout:hover {
	transform: translateY(-3px) scale(1.02);
	box-shadow: 0 18px 45px rgba(226, 177, 85, 0.4);
}

.promo-badge {
	margin-top: 20px;
	background: rgba(36, 150, 63, 0.12);
	border: 1px solid rgba(36, 150, 63, 0.3);
	color: #3CD070;
	padding: 12px;
	border-radius: 16px;
	font-size: 0.85rem;
	display: flex;
	align-items: center;
	gap: 10px;
	justify-content: center;
	font-weight: 600;
}

/* ==========================================================================
   6. EMPTY CART STATE (FIXED DISPLAY)
   ========================================================================== */
.empty-cart-view {
	text-align: center;
	padding: 80px 20px;
	max-width: 500px;
	margin: 0 auto;
	animation: fadeInRow 0.5s ease forwards;
}

.empty-icon-circle {
	width: 120px;
	height: 120px;
	border-radius: 50%;
	background: rgba(255, 255, 255, 0.03);
	border: 1px solid var(--border-glass-bright);
	display: flex;
	align-items: center;
	justify-content: center;
	margin: 0 auto 28px;
	font-size: 3rem;
	color: var(--text-muted);
	box-shadow: 0 20px 40px rgba(0, 0, 0, 0.4);
}

.empty-cart-view h2 {
	font-family: var(--font-serif);
	font-size: 2rem;
	margin-bottom: 12px;
}

.empty-cart-view p {
	color: var(--text-secondary);
	margin-bottom: 32px;
	line-height: 1.6;
}

/* Responsive Rules */
@media ( max-width : 992px) {
	.cart-layout {
		grid-template-columns: 1fr;
	}
	.order-summary-card {
		position: static;
	}
}

@media ( max-width : 640px) {
	.cart-card {
		grid-template-columns: 80px 1fr;
		gap: 16px;
	}
	.item-img-wrapper {
		width: 80px;
		height: 80px;
	}
	.item-actions-subtotal {
		grid-column: span 2;
		justify-content: space-between;
		margin-top: 10px;
		padding-top: 10px;
		border-top: 1px solid var(--border-glass);
	}
}
</style>
</head>
<body id="top">

	<!-- Ambient Background Glows -->
	<div class="ambient-glow glow-1"></div>
	<div class="ambient-glow glow-2"></div>

	<!-- Header Nav -->
	<header id="header">
		<div class="container nav-container">
			<a href="callRestaurantServlet#top" class="logo">AURA<span></span></a>
			<a href="callRestaurantServlet#menu" class="back-link"> <i
				class="fa-solid fa-arrow-left"></i> Back to Kitchens
			</a>
		</div>
	</header>

	<main>
		<div class="container">

			<%
			Cart cart = (Cart) session.getAttribute("cart");
			Integer restaurantId = (Integer) session.getAttribute("restaurantId");

			if (cart != null && !cart.getItems().isEmpty()) {

				double subtotal = 0;
				int totalItemsCount = 0;

				for (CartItem item : cart.getItems().values()) {
					subtotal += item.getTotalPrice();
					totalItemsCount += item.getQuantity();
				}

				double deliveryFee = 25;
				double tax = 27.92;
				double grandTotal = subtotal + deliveryFee + tax;
			%>

			<!-- Active Cart Layout -->
			<div id="activeCartSection">

				<!-- Page Title Header (Only shown when items exist) -->
				<div class="page-title-section">
					<div class="title-group">
						<div class="title-icon">
							<i class="fa-solid fa-bag-shopping"></i>
						</div>
						<div>
							<h1>Your Order Cart</h1>
							<p style="color: var(--text-secondary); font-size: 0.9rem;">Review
								signature selections before checkout</p>
						</div>
					</div>
					<span class="cart-item-count-badge"><%=totalItemsCount%>
						Items</span>
				</div>

				<!-- Main Cart Grid -->
				<div class="cart-layout">

					<!-- Left Side -->
					<div class="cart-items-container" id="cartList">

						<%
						for (CartItem item : cart.getItems().values()) {
						%>

						<!-- Item Card -->
						<div class="glass-panel cart-card">

							<div class="item-img-wrapper">
								<img src="<%=item.getImage()%>" alt="<%=item.getName()%>">
							</div>

							<div class="item-info">
								<h3 class="item-title"><%=item.getName()%></h3>
								<span class="item-unit-price">₹<%=item.getPrice()%></span>
							</div>

							<div class="item-actions-subtotal">

								<div class="qty-control">

									<form action="CartServlet" method="POST"
										style="display: inline;">
										<input type="hidden" name="menuId"
											value="<%=item.getMenuId()%>"> <input type="hidden"
											name="restaurantId" value="<%=item.getRestaurantId()%>">
										<%
										if (item.getQuantity() - 1 <= 0) {
										%>
										<input type="hidden" name="action" value="delete">
										<%
										} else {
										%>
										<input type="hidden" name="action" value="update"> <input
											type="hidden" name="quantity"
											value="<%=item.getQuantity() - 1%>">
										<%
										}
										%>

										<button type="submit" class="qty-btn btn-minus">
											<i class="fa-solid fa-minus"></i>
										</button>
									</form>

									<span class="qty-val"><%=item.getQuantity()%></span>

									<form action="CartServlet" method="POST"
										style="display: inline;">
										<input type="hidden" name="menuId"
											value="<%=item.getMenuId()%>"> <input type="hidden"
											name="restaurantId" value="<%=item.getRestaurantId()%>">
										<input type="hidden" name="action" value="update"> <input
											type="hidden" name="quantity"
											value="<%=item.getQuantity() + 1%>">
										<button type="submit" class="qty-btn btn-plus">
											<i class="fa-solid fa-plus"></i>
										</button>
									</form>

								</div>

								<div class="item-subtotal">
									₹<%=item.getTotalPrice()%>
								</div>

								<form action="CartServlet" method="POST"
									style="display: inline;">
									<input type="hidden" name="menuId"
										value="<%=item.getMenuId()%>"> <input type="hidden"
										name="restaurantId" value="<%=item.getRestaurantId()%>">
									<input type="hidden" name="action" value="delete">

									<button type="submit" class="btn-remove" title="Remove Dish">
										<i class="fa-regular fa-trash-can"></i>
									</button>
								</form>

							</div>

						</div>

						<%
						}
						%>

						<!-- Bottom Action Bar -->
						<div class="cart-bottom-bar">
							<a href="MenuServlet?restaurantId=<%= restaurantId %>" class="btn-continue"> <i
								class="fa-solid fa-plus"></i> Add More Items
							</a>
						</div>

					</div>

					<!-- Right Side -->
					<div class="glass-panel order-summary-card">

						<h2 class="summary-title">
							<i class="fa-solid fa-receipt"></i> Order Summary
						</h2>

						<div class="summary-row">
							<span>Items Subtotal</span> <span>₹<%=subtotal%></span>
						</div>

						<div class="summary-row">
							<span>Climate Delivery Vault Fee</span> <span>₹<%=deliveryFee%></span>
						</div>

						<div class="summary-row">
							<span>Taxes & Service Charge</span> <span>₹<%=tax%></span>
						</div>

						<div class="summary-row total-row">
							<span>Grand Total</span> <span class="grand-total-amount">₹<%=grandTotal%></span>
						</div>
						
						<button class="btn-checkout" onclick="handleCheckout()">
							<span>Proceed to Checkout</span> <i
								class="fa-solid fa-arrow-right"></i>
						</button>

						<div class="promo-badge">
							<i class="fa-solid fa-shield-halved"></i> <span>Temperature
								Controlled Delivery Guaranteed</span>
						</div>

					</div>

				</div>

			</div>

			<%
			} else {
			%>

			<!-- Empty Cart View (Displayed when Cart is empty) -->
			<div class="empty-cart-view">

				<div class="empty-icon-circle">
					<i class="fa-solid fa-utensils"></i>
				</div>

				<h2>Your Cart is Empty</h2>

				<p>Looks like you haven't added any dishes to your cart yet.
					Explore our partner restaurants to begin.</p>

				<a href="callRestaurantServlet#menu" class="btn-continue"
					style="background: var(--accent-gradient); color: #000; font-weight: 700; border: none; padding: 16px 36px;">
					Explore Partner Kitchens </a>

			</div>

			<%
			}
			%>

		</div>
	</main>

	<!-- Lenis Smooth Scroll Script -->
	<script src="https://unpkg.com/lenis@1.1.18/dist/lenis.min.js"></script>

	<script>
		// Initialize Lenis Smooth Scroll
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

		// Sticky Header
		const header = document.getElementById("header");

		lenis.on("scroll", ({ scroll }) => {
			if (scroll > 30) {
				header.classList.add("scrolled");
			} else {
				header.classList.remove("scrolled");
			}
		});

		// Handles login check before navigating to checkout
		function handleCheckout() {
		    // Read session status directly from JSP expression
		    const isLoggedIn = <%= session.getAttribute("userId") != null %>;

		    if (isLoggedIn) {
		        // User is logged in -> Go straight to Checkout page
		        window.location.href = "Checkout.jsp";
		    } else {
		        // User is guest -> Send to login page with return target
		        window.location.href = "login.jsp?redirect=cart";
		    }
		}
	</script>
</body>
</html>