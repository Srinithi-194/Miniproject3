<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<div class="navbar">
    <div class="brand">Quiz Portal</div>
    <div class="burger" id="burger">&#9776;</div>
    <ul class="nav-links" id="nav-links">
        <li><a href="<%= request.getContextPath() %>/User/UserDashboard.jsp">Dashboard</a></li>
        <li><a href="<%= request.getContextPath() %>/User/Leaderboard.jsp">Leaderboard</a></li>
        <li><a href="<%= request.getContextPath() %>/User/User.jsp">Logout</a></li>
    </ul>
</div>

<style>
body {
    font-family: Arial, sans-serif;
    margin: 0;
    background: linear-gradient(135deg, #FFB3BA, #BAE1FF); /* Full page gradient */
}

/* Navbar */
.navbar {
    display: flex;
    justify-content: space-between;
    align-items: center;
    background: linear-gradient(135deg, #FFB3BA, #BAE1FF); /* Gradient for navbar */
    color: #333;
    padding: 0.5rem 1rem;
    backdrop-filter: blur(6px);
    border-bottom: 2px solid #FFC3A0; /* Gradient border */
    position: sticky;
    top: 0;
    z-index: 100;
}

.navbar .brand {
    font-size: 1.5rem;
    font-weight: bold;
}

.nav-links {
    list-style: none;
    display: flex;
    margin: 0;
    padding: 0;
}

.nav-links li {
    margin-left: 1rem;
}

.nav-links li a {
    color: #333;
    text-decoration: none;
    font-weight: bold;
}

.burger {
    display: none;
    font-size: 1.5rem;
    cursor: pointer;
}

/* Table styling */
table {
    width: 90%;
    max-width: 750px;
    margin: 2rem auto;
    border-collapse: collapse;
    background-color: white;
    border-radius: 12px;
    overflow: hidden;
    border: 2px solid #FFC3A0; /* Table border */
    box-shadow: 0 6px 20px rgba(0,0,0,0.12);
}

table th, table td {
    padding: 14px 18px;
    text-align: left;
    font-size: 15px;
    color: #333;
}

table th {
    background-color: #FFB3BA; /* Header */
    font-weight: 700;
}

table tr:nth-child(even) {
    background-color: #FFDFBA; /* Even row */
}

table tr:nth-child(odd) {
    background-color: #FFC3A0; /* Odd row */
}

table tr:hover {
    background-color: #BAFFC9; /* Hover */
    transition: 0.25s ease-in-out;
}

/* Buttons inside table */
.action-btn {
    background-color: #FFDFBA;
    color: #333;
    padding: 8px 16px;
    border-radius: 6px;
    text-decoration: none;
    font-weight: 600;
    border: 2px solid #FFC3A0;
    transition: 0.2s ease;
}

.action-btn:hover {
    background-color: #BAFFC9;
    transform: scale(1.05);
}

/* Responsive */
@media (max-width: 768px) {
    .nav-links {
        display: none;
        flex-direction: column;
        background: rgba(255, 255, 255, 0.85);
        position: absolute;
        top: 60px;
        right: 0;
        width: 200px;
        padding: 1rem;
        border-radius: 0 0 0 8px;
    }
    .nav-links li {
        margin: 0.5rem 0;
    }
    .burger {
        display: block;
    }
    .nav-links.active {
        display: flex;
    }
}
</style>

<script>
const burger = document.getElementById("burger");
const navLinks = document.getElementById("nav-links");
burger.addEventListener("click", () => {
    navLinks.classList.toggle("active");
});
</script>
