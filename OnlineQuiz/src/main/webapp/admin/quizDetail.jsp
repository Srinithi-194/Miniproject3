<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Quiz Created</title>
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
    .message-box {
        background: rgba(255,255,255,0.35);
        backdrop-filter: blur(12px);
        padding: 40px 60px;
        border-radius: 12px;
        box-shadow: 0 4px 20px rgba(0,0,0,0.15);
        text-align: center;
        border: 2px solid #FFC3A0;
    }
    h1 {
        color: #4a2c2c;
        font-size: 28px;
        margin: 0;
    }
    .btn {
        display: inline-block;
        margin-top: 20px;
        padding: 10px 20px;
        background-color: #FFB3BA;
        color: #4a2c2c;
        text-decoration: none;
        font-weight: 500;
        border-radius: 6px;
        transition: background 0.3s;
    }
    .btn:hover {
        background-color: #FFDFBA;
    }
</style>
</head>
<body>
    <div class="message-box">
        <h1>Quiz has been Created Successfully!!</h1>
        <a href="<%=request.getContextPath()%>/admin/createQuiz.jsp" class="btn">Create Another Quiz</a>
    </div>
</body>
</html>
