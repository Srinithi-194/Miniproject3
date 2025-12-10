<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.quiz.model.Admin" %>
<%
    Admin admin = (Admin) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect("AdminLogin.jsp");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Admin Dashboard</title>
<style>
    body {
        margin: 0;
        font-family: "Segoe UI", sans-serif;
        background: linear-gradient(135deg, #FFB3BA, #BAE1FF);
    }

    /* Header */
    .header {
        position: fixed;
        top: 0;
        left: 0;
        width: 100%;
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 15px 20px;
        background: rgba(255, 255, 255, 0.35);
        backdrop-filter: blur(10px);
        border-bottom: 2px solid #FFC3A0;
        color: #4a2c2c;
        z-index: 1001;
        border-radius: 0 0 15px 15px;
    }

    .header h2 {
        margin: 0;
        font-size: 22px;
        font-weight: 600;
    }

    .logout {
        color: #4a2c2c;
        font-weight: bold;
        text-decoration: none;
    }

    .logout:hover {
        text-decoration: underline;
    }

    /* Hamburger icon */
    .menu-icon {
        width: 30px;
        height: 25px;
        display: flex;
        flex-direction: column;
        justify-content: space-between;
        cursor: pointer;
    }

    .menu-icon span {
        display: block;
        height: 4px;
        background: #4a2c2c;
        border-radius: 2px;
    }

    /* Sidebar */
    .menu {
        height: 100vh;
        width: 0;
        position: fixed;
        top: 0;
        left: 0;
        z-index: 1000;
        background: rgba(255, 255, 255, 0.25);
        backdrop-filter: blur(12px);
        overflow-x: hidden;
        transition: 0.3s;
        padding-top: 60px;
        border-right: 2px solid #FFC3A0;
        border-radius: 0 10px 10px 0;
    }

    .menu a {
        padding: 10px 25px;
        display: block;
        text-decoration: none;
        font-size: 18px;
        color: #4a2c2c;
        margin: 5px 10px;
        border-radius: 8px;
        transition: 0.2s;
        background: rgba(255, 255, 255, 0.35);
    }

    .menu a:hover {
        background-color: #FFDFBA;
        color: #4a2c2c;
    }

    .menu .closebtn {
        position: absolute;
        top: 10px;
        right: 25px;
        font-size: 30px;
        color: #4a2c2c;
        cursor: pointer;
    }

    .sub-menu {
        display: none;
        padding-left: 20px;
        background: rgba(255, 255, 255, 0.25);
        border-left: 2px solid #FFC3A0;
        border-radius: 0 8px 8px 0;
    }

    .sub-menu a {
        font-size: 16px;
        color: #4a2c2c;
        background: rgba(255, 255, 255, 0.35);
    }

    .sub-menu a:hover {
        background-color: #FFDFBA;
    }

    /* Content */
    .content {
        margin-top: 80px;
        text-align: center;
        color: #4a2c2c;
    }

    .welcome {
        font-size: 22px;
        font-weight: 600;
        padding: 15px;
        border-radius: 12px;
        background: rgba(255,255,255,0.35);
        backdrop-filter: blur(10px);
        display: inline-block;
        border: 2px solid #FFC3A0;
    }

    /* Example form styling */
    .admin-form {
        max-width: 600px;
        margin: 40px auto;
        padding: 30px;
        background: rgba(255,255,255,0.35);
        backdrop-filter: blur(12px);
        border-radius: 15px;
        border: 2px solid #FFC3A0;
    }

    .admin-form label {
        display: block;
        margin-top: 15px;
        font-weight: 600;
        color: #4a2c2c;
    }

    .admin-form input, .admin-form select, .admin-form textarea {
        width: 100%;
        padding: 10px;
        margin-top: 6px;
        border-radius: 8px;
        border: 2px solid #FFC3A0;
        background: rgba(255,255,255,0.5);
    }

    .admin-form button {
        margin-top: 20px;
        width: 100%;
        padding: 12px;
        font-size: 16px;
        font-weight: 600;
        border: none;
        border-radius: 8px;
        background-color: #FFB3BA;
        color: #4a2c2c;
        cursor: pointer;
        transition: 0.3s;
        border: 2px solid #FFC3A0;
    }

    .admin-form button:hover {
        background-color: #FFDFBA;
    }
</style>
</head>
<body>

<div class="header">
    <div class="menu-icon" onclick="openMenu()">
        <span></span>
        <span></span>
        <span></span>
    </div>
    <h2>Admin Dashboard</h2>
    <a class="logout" href="<%=request.getContextPath()%>/LogoutServlet">Logout</a>
</div>

<div id="sideMenu" class="menu">
    <span class="closebtn" onclick="closeMenu()">&times;</span>

    <div class="menu-item">
        <a href="javascript:void(0)" onclick="toggleSubMenu('quizSub')">Quiz Manager ▾</a>
        <div id="quizSub" class="sub-menu">
            <a href="<%=request.getContextPath()%>/admin/QuizList.jsp">Quiz List</a>
            <a href="<%=request.getContextPath()%>/admin/createQuiz.jsp">Create New Quiz</a>
        </div>
    </div>

    <div class="menu-item">
        <a href="javascript:void(0)" onclick="toggleSubMenu('questionSub')">Question Manager ▾</a>
        <div id="questionSub" class="sub-menu">
            <a href="AddQuestion.jsp">Add New Question(s)</a>
            <a href="<%=request.getContextPath()%>/QuestionListServlet">Question List</a>
        </div>
    </div>

    <a href="<%=request.getContextPath()%>/User/Leaderboard.jsp">Leaderboard</a>
</div>

<div class="content">
    <p class="welcome">Welcome, <strong><%= admin.getUsername() %></strong></p>

    <!-- Example form inside dashboard -->
    <form class="admin-form">
        <label>Quiz Name:</label>
        <input type="text" placeholder="Enter quiz name">

        <label>Description:</label>
        <textarea placeholder="Enter description"></textarea>

        <label>Category:</label>
        <select>
            <option>Java</option>
            <option>Python</option>
            <option>Web Development</option>
        </select>

        <button type="submit">Create Quiz</button>
    </form>
</div>

<script>
function toggleSubMenu(id) {
    var subMenu = document.getElementById(id);
    subMenu.style.display = subMenu.style.display === "block" ? "none" : "block";
}

function openMenu() {
    document.getElementById("sideMenu").style.width = "250px";
}

function closeMenu() {
    document.getElementById("sideMenu").style.width = "0";
}
</script>

</body>
</html>
