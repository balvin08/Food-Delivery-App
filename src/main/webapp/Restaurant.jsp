<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<%@ page
	import="java.util.List, com.food.Model.Restaurant, com.food.Model.Menu"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>AURA | Culinary Mastery Delivered</title>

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
   1. CSS VARIABLES & SYSTEM DESIGN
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
	--font-sans: 'Plus Jakarta Sans', -apple-system, BlinkMacSystemFont, sans-serif;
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

/* Ambient Background Lighting */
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
	left: -10%;
	width: 50vw;
	height: 50vw;
	background: radial-gradient(circle, rgba(255, 107, 53, 0.25) 0%, rgba(0, 0, 0, 0) 70%);
}

.glow-2 {
	top: 40%;
	right: -15%;
	width: 55vw;
	height: 55vw;
	background: radial-gradient(circle, rgba(155, 81, 224, 0.2) 0%, rgba(0, 0, 0, 0) 70%);
	animation-delay: -5s;
}

.glow-3 {
	bottom: -10%;
	left: 20%;
	width: 45vw;
	height: 45vw;
	background: radial-gradient(circle, rgba(226, 177, 85, 0.2) 0%, rgba(0, 0, 0, 0) 70%);
}

@keyframes pulseGlow { 
	0% { transform: scale(1) translate(0, 0); opacity: 0.4; }
	100% { transform: scale(1.15) translate(3%, 3%); opacity: 0.6; }
}

/* Utility Components */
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
	padding: 16px 32px;
	border-radius: 100px;
	font-size: 1rem;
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
	transform: translateY(-3px) scale(1.02);
	box-shadow: 0 15px 40px rgba(226, 177, 85, 0.4);
}

.btn-secondary {
	background: rgba(255, 255, 255, 0.05);
	color: var(--text-primary);
	border: 1px solid var(--border-glass);
	backdrop-filter: blur(10px);
}

.btn-secondary:hover {
	background: rgba(255, 255, 255, 0.12);
	border-color: var(--border-glass-bright);
	transform: translateY(-3px);
}

