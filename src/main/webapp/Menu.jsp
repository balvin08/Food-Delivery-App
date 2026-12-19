<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="java.util.List, com.food.Model.Menu, com.food.Model.Restaurant"%>



<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>AURA | Menu & Signature Dishes</title>

<!-- Fonts -->
<link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link
	href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;600;700;800&family=Playfair+Display:ital,wght@0,600;0,800;1,400&display=swap"
	rel="stylesheet">

<!-- FontAwesome Icons -->
<link rel="stylesheet"
	href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">

<!-- Lenis Smooth Scroll CSS -->
<link rel="stylesheet"
	href="https://unpkg.com/lenis@1.1.18/dist/lenis.css">

<style>
/* ==========================================================================
   1. CSS VARIABLES & SYSTEM DESIGN (Matching Restaurant Page)
   ========================================================================== */
:root {
	--bg-main: #050508;
	--bg-card: rgba(255, 255, 255, 0.03);
	--bg-card-hover: rgba(255, 255, 255, 0.07);
	--border-glass: rgba(255, 255, 255, 0.08);
	--border-glass-bright: rgba(255, 255, 255, 0.2);
	--accent-gold: #E2B155;
	--accent-gold-glow: rgba(226, 177, 85, 0.3);
	--accent-gradient: linear-gradient(135deg, #FF6B35 0%, #E2B155 50%, #9B51E0 100%);
	--accent-orange: #FF6B35;
	--text-primary: #FFFFFF;
	--text-secondary: rgba(255, 255, 255, 0.65);
	--text-muted: rgba(255, 255, 255, 0.4);
	--font-sans: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont,
		sans-serif;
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

/* Lenis Scroll Setup */
html.lenis, html.lenis body {
	height: auto;
}

.lenis.lenis-smooth {
	scroll-behavior: auto !important;
}

body {
	position: relative;
	min-height: 100vh;
}

/* Custom Smooth Scrollbar */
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

/* Ambient Lighting */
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
	top: 40%;
	right: -15%;
	width: 55vw;
	height: 55vw;
	background: radial-gradient(circle, rgba(155, 81, 224, 0.2) 0%,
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

/* Utility UI */
.container {
	max-width: 1280px;
	margin: 0 auto;
	padding: 0 24px;
}

.glass-panel {
	background: var(--bg-card);
	backdrop-filter: var(--blur-glass);
	-webkit-backdrop-filter: var(--blur-glass);
	border: 1px solid var(--border-glass);
	border-radius: 24px;
}

.gradient-text {
	background: var(--accent-gradient);
	-webkit-background-clip: text;
	-webkit-text-fill-color: transparent;
}

.badge {
	display: inline-flex;
	align-items: center;
	gap: 8px;
	padding: 6px 16px;
	border-radius: 100px;
	background: rgba(255, 255, 255, 0.05);
	border: 1px solid var(--border-glass-bright);
	font-size: 0.85rem;
	font-weight: 600;
	letter-spacing: 0.5px;
	text-transform: uppercase;
}

.badge i {
	color: var(--accent-gold);
}

.btn {
	display: inline-flex;
	align-items: center;
	justify-content: center;
	gap: 10px;
	padding: 12px 28px;
	border-radius: 100px;
	font-size: 0.95rem;
	font-weight: 600;
	cursor: pointer;
	transition: var(--transition-smooth);
	text-decoration: none;
	border: none;
	outline: none;
}

.btn-primary {
	background: var(--accent-gradient);
	color: #000;
	font-weight: 700;
	box-shadow: 0 10px 30px rgba(255, 107, 53, 0.25);
}

.btn-primary:hover {
	transform: translateY(-2px);
	box-shadow: 0 15px 40px rgba(226, 177, 85, 0.4);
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
}

.logo span {
	width: 8px;
	height: 8px;
	background: var(--accent-orange);
	border-radius: 50%;
	display: inline-block;
	box-shadow: 0 0 10px var(--accent-orange);
}

.back-btn {
	color: var(--text-secondary);
	text-decoration: none;
	display: flex;
	align-items: center;
	gap: 8px;
	font-weight: 600;
	font-size: 0.95rem;
	transition: var(--transition-smooth);
}

.back-btn:hover {
	color: var(--text-primary);
	transform: translateX(-4px);
}

/* ==========================================================================
   3. RESTAURANT HERO BANNER
   ========================================================================== */
.restaurant-hero {
	padding-top: 140px;
	padding-bottom: 40px;
}

.hero-card {
	position: relative;
	overflow: hidden;
	padding: 40px;
	display: flex;
	align-items: center;
	gap: 36px;
}

.res-banner-img {
	width: 220px;
	height: 220px;
	border-radius: 20px;
	object-fit: cover;
	box-shadow: 0 20px 40px rgba(0, 0, 0, 0.6);
}

.res-info h1 {
	font-family: var(--font-serif);
	font-size: 2.8rem;
	font-weight: 800;
	margin-bottom: 8px;
}

.res-meta {
	display: flex;
	align-items: center;
	gap: 20px;
	margin: 16px 0;
	font-size: 0.95rem;
	color: var(--text-secondary);
}

.res-rating {
	background-color: #24963f;
	color: #ffffff;
	padding: 4px 10px;
	border-radius: 8px;
	font-weight: 700;
	display: inline-flex;
	align-items: center;
	gap: 6px;
}

/* ==========================================================================
   4. MENU GRID SECTION
   ========================================================================== */
.menu-section {
	padding: 40px 0 100px;
}

.menu-grid {
	display: grid;
	grid-template-columns: repeat(auto-fill, minmax(360px, 1fr));
	gap: 32px;
	margin-top: 32px;
}

.menu-card {
	padding: 20px;
	transition: var(--transition-bounce);
	display: flex;
	flex-direction: column;
	justify-content: space-between;
}

.menu-card:hover {
	transform: translateY(-8px);
	background: var(--bg-card-hover);
	border-color: var(--border-glass-bright);
	box-shadow: 0 30px 60px rgba(0, 0, 0, 0.4);
}

.card-img-container {
	position: relative;
	width: 100%;
	height: 220px;
	border-radius: 18px;
	overflow: hidden;
	margin-bottom: 20px;
}

.card-img-container img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	transition: var(--transition-smooth);
}

.menu-card:hover .card-img-container img {
	transform: scale(1.08);
}

.card-rating {
	position: absolute;
	top: 12px;
	right: 12px;
	background: rgba(5, 5, 8, 0.75);
	backdrop-filter: blur(10px);
	padding: 6px 12px;
	border-radius: 100px;
	font-size: 0.85rem;
	font-weight: 700;
	color: var(--accent-gold);
	display: flex;
	align-items: center;
	gap: 4px;
	border: 1px solid var(--border-glass);
}

.card-content h3 {
	font-size: 1.3rem;
	font-weight: 700;
	margin-bottom: 8px;
}

.card-content p {
	color: var(--text-muted);
	font-size: 0.9rem;
	line-height: 1.5;
	margin-bottom: 20px;
	display: -webkit-box;
	-webkit-line-clamp: 2;
	-webkit-box-orient: vertical;
	overflow: hidden;
}

.card-footer {
	display: flex;
	align-items: center;
	justify-content: space-between;
	padding-top: 16px;
	border-top: 1px solid var(--border-glass);
}

.card-price {
	font-size: 1.35rem;
	font-weight: 800;
	color: var(--text-primary);
}

.add-cart-btn {
	padding: 10px 20px;
	border-radius: 100px;
	background: rgba(255, 255, 255, 0.08);
	border: 1px solid var(--border-glass-bright);
	color: var(--text-primary);
	font-weight: 600;
	cursor: pointer;
	transition: var(--transition-smooth);
	display: flex;
	align-items: center;
	gap: 8px;
}

.add-cart-btn:hover {
	background: var(--accent-gold);
	color: #000;
}

/* Responsive */
@media ( max-width : 768px) {
	.hero-card {
		flex-direction: column;
		text-align: center;
	}
	.res-banner-img {
		width: 100%;
		height: 200px;
	}
	.res-meta {
		justify-content: center;
	}
	.menu-grid {
		grid-template-columns: 1fr;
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
			<a href="callRestaurantServlet" class="back-btn"> <i
				class="fa-solid fa-arrow-left"></i> Back to Establishments
			</a> <a href="index.jsp" class="logo">AURA<span></span></a>
		</div>
	</header>

	<!-- Main Container -->
	<main>
		<!-- Restaurant Header / Banner Section -->
		<section class="restaurant-hero">
			<div class="container">
				<%
				Restaurant restaurant = (Restaurant) request.getAttribute("restaurant");
				%>
				<div class="glass-panel hero-card">
					<img src="<%=restaurant.getImage()%>" alt="Restaurant Header"
						class="res-banner-img">
					<div class="res-info">
						<div class="badge">
							<i class="fa-solid fa-award"></i> Verified Culinary Partner
						</div>



						<h1><%=restaurant.getResName()%></h1>
						<div class="res-meta">
							<span class="res-rating"><i class="fa-solid fa-star"></i>
								<%=restaurant.getRating()%></span> <span><i
								class="fa-solid fa-clock"></i> <%=restaurant.getDeliveryTime()%>
								mins</span> <span><i class="fa-solid fa-utensils"></i> <%=restaurant.getCuisineType()%></span>
						</div>
						<p
							style="color: var(--text-secondary); max-width: 600px; line-height: 1.6;">
							Crafting memorable fine dining experiences with locally sourced
							seasonal ingredients and visionary modern techniques.</p>
					</div>
				</div>
			</div>
		</section>

		<!-- Menu List Section -->
		<section class="menu-section">
			<div class="container">
				<div class="section-title">
					<h2 style="font-family: var(--font-serif); font-size: 2.2rem;">Signature
						Dishes</h2>
					<p style="color: var(--text-muted); margin-top: 4px;">Exquisite
						selections prepared fresh upon your order.</p>
				</div>

				<div class="menu-grid">

					<%
					List<Menu> allMenuByRestaurant = (List<Menu>) request.getAttribute("allMenuByRestaurant");

					for (Menu menu : allMenuByRestaurant) {
					%>

					<div class="glass-panel menu-card"
						data-category="<%=menu.getCategory()%>">

						<div class="card-img-container">
							<img src="<%=menu.getImage()%>"> <span class="card-rating">
								<i class="fa-solid fa-star"></i> <%=menu.getRating()%>
							</span>
						</div>

						<div class="card-content">

							<h3><%=menu.getItemName()%></h3>

							<p><%=menu.getDescription()%></p>

						</div>

						<div class="card-footer">

							<span class="card-price"> ₹<%=menu.getPrice()%>
							</span>

							<form action="CartServlet"  method="POST">

								<!-- when user press add along with it it passes menuId restuarntId quantity and action  -->
								<input type="hidden" name="menuId" value="<%=menu.getMenuId()%>">
								<input type="hidden" name="restaurantId" value="<%=menu.getRestaurantId()%>"> 
								<input type="hidden" name="image" value="<%=menu.getImage()%>"> 
									<input type="hidden" name="quantity" value="1"> 
									<input type="hidden" name="action" value="add">

								<button class="add-cart-btn">

									<i class="fa-solid fa-plus"></i> Add

								</button>

							</form>

						</div>

					</div>

					<%
					}
					%>

				</div>







			</div>
				</div>
		</section>
	</main>

	<!-- Lenis Smooth Scroll Script -->
	<script src="https://unpkg.com/lenis@1.1.18/dist/lenis.min.js"></script>
	<script>
		// Initialize Smooth Scroll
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

		// Sticky header scroll behavior
		const header = document.getElementById('header');
		lenis.on('scroll', ({ scroll }) => {
			if (scroll > 40) {
				header.classList.add('scrolled');
			} else {
				header.classList.remove('scrolled');
			}
		});

		// Simple Add-to-cart alert
		function addToCart(itemName, itemPrice) {
			alert(`Added "${itemName}" ($${itemPrice.toFixed(2)}) to your order!`);
		}
	</script>
</body>
</html>