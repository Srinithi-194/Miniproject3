<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.quiz.dao.QuizDAO" %>
<%
    QuizDAO dao = new QuizDAO();
    List<String> categories = dao.getAllCategories();
%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Create Quiz</title>
<style>
    body {
        font-family: "Segoe UI", sans-serif;
        background: linear-gradient(135deg, #FFB3BA, #BAE1FF);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        margin: 0;
    }
    .container {
        background: rgba(255,255,255,0.35);
        backdrop-filter: blur(12px);
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.15);
        width: 360px;
        text-align: center;
        border: 2px solid #FFC3A0;
    }
    h2 {
        color: #4a2c2c;
        margin-bottom: 20px;
    }
    label {
        display: block;
        margin-top: 10px;
        font-weight: 500;
        text-align: left;
        color: #4a2c2c;
    }
    input[type="text"],
    select {
        width: 100%;
        padding: 10px;
        margin-top: 5px;
        border: 1px solid #FFC3A0;
        border-radius: 6px;
        font-size: 15px;
        outline: none;
        background: rgba(255,255,255,0.7);
        transition: border-color 0.3s;
    }
    input[type="text"]:focus,
    select:focus {
        border-color: #FFB3BA;
    }
    button {
        margin-top: 20px;
        width: 100%;
        padding: 10px;
        background-color: #FFB3BA;
        color: #4a2c2c;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
        transition: background 0.3s;
    }
    button:hover {
        background-color: #FFDFBA;
    }
    .footer {
        margin-top: 20px;
        font-size: 13px;
        color: #4a2c2c;
    }
</style>
</head>
<body>
    <div class="container">
        <h2>Create New Quiz</h2>
        <form action="../CreateQuizServlet" method="post">
        
            <label for="title">Quiz Title</label>
            <input type="text" id="title" name="title" placeholder="Enter quiz title" required>
            
            <label for="category">Category</label>
            <select id="category" name="category" required>
                <option value="" disabled selected>--- Select Category ---</option>
                <%
                    for(String cat : categories) {
                %>
                    <option value="<%=cat%>"><%=cat%></option>
                <%
                    }
                %>
            </select>

            <button type="submit">Create Quiz</button>
        </form>
        <div class="footer">
            © 2025 Online Quiz Portal by Srinithi B(2660480)
        </div>
    </div>
</body>
</html>