.container {
	max-width: 1280px;
	margin: 0 auto;
	padding: 0 24px;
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

.nav-links {
	display: flex;
	align-items: center;
	gap: 32px;
	list-style: none;
}

.nav-links a {
	color: var(--text-secondary);
	text-decoration: none;
	font-size: 0.95rem;
	font-weight: 500;
	transition: var(--transition-smooth);
	display: flex;
	align-items: center;
	gap: 6px;
}

.nav-links a:hover, .nav-links a.active {
	color: var(--text-primary);
}

.nav-actions {
	display: flex;
	align-items: center;
	gap: 16px;
}

.cart-trigger {
	position: relative;
	background: rgba(255, 255, 255, 0.05);
	border: 1px solid var(--border-glass);
	width: 48px;
	height: 48px;
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
	color: var(--text-primary);
	cursor: pointer;
	transition: var(--transition-smooth);
}

.cart-trigger:hover {
	background: rgba(255, 255, 255, 0.1);
	transform: scale(1.05);
}

.cart-badge {
	position: absolute;
	top: -2px;
	right: -2px;
	background: var(--accent-orange);
	color: #fff;
	font-size: 0.75rem;
	font-weight: 700;
	width: 20px;
	height: 20px;
	border-radius: 50%;
	display: flex;
	align-items: center;
	justify-content: center;
}

/* User Profile Chip */
.user-profile-chip {
	display: flex;
	align-items: center;
	gap: 12px;
	padding: 8px 18px 8px 8px;
	border-radius: 100px;
	cursor: pointer;
	background: rgba(255, 255, 255, .05);
	border: 1px solid rgba(255, 255, 255, .12);
	backdrop-filter: blur(18px);
	transition: .35s;
	user-select: none;
}

.user-profile-chip:hover {
	transform: translateY(-2px);
	background: rgba(255, 255, 255, .1);
	border-color: #ffb84d;
	box-shadow: 0 10px 25px rgba(255, 184, 77, .25);
}

.user-avatar {
	width: 40px;
	height: 40px;
	border-radius: 50%;
	background: linear-gradient(135deg, #ffb84d, #ff6b35);
	display: flex;
	justify-content: center;
	align-items: center;
	color: white;
	font-size: 18px;
	font-weight: bold;
	box-shadow: 0 5px 15px rgba(255, 107, 53, .35);
}

.user-details {
	display: flex;
	flex-direction: column;
	line-height: 1.1;
}

.user-details small {
	font-size: 11px;
	color: #cfcfcf;
}

.user-name {
	font-size: 15px;
	font-weight: 600;
	color: white;
	max-width: 130px;
	white-space: nowrap;
	overflow: hidden;
	text-overflow: ellipsis;
}
/* ==========================================================================
   USER PROFILE HOVER DROPDOWN
   ========================================================================== */
.user-profile-wrapper {
	position: relative;
	display: inline-block;
}

.user-profile-chip {
	display: flex;
	align-items: center;
	gap: 10px;
	padding: 8px 16px;
	background: var(--bg-card);
	border: 1px solid var(--border-glass);
	border-radius: 100px;
	cursor: pointer;
	transition: var(--transition-smooth);
}

.user-profile-chip:hover,
.user-profile-wrapper:hover .user-profile-chip {
	background: var(--bg-card-hover);
	border-color: var(--accent-gold);
	box-shadow: 0 0 15px rgba(226, 177, 85, 0.2);
}

.user-avatar {
	width: 32px;
	height: 32px;
	border-radius: 50%;
	background: var(--accent-gradient);
	color: #000;
	font-weight: 700;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 0.85rem;
}

.user-details {
	display: flex;
	flex-direction: column;
	text-align: left;
	line-height: 1.2;
}

.user-details small {
	font-size: 0.7rem;
	color: var(--text-muted);
}

.user-name {
	font-size: 0.85rem;
	font-weight: 600;
	color: var(--text-primary);
}

.user-dropdown-icon {
	font-size: 0.75rem;
	color: var(--text-muted);
	transition: transform 0.3s ease;
}

.user-profile-wrapper:hover .user-dropdown-icon {
	transform: rotate(180deg);
	color: var(--accent-gold);
}

/* Dropdown Menu Container */
.profile-dropdown-menu {
	position: absolute;
	top: 100%;
	right: 0;
	margin-top: 10px;
	width: 220px;
	background: rgba(10, 10, 16, 0.95);
	backdrop-filter: blur(24px);
	-webkit-backdrop-filter: blur(24px);
	border: 1px solid var(--border-glass-bright);
	border-radius: 20px;
	padding: 12px;
	box-shadow: 0 20px 40px rgba(0, 0, 0, 0.6);
	opacity: 0;
	visibility: hidden;
	transform: translateY(10px);
	transition: all 0.3s cubic-bezier(0.16, 1, 0.3, 1);
	z-index: 2000;
}

/* Invisible bridge preventing hover loss */
.profile-dropdown-menu::before {
	content: '';
	position: absolute;
	top: -15px;
	left: 0;
	width: 100%;
	height: 15px;
}

/* Hover Trigger */
.user-profile-wrapper:hover .profile-dropdown-menu {
	opacity: 1;
	visibility: visible;
	transform: translateY(0);
}

.dropdown-header {
	display: flex;
	align-items: center;
	gap: 12px;
	padding: 8px 12px;
}

.dropdown-header i {
	font-size: 1.5rem;
	color: var(--accent-gold);
}

.dropdown-username {
	display: block;
	font-size: 0.9rem;
	font-weight: 700;
	color: var(--text-primary);
}

.dropdown-role {
	font-size: 0.75rem;
	color: var(--text-muted);
}

.dropdown-divider {
	height: 1px;
	background: var(--border-glass);
	margin: 8px 0;
}

.dropdown-item {
	display: flex;
	align-items: center;
	gap: 12px;
	padding: 10px 14px;
	color: var(--text-secondary);
	text-decoration: none;
	font-size: 0.88rem;
	font-weight: 500;
	border-radius: 12px;
	transition: var(--transition-smooth);
}

.dropdown-item i {
	font-size: 1rem;
	color: var(--text-muted);
	transition: var(--transition-smooth);
}

.dropdown-item:hover {
	background: rgba(255, 255, 255, 0.06);
	color: var(--text-primary);
}

.dropdown-item:hover i {
	color: var(--accent-gold);
}

.dropdown-item.logout-item:hover {
	background: rgba(255, 77, 77, 0.12);
	color: #FF5555;
}

.dropdown-item.logout-item:hover i {
	color: #FF5555;
}

/* ==========================================================================
   3. HERO SECTION
   ========================================================================== */
.hero {
	padding-top: 160px;
	padding-bottom: 100px;
	min-height: 100vh;
	display: flex;
	align-items: center;
}

.hero-grid {
	display: grid;
	grid-template-columns: 1.1fr 0.9fr;
	gap: 60px;
	align-items: center;
}

.hero-title {
	font-family: var(--font-serif);
	font-size: 4.5rem;
	line-height: 1.08;
	margin: 24px 0;
	font-weight: 800;
}

.hero-subtitle {
	font-size: 1.2rem;
	color: var(--text-secondary);
	line-height: 1.6;
	margin-bottom: 40px;
	max-width: 540px;
}

.location-bar {
	display: flex;
	align-items: center;
	background: rgba(255, 255, 255, 0.03);
	border: 1px solid var(--border-glass-bright);
	padding: 8px 8px 8px 20px;
	border-radius: 100px;
	backdrop-filter: blur(20px);
	max-width: 480px;
}

.location-bar i {
	color: var(--accent-gold);
	font-size: 1.2rem;
	margin-right: 12px;
}

.location-bar input {
	background: transparent;
	border: none;
	outline: none;
	color: var(--text-primary);
	font-family: var(--font-sans);
	font-size: 0.95rem;
	width: 100%;
}

.hero-stats {
	display: flex;
	align-items: center;
	gap: 32px;
	padding-top: 24px;
	border-top: 1px solid var(--border-glass);
}

.stat-item h4 {
	font-size: 1.8rem;
	font-weight: 800;
}

.stat-item p {
	font-size: 0.85rem;
	color: var(--text-muted);
}

.hero-visual {
	position: relative;
	display: flex;
	justify-content: center;
	align-items: center;
}

.hero-img-wrapper {
	position: relative;
	width: 100%;
	max-width: 500px;
	aspect-ratio: 1;
	border-radius: 50%;
	padding: 20px;
	background: radial-gradient(circle, rgba(255, 255, 255, 0.05) 0%, rgba(255, 255, 255, 0) 70%);
	animation: float 6s ease-in-out infinite;
}

@keyframes float {
	0%, 100% { transform: translateY(0px); }
	50% { transform: translateY(-20px); }
}

.hero-img-wrapper img {
	width: 100%;
	height: 100%;
	object-fit: cover;
	border-radius: 50%;
}

.floating-card {
	position: absolute;
	padding: 16px 20px;
	display: flex;
	align-items: center;
	gap: 14px;
}

.card-1 { top: 10%; left: -30px; }
.card-2 { bottom: 10%; right: -20px; }

.floating-card .icon-box {
	width: 44px;
	height: 44px;
	border-radius: 12px;
	background: rgba(255, 107, 53, 0.2);
	color: var(--accent-orange);
	display: flex;
	align-items: center;
	justify-content: center;
}

/* ==========================================================================
   4. RESTAURANTS & MENU SECTION
   ========================================================================== */
.section {
	padding: 90px 0;
}

.section-header {
	text-align: center;
	max-width: 650px;
	margin: 0 auto 50px;
}

.section-title {
	font-family: var(--font-serif);
	font-size: 3rem;
	margin: 16px 0;
	font-weight: 800;
}

.section-subtitle {
	color: var(--text-secondary);
	font-size: 1.05rem;
}

/* Container & Dynamic Fade Overlay */
.expandable-container {
	position: relative;
	transition: max-height 0.5s cubic-bezier(0.16, 1, 0.3, 1);
}

.expandable-container.has-fade::after {
	content: '';
	position: absolute;
	bottom: 0;
	left: 0;
	width: 100%;
	height: 180px;
	background: linear-gradient(to bottom, rgba(5, 5, 8, 0) 0%, rgba(5, 5, 8, 0.95) 75%, rgba(5, 5, 8, 1) 100%);
	pointer-events: none;
	transition: opacity 0.4s ease;
	opacity: 1;
	z-index: 10;
}

.expandable-container.is-expanded::after,
.expandable-container.no-fade::after {
	display: none !important;
	opacity: 0 !important;
}

.restaurant-grid-container {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 28px;
}

.restaurant-grid-container a {
	text-decoration: none;
	color: inherit;
	display: block;
}

.restaurant-item, .menu-item {
	transition: opacity 0.4s ease, transform 0.4s ease;
	opacity: 1;
	transform: translateY(0);
}

/* CRITICAL FIX FOR BLANK SPACE ISSUE */
.restaurant-item.is-hidden,
.menu-item.is-hidden {
	display: none !important;
	opacity: 0;
}

.card {
	background: var(--bg-card);
	backdrop-filter: var(--blur-glass);
	-webkit-backdrop-filter: var(--blur-glass);
	border: 1px solid var(--border-glass);
	border-radius: 20px;
	overflow: hidden;
	transition: var(--transition-smooth);
	cursor: pointer;
}

.card:hover {
	transform: translateY(-6px);
	background: var(--bg-card-hover);
	border-color: var(--border-glass-bright);
}

.card img {
	width: 100%;
	height: 200px;
	object-fit: cover;
	display: block;
}

.content {
	padding: 20px;
}

.content h2 {
	font-size: 1.3rem;
	font-weight: 700;
	margin-bottom: 10px;
}

.details {
	display: flex;
	align-items: center;
	gap: 12px;
	margin-bottom: 10px;
	font-size: 0.9rem;
}

.rating {
	background-color: #24963f;
	color: #ffffff;
	padding: 4px 8px;
	border-radius: 6px;
	display: inline-flex;
	align-items: center;
	gap: 4px;
}

/* ==========================================================================
   5. DISH MENU SECTION
   ========================================================================== */
.category-filters {
	display: flex;
	justify-content: center;
	gap: 12px;
	margin-bottom: 48px;
	flex-wrap: wrap;
}

.filter-btn {
	padding: 12px 28px;
	border-radius: 100px;
	background: rgba(255, 255, 255, 0.03);
	border: 1px solid var(--border-glass);
	color: var(--text-secondary);
	font-size: 0.95rem;
	font-weight: 600;
	cursor: pointer;
	transition: var(--transition-smooth);
}

.filter-btn:hover, .filter-btn.active {
	background: var(--text-primary);
	color: var(--bg-main);
	border-color: var(--text-primary);
	box-shadow: 0 10px 20px rgba(255, 255, 255, 0.15);
}

.menu-grid {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 32px;
}

.menu-card {
	position: relative;
	border-radius: 28px;
	padding: 20px;
	display: flex;
	flex-direction: column;
	justify-content: space-between;
	transition: var(--transition-bounce);
}

.menu-card:hover {
	transform: translateY(-8px);
	background: var(--bg-card-hover);
	border-color: var(--border-glass-bright);
}

.card-img-container {
	position: relative;
	width: 100%;
	height: 240px;
	border-radius: 20px;
	overflow: hidden;
	margin-bottom: 20px;
}

.card-img-container img {
	width: 100%;
	height: 100%;
	object-fit: cover;
}

.card-tag {
	position: absolute;
	top: 12px;
	left: 12px;
	background: rgba(5, 5, 8, 0.7);
	backdrop-filter: blur(10px);
	padding: 6px 14px;
	border-radius: 100px;
	font-size: 0.8rem;
	font-weight: 600;
	border: 1px solid var(--border-glass);
}

.card-rating {
	position: absolute;
	top: 12px;
	right: 12px;
	background: rgba(5, 5, 8, 0.7);
	backdrop-filter: blur(10px);
	padding: 6px 12px;
	border-radius: 100px;
	font-size: 0.85rem;
	font-weight: 700;
	color: var(--accent-gold);
}

.card-content h3 {
	font-size: 1.35rem;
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
	font-size: 1.4rem;
	font-weight: 800;
}

.add-cart-btn {
	width: 44px;
	height: 44px;
	border-radius: 50%;
	background: rgba(255, 255, 255, 0.08);
	border: 1px solid var(--border-glass-bright);
	color: var(--text-primary);
	display: flex;
	align-items: center;
	justify-content: center;
	cursor: pointer;
	transition: var(--transition-smooth);
}

.add-cart-btn:hover {
	background: var(--accent-gold);
	color: #000;
	transform: scale(1.1);
}

/* Explore More Button */
.show-more-container {
	text-align: center;
	margin-top: 36px;
	position: relative;
	z-index: 20;
}

.explore-btn {
	background: rgba(18, 18, 24, 0.85);
	color: var(--text-primary);
	border: 1px solid rgba(226, 177, 85, 0.4);
	padding: 16px 42px;
	border-radius: 100px;
	font-size: 1rem;
	font-weight: 700;
	cursor: pointer;
	backdrop-filter: blur(20px);
	transition: var(--transition-smooth);
	display: inline-flex;
	align-items: center;
	gap: 12px;
}

.explore-btn:hover {
	background: var(--accent-gradient);
	color: #000;
	border-color: transparent;
	transform: translateY(-4px);
}

/* ==========================================================================
   6. EXPERIENCE / FEATURES & FOOTER
   ========================================================================== */
.features-grid {
	display: grid;
	grid-template-columns: repeat(3, 1fr);
	gap: 32px;
}

.feature-card {
	padding: 40px 32px;
}

.feature-icon {
	width: 64px;
	height: 64px;
	border-radius: 20px;
	background: rgba(255, 255, 255, 0.04);
	border: 1px solid var(--border-glass);
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 1.6rem;
	color: var(--accent-gold);
	margin-bottom: 28px;
}

/* ==========================================================================
   8. FOOTER STYLES (FIXED)
   ========================================================================== */
footer {
	padding: 80px 0 40px;
	border-top: 1px solid var(--border-glass);
	background: rgba(0, 0, 0, 0.6);
	position: relative;
	z-index: 10;
}

.footer-grid {
	display: grid;
	grid-template-columns: 2fr repeat(3, 1fr);
	gap: 40px;
	margin-bottom: 60px;
}

.footer-brand p {
	color: var(--text-muted);
	margin-top: 16px;
	max-width: 300px;
	font-size: 0.95rem;
	line-height: 1.6;
}

.footer-column h4 {
	font-size: 1.1rem;
	margin-bottom: 20px;
	font-weight: 700;
	color: var(--text-primary);
}

/* Remove default bullets and padding */
.footer-column ul {
	list-style: none !important;
	padding: 0 !important;
	margin: 0 !important;
}

.footer-column ul li {
	margin-bottom: 12px;
	list-style: none !important;
}

/* Override default link blue/purple colors and unvisited/visited states */
.footer-column ul li a,
.footer-column ul li a:visited,
.footer-column ul li a:link {
	color: var(--text-secondary) !important;
	text-decoration: none !important;
	font-size: 0.9rem;
	font-weight: 500;
	transition: var(--transition-smooth);
	display: inline-block;
}

.footer-column ul li a:hover {
	color: var(--accent-gold) !important;
	transform: translateX(4px);
}

.footer-bottom {
	text-align: center;
	padding-top: 32px;
	border-top: 1px solid var(--border-glass);
	color: var(--text-muted);
	font-size: 0.85rem;
}

@media (max-width: 1024px) {
	.hero-grid { grid-template-columns: 1fr; text-align: center; }
	.restaurant-grid-container, .menu-grid { grid-template-columns: repeat(2, 1fr); }
	.features-grid { grid-template-columns: 1fr; }
}

@media (max-width: 768px) {
	.restaurant-grid-container, .menu-grid { grid-template-columns: 1fr; }
	.nav-links { display: none; }
}
</style>
</head>
<body id="top">

	<!-- Ambient Lighting -->
	<div class="ambient-glow glow-1"></div>
	<div class="ambient-glow glow-2"></div>
	<div class="ambient-glow glow-3"></div>

	<!-- Navigation Bar -->
	<header id="header">
		<div class="container nav-container">
			<a href="#top" class="logo">AURA<span></span></a>
			<ul class="nav-links">
				<li><a href="#top" class="active"><i class="fa-solid fa-house"></i> Home</a></li>
				<li><a href="#restaurants"><i class="fa-solid fa-utensils"></i> Restaurants</a></li>
				<li><a href="#menu"><i class="fa-solid fa-book-open"></i> Menu</a></li>
				<li><a href="#experience"><i class="fa-solid fa-crown"></i> Experience</a></li>
			</ul>

			<div class="nav-actions">
				<!-- Cart Button -->
				<a href="CartPage.jsp#emptyCartView">
					<button class="cart-trigger" id="openCart" title="Cart">
						<i class="fa-solid fa-bag-shopping"></i>
						<span class="cart-badge" id="cartCount">0</span>
					</button>
				</a>

				<%
					String currentUser = (String) session.getAttribute("username");
					if (currentUser == null || currentUser.trim().isEmpty()) {
				%>
				<!-- Guest Buttons -->
				<a href="login.jsp" class="btn btn-secondary" style="padding: 10px 20px; font-size: 0.85rem;">Login</a>
				<a href="UserRegistration.jsp" class="btn btn-primary" style="padding: 10px 20px; font-size: 0.85rem;">Sign Up</a>
				<%
				} else {
				%>
				<!-- Logged In User Chip with Hover Dropdown -->
				<div class="user-profile-wrapper">
					<div class="user-profile-chip">
						<div class="user-avatar">
							<%=currentUser.substring(0, 1).toUpperCase()%>
						</div>
						<div class="user-details">
							<small>Welcome</small> <span class="user-name"><%=currentUser%></span>
						</div>
						<i class="fa-solid fa-chevron-down user-dropdown-icon"></i>
					</div>

					<!-- Dropdown Menu -->
					<div class="profile-dropdown-menu">
						<div class="dropdown-header">
							<i class="fa-solid fa-circle-user"></i>
							<div>
								<span class="dropdown-username"><%=currentUser%></span> <small
									class="dropdown-role">AURA Guest</small>
							</div>
						</div>
						<div class="dropdown-divider"></div>

						<a href="OrderHistoryServlet" class="dropdown-item"> <i
							class="fa-solid fa-clock-rotate-left"></i> <span>Order
								History</span>
						</a>

						<div class="dropdown-divider"></div>

						<a href="LogoutServlet" class="dropdown-item logout-item"> <i
							class="fa-solid fa-right-from-bracket"></i> <span>Logout</span>
						</a>
					</div>
				</div>
				<%
	}
%>
			</div>
		</div>
	</header>

	<!-- Hero Section -->
	<section class="hero" id="hero-section">
		<div class="container hero-grid">
			<div class="hero-content">
				<div class="badge">
					<i class="fa-solid fa-crown"></i> Michelin-Star Home Delivery
				</div>
				<h1 class="hero-title">
					Culinary Artistry <br> <span class="gradient-text">Delivered Instantly</span>
				</h1>
				<p class="hero-subtitle">Experience hyper-local delivery from world-renowned master chefs. Temperature-controlled precision meets haute cuisine.</p>

				<div class="location-bar">
					<i class="fa-solid fa-location-dot"></i> 
					<input type="text" placeholder="Enter your delivery location..." value="740 Park Avenue, New York">
					<button class="btn btn-primary">Explore</button>
				</div>

				<div class="hero-stats" style="margin-top: 32px;">
					<div class="stat-item">
						<h4>24 min</h4>
						<p>Avg. Delivery</p>
					</div>
					<div class="stat-item">
						<h4>4.98 ★</h4>
						<p>10k+ Reviews</p>
					</div>
					<div class="stat-item">
						<h4>100%</h4>
						<p>Climate Controlled</p>
					</div>
				</div>
			</div>

			<div class="hero-visual">
				<div class="hero-img-wrapper">
					<img src="https://images.unsplash.com/photo-1544025162-d76694265947?auto=format&fit=crop&w=1000&q=80" alt="Luxury Steak Dish">
				</div>

				<div class="glass-panel floating-card card-1">
					<div class="icon-box"><i class="fa-solid fa-fire"></i></div>
					<div class="info">
						<h5>Precision Thermal</h5>
						<p>Maintained at 65°C</p>
					</div>
				</div>

				<div class="glass-panel floating-card card-2">
					<div class="icon-box" style="background: rgba(226, 177, 85, 0.2); color: var(--accent-gold);">
						<i class="fa-solid fa-shield-halved"></i>
					</div>
					<div class="info">
						<h5>White-Glove Courier</h5>
						<p>Direct to your dining table</p>
					</div>
				</div>
			</div>
		</div>
	</section>

	<!-- RESTAURANTS SECTION -->
	<section class="section" id="restaurants">
		<div class="container">
			<div class="section-header">
				<div class="badge"><i class="fa-solid fa-store"></i> Elite Partners</div>
				<h2 class="section-title">Michelin Partner Kitchens</h2>
				<p class="section-subtitle">Curated award-winning establishments delivering signature menus directly to your sanctuary.</p>
			</div>

			<%
			List<Restaurant> allRestaurant = (List<Restaurant>) request.getAttribute("allRestaurant");
			boolean hasMoreRestaurants = allRestaurant != null && allRestaurant.size() > 6;
			%>

			<div class="expandable-container <%= hasMoreRestaurants ? "has-fade" : "no-fade" %>" id="restaurantWrapper">
				<div class="restaurant-grid-container" id="restaurantGrid">
					<%
					if (allRestaurant != null) {
						int resCount = 0;
						for (Restaurant restaurant : allRestaurant) {
							resCount++;
							boolean isHidden = resCount > 6;
					%>
					<a href="MenuServlet?restaurantId=<%=restaurant.getRestaurantId()%>"
					   class="restaurant-item <%= isHidden ? "is-hidden" : "" %>">
						<div class="card">
							<img src="<%=restaurant.getImage()%>" alt="<%=restaurant.getResName()%>">
							<div class="content">
								<h2><%=restaurant.getResName()%></h2>
								<div class="details">
									<span class="rating">⭐<%=restaurant.getRating()%></span>
									<span class="time"><%=restaurant.getDeliveryTime()%>mins</span>
								</div>
								<p class="food"><%=restaurant.getCuisineType()%></p>
								<p class="location">📍 <%=restaurant.getAddress()%></p>
							</div>
						</div>
					</a>
					<%
						}
					}
					%>
				</div>
			</div>

			<% if (hasMoreRestaurants) { %>
			<div class="show-more-container" id="resBtnContainer">
				<button class="explore-btn" id="btnToggleRestaurants" onclick="toggleRestaurants()">
					<span>Explore More Restaurants</span>
					<i class="fa-solid fa-chevron-down"></i>
				</button>
			</div>
			<% } %>
		</div>
	</section>

	<!-- DISH MENU SECTION -->
	<section class="section" id="menu">
		<div class="container">
			<div class="section-header">
				<div class="badge"><i class="fa-solid fa-utensils"></i> Haute Cuisine</div>
				<h2 class="section-title">Chef's Signature Selections</h2>
				<p class="section-subtitle">Every dish is crafted upon order by culinary pioneers, packaged in eco-friendly ceramic-insulated vaults.</p>
			</div>

			<!-- Category Filters -->
			<div class="category-filters">
				<button class="filter-btn active" data-filter="all">All Masterpieces</button>
				<button class="filter-btn" data-filter="Main Course">Main Course Specials</button>
				<button class="filter-btn" data-filter="Starters">Starters</button>
				<button class="filter-btn" data-filter="Desserts">Artisan Desserts</button>
				<button class="filter-btn" data-filter="Beverage">Beverages</button>
			</div>

			<%
			List<Menu> allMenu = (List<Menu>) request.getAttribute("allMenu");
			boolean hasMoreMenu = allMenu != null && allMenu.size() > 6;
			%>

			<div class="expandable-container <%= hasMoreMenu ? "has-fade" : "no-fade" %>" id="menuWrapper">
				<div class="menu-grid" id="menuGrid">
					<%
					if (allMenu != null) {
						int menuCount = 0;
						for (Menu allmenu : allMenu) {
							menuCount++;
							boolean isHidden = menuCount > 6;
					%>
					<div class="glass-panel menu-card menu-item <%=isHidden ? "is-hidden" : ""%>"
						 data-category="<%=allmenu.getCategory()%>">
						<div>
							<div class="card-img-container">
								<img src="<%=allmenu.getImage()%>" alt="<%=allmenu.getItemName()%>">
								<span class="card-tag"><%=allmenu.getItemName()%></span>
								<span class="card-rating"><i class="fa-solid fa-star"></i> <%= allmenu.getRating() %></span>
							</div>
							<div class="card-content">
								<h3><%=allmenu.getItemName()%></h3>
								<p><%=allmenu.getDescription()%></p>
							</div>
						</div>
						<div class="card-footer">
							<span class="card-price">₹<%=allmenu.getPrice()%></span>
							
							<!-- when user press add in restaurant Page  along with it it passes menuId restuarntId quantity and action  -->
							<form action="CartServlet" method="POST">
								<input type="hidden" name="menuId" value="<%= allmenu.getMenuId() %>">
								<input type="hidden" name="restaurantId" value="<%= allmenu.getRestaurantId() %>">
								<input type="hidden" name="quantity" value="1">
								<input type="hidden" name="action" value="add">
								<button type="submit" class="add-cart-btn"><i class="fa-solid fa-plus"></i></button>
							</form>
						</div>
					</div>
					<%
						}
					}
					%>
				</div>
			</div>

			<div class="show-more-container" id="menuBtnContainer" style="<%= hasMoreMenu ? "" : "display: none;" %>">
				<button class="explore-btn" id="btnToggleMenu" onclick="toggleMenu()">
					<span>Explore Full Menu</span>
					<i class="fa-solid fa-chevron-down"></i>
				</button>
			</div>
		</div>
	</section>

	<!-- Experience / Features -->
	<section class="section" id="experience">
		<div class="container">
			<div class="section-header">
				<h2 class="section-title">Redefining Fine Dining</h2>
				<p class="section-subtitle">Bridging the gap between legendary restaurant kitchens and ultimate home comfort.</p>
			</div>

			<div class="features-grid">
				<div class="glass-panel feature-card">
					<div class="feature-icon"><i class="fa-solid fa-temperature-arrow-up"></i></div>
					<h3>Smart-Vault Fleet</h3>
					<p>Custom-built delivery vehicles equipped with dual-zone active induction warming and cryogenic cooling technology.</p>
				</div>
				<div class="glass-panel feature-card">
					<div class="feature-icon"><i class="fa-solid fa-bell-concierge"></i></div>
					<h3>Private Sommelier</h3>
					<p>Pairing recommendations curated in real-time by certified master sommeliers for every single menu item.</p>
				</div>
				<div class="glass-panel feature-card">
					<div class="feature-icon"><i class="fa-solid fa-leaf"></i></div>
					<h3>Zero Carbon Packaging</h3>
					<p>Delivered in fully biodegradable, self-heating ceramic-composite containers designed for flawless presentation.</p>
				</div>
			</div>
		</div>
	</section>

	<!-- Footer -->
	<footer>
		<div class="container">
			<div class="footer-grid">
				<div class="footer-brand">
					<a href="#top" class="logo">AURA<span></span></a>
					<p>Redefining luxury culinary delivery. Bringing world-class dining straight to your residence.</p>
				</div>
				<div class="footer-column">
					<h4>Navigation</h4>
					<ul>
						<li><a href="#top">Home</a></li>
						<li><a href="#restaurants">Restaurants</a></li>
						<li><a href="#menu">Menu</a></li>
						<li><a href="#experience">Experience</a></li>
					</ul>
				</div>
				<div class="footer-column">
					<h4>Legal</h4>
					<ul>
						<li><a href="#">Privacy Policy</a></li>
						<li><a href="#">Terms of Service</a></li>
					</ul>
				</div>
				<div class="footer-column">
					<h4>Social</h4>
					<ul>
						<li><a href="#">Instagram</a></li>
						<li><a href="#">Twitter</a></li>
					</ul>
				</div>
			</div>
			<div class="footer-bottom">
				<p>&copy; 2026 AURA Inc. All rights reserved.</p>
			</div>
		</div>
	</footer>

	<!-- Lenis Smooth Scroll -->
	<script src="https://unpkg.com/lenis@1.1.18/dist/lenis.min.js"></script>

	<script>
	// 1. Lenis Smooth Scroll Setup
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

	// Smooth Scroll for Navigation Links (Home, Restaurants, Menu, Experience)
	document.querySelectorAll('.nav-links a[href^="#"]').forEach(anchor => {
		anchor.addEventListener('click', function (e) {
			e.preventDefault(); // Stop default instant jump
			
			const targetId = this.getAttribute('href');
			const targetElement = document.querySelector(targetId);

			if (targetElement) {
				// Smoothly scroll to element using Lenis API
				lenis.scrollTo(targetElement, {
					offset: -80, // Offset for fixed header height
					duration: 1.2
				});

				// Update Active State
				document.querySelectorAll('.nav-links a').forEach(link => link.classList.remove('active'));
				this.classList.add('active');
			}
		});
	});

		// 2. Category Filter Logic
		const filterBtns = document.querySelectorAll('.filter-btn');
		const menuCards = document.querySelectorAll('.menu-item');
		const menuWrapper = document.getElementById('menuWrapper');
		const menuBtnContainer = document.getElementById('menuBtnContainer');

		filterBtns.forEach(btn => {
			btn.addEventListener('click', () => {
				filterBtns.forEach(b => b.classList.remove('active'));
				btn.classList.add('active');

				const selectedFilter = btn.getAttribute('data-filter').toLowerCase().trim();
				let visibleCount = 0;

				menuCards.forEach(card => {
					const category = (card.getAttribute('data-category') || '').toLowerCase().trim();

					if (selectedFilter === 'all' || category.includes(selectedFilter)) {
						visibleCount++;
						if (visibleCount <= 6) {
							card.classList.remove('is-hidden');
						} else {
							card.classList.add('is-hidden');
						}
					} else {
						card.classList.add('is-hidden');
					}
				});

				// Fix blank space issue when filtered cards <= 6
				if (visibleCount <= 6) {
					menuWrapper.classList.remove('has-fade');
					menuWrapper.classList.add('no-fade');
					if (menuBtnContainer) menuBtnContainer.style.display = 'none';
				} else {
					menuWrapper.classList.add('has-fade');
					menuWrapper.classList.remove('no-fade');
					if (menuBtnContainer) menuBtnContainer.style.display = 'block';
				}

				// Recalculate smooth scroll layout bounds
				lenis.resize();
			});
		});

		// 3. Expand/Collapse Menu Logic
		function toggleMenu() {
			const activeFilterBtn = document.querySelector('.filter-btn.active');
			const selectedFilter = activeFilterBtn ? activeFilterBtn.getAttribute('data-filter').toLowerCase().trim() : 'all';
			const btn = document.getElementById('btnToggleMenu');
			const btnText = btn.querySelector('span');

			let isExpanded = btn.classList.contains('is-active');

			let count = 0;
			menuCards.forEach(card => {
				const category = (card.getAttribute('data-category') || '').toLowerCase().trim();
				if (selectedFilter === 'all' || category.includes(selectedFilter)) {
					count++;
					if (count > 6) {
						if (isExpanded) {
							card.classList.add('is-hidden');
						} else {
							card.classList.remove('is-hidden');
						}
					}
				}
			});

			if (isExpanded) {
				menuWrapper.classList.add('has-fade');
				btn.classList.remove('is-active');
				btnText.innerText = 'Explore Full Menu';
			} else {
				menuWrapper.classList.remove('has-fade');
				btn.classList.add('is-active');
				btnText.innerText = 'Show Less Dishes';
			}

			lenis.resize();
		}

		// 4. Toggle Restaurants
		function toggleRestaurants() {
			const hiddenItems = document.querySelectorAll('.restaurant-item');
			const wrapper = document.getElementById('restaurantWrapper');
			const btn = document.getElementById('btnToggleRestaurants');
			const btnText = btn.querySelector('span');

			let isExpanded = btn.classList.contains('is-active');

			hiddenItems.forEach((item, index) => {
				if (index >= 6) {
					if (isExpanded) {
						item.classList.add('is-hidden');
					} else {
						item.classList.remove('is-hidden');
					}
				}
			});

			if (isExpanded) {
				wrapper.classList.add('has-fade');
				btn.classList.remove('is-active');
				btnText.innerText = 'Explore More Restaurants';
			} else {
				wrapper.classList.remove('has-fade');
				btn.classList.add('is-active');
				btnText.innerText = 'Show Less Restaurants';
			}

			lenis.resize();
		}
	</script>
</body>
</html>