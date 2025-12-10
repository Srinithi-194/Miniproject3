<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Portal</title>

<style>
    body {
        margin: 0;
        font-family: 'Poppins', sans-serif;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;

        /* Pastel gradient background from your palette */
        background: linear-gradient(135deg, #FFB3BA, #BAE1FF, #FFDFBA);
        background-size: cover;
    }

    .container {
        background-color: #ffffffcc; /* Slight transparency for glass effect */
        padding: 2rem 3rem;
        border-radius: 16px;
        width: 380px;
        text-align: center;

        box-shadow: 0 8px 25px rgba(0,0,0,0.15);
        backdrop-filter: blur(8px);
    }

    h2 {
        color: #2c3e50;
        margin-bottom: 1rem;
        font-size: 26px;
        font-weight: 600;
    }

    .welcome-img {
        width: 220px;
        margin-bottom: 1.5rem;
        border-radius: 12px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.1);
    }

    form label {
        display: block;
        font-weight: 500;
        color: #2c3e50;
        margin-bottom: 0.4rem;
        text-align: left;
        font-size: 15px;
    }

    form input[type=text], 
    form input[type=password] {
        width: 100%;
        padding: 0.7rem;
        margin: 0.5rem 0 1rem 0;
        border: 1px solid #ccc;
        border-radius: 8px;
        font-size: 1rem;
        background-color: #F8F8F8;
    }

    form input[type=submit] {
        background-color: #FFC3A0; 
        color: #333;
        border: none;
        padding: 0.6rem 1.5rem;
        border-radius: 8px;
        cursor: pointer;
        font-size: 1rem;
        margin: 0 0.4rem;
        font-weight: 600;
        transition: 0.3s ease;
    }

    form input[type=submit]:hover {
        background-color: #FFB3BA;
        transform: scale(1.05);
    }

    .message {
        margin-top: 1rem;
        color: red;
        font-weight: 500;
        text-align: center;
    }
</style>

</head>
<body>

<div class="container">
    <h2>Welcome User</h2>

    <img src="https://www.pushengage.com/wp-content/uploads/2022/02/Best-Website-Welcome-Message-Examples.png" 
         alt="Welcome" class="welcome-img">

    <form action="<%= request.getContextPath() %>/user" method="post">
        <label>Username:</label>
        <input type="text" name="username" required>

        <label>Password:</label>
        <input type="password" name="password" required>

        <div>
            <input type="submit" name="action" value="Register">
            <input type="submit" name="action" value="Login">
        </div>
    </form>

    <% 
    String message = request.getParameter("msg");
    if(message != null) {
    %>
        <div class="message"><%= message %></div>
    <% } %>

</div>

</body>
</html>
