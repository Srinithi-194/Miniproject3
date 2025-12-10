<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.quiz.model.Question" %>

<%
    com.quiz.model.Admin admin = (com.quiz.model.Admin) session.getAttribute("admin");
    if (admin == null) {
        response.sendRedirect(request.getContextPath() + "/admin/AdminLogin.jsp");
        return;
    }
    
    List<Question> questionList = (List<Question>) request.getAttribute("questionList");
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Question List - Admin</title>
<style>
    body {
        font-family: "Segoe UI", sans-serif;
        margin: 0;
        background: linear-gradient(135deg, #FFB3BA, #BAE1FF);
        min-height: 100vh;
    }

    /* Header */
    .header {
        background: rgba(255,255,255,0.35);
        backdrop-filter: blur(12px);
        color: #4a2c2c;
        padding: 12px 20px;
        display: flex;
        align-items: center;
        box-shadow: 0 2px 8px rgba(0,0,0,0.1);
    }
    .header h2 { margin: 0; flex-grow: 1; }
    .menu-icon { font-size: 28px; cursor: pointer; margin-right: 20px; }
    .logout {
        color: #4a2c2c;
        text-decoration: none;
        padding: 8px 12px;
        background-color: #FFB3BA;
        border-radius: 6px;
        font-weight: 500;
        transition: background 0.3s;
    }
    .logout:hover { background-color: #FFDFBA; }

    /* Sidebar Menu */
    .menu {
        height: 100%;
        width: 0;
        position: fixed;
        z-index: 1;
        top: 0;
        left: 0;
        background: rgba(255,255,255,0.2);
        backdrop-filter: blur(10px);
        overflow-x: hidden;
        transition: 0.5s;
        padding-top: 60px;
        box-shadow: 2px 0 12px rgba(0,0,0,0.1);
    }
    .menu a {
        padding: 10px 20px;
        text-decoration: none;
        font-size: 18px;
        color: #4a2c2c;
        display: block;
        transition: 0.3s;
    }
    .menu a:hover { color: #FFB3BA; }
    .menu .closebtn { position: absolute; top: 0; right: 20px; font-size: 36px; }
    .sub-menu {
        display: none;
        padding-left: 20px;
        background-color: rgba(255,255,255,0.15);
    }
    .sub-menu a { font-size: 16px; }

    /* Content */
    .content {
        padding: 20px;
        margin-left: 20px;
        transition: margin-left 0.5s;
    }
    .welcome { font-size: 1.2em; color: #4a2c2c; }

    /* Table Styles */
    .question-table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 20px;
        box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        background: rgba(255,255,255,0.35);
        backdrop-filter: blur(12px);
        border-radius: 12px;
        overflow: hidden;
    }
    .question-table th, .question-table td {
        border: 1px solid rgba(255,255,255,0.5);
        padding: 12px;
        text-align: left;
        color: #4a2c2c;
    }
    .question-table th {
        background-color: rgba(255,179,186,0.8);
        font-weight: 600;
    }
    .question-table tr:nth-child(even) { background-color: rgba(255,255,255,0.2); }
    .question-table tr:hover { background-color: rgba(255,223,186,0.5); }

    @media (max-width: 600px) {
        .question-table th, .question-table td { font-size: 13px; padding: 8px; }
        .menu a { font-size: 16px; }
    }
</style>
</head>
<body>

<div class="header">
    <span class="menu-icon" onclick="openMenu()">☰</span>
    <h2>Admin Dashboard</h2>
    <a class="logout" href="<%=request.getContextPath()%>/LogoutServlet">Logout</a>
</div>

<div id="sideMenu" class="menu">
    <a href="javascript:void(0)" class="closebtn" onclick="closeMenu()">&times;</a>

    <div class="menu-item">
        <a href="javascript:void(0)" onclick="toggleSubMenu('quizSub')">Quiz Manager ▾</a>
        <div id="quizSub" class="sub-menu">
            <a href="<%=request.getContextPath()%>/admin/createQuiz.jsp">Create New Quiz</a>
            <a href="<%=request.getContextPath()%>/admin/QuizList.jsp">Quiz List</a>
        </div>
    </div>

    <div class="menu-item">
        <a href="javascript:void(0)" onclick="toggleSubMenu('questionSub')">Question Manager ▾</a>
        <div id="questionSub" class="sub-menu" style="display: block;">
            <a href="<%=request.getContextPath()%>/admin/AddQuestion.jsp">Add New Question(s)</a>
            <a href="<%=request.getContextPath()%>/QuestionListServlet">Question List</a>
        </div>
    </div>

    <a href="<%=request.getContextPath()%>/admin/leaderboard.jsp">Leaderboard</a>
</div>

<div class="content">
    <p class="welcome">Welcome, <strong><%= admin.getUsername() %></strong></p>

    <h2>All Questions</h2>

    <table class="question-table">
        <thead>
            <tr>
                <th>Category</th>
                <th>Question Text</th>
                <th>Option A</th>
                <th>Option B</th>
                <th>Option C</th>
                <th>Option D</th>
                <th>Correct Option</th>
            </tr>
        </thead>
        <tbody>
            <%
                if (questionList != null && !questionList.isEmpty()) {
                    for (Question q : questionList) {
            %>
                        <tr>
                            <td><%= q.getCategory() %></td>
                            <td><%= q.getQuestionText() %></td>
                            <td><%= q.getOptionA() %></td>
                            <td><%= q.getOptionB() %></td>
                            <td><%= q.getOptionC() %></td>
                            <td><%= q.getOptionD() %></td>
                            <td><strong><%= q.getCorrectOption() %></strong></td>
                        </tr>
            <%
                    }
                } else {
            %>
                    <tr>
                        <td colspan="7" style="text-align: center;">No questions found.</td>
                    </tr>
            <%
                }
            %>
        </tbody>
    </table>
</div>

<script>
function toggleSubMenu(id) {
    var subMenu = document.getElementById(id);
    subMenu.style.display = (subMenu.style.display === "block") ? "none" : "block";
}
function openMenu() { document.getElementById("sideMenu").style.width = "250px"; }
function closeMenu() { document.getElementById("sideMenu").style.width = "0"; }
</script>

</body>
</html>
