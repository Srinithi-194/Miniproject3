<%@ page import="java.util.List, com.quiz.model.Quiz, com.quiz.model.Question, com.quiz.dao.QuizDAO" %>
<%@ page contentType="text/html; charset=UTF-8" %>
<%
    int currentPage = 1;
    int recordsPerPage = 5;

    if(request.getParameter("currentPage") != null) {
        currentPage = Integer.parseInt(request.getParameter("currentPage"));
    }

    int offset = (currentPage - 1) * recordsPerPage;

    QuizDAO dao = new QuizDAO();
    int totalRecords = dao.getTotalQuizCount();
    int totalPages = (int)Math.ceil(totalRecords * 1.0 / recordsPerPage);

    List<Quiz> quizzes = dao.getQuizzesWithQuestions(offset, recordsPerPage);
%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Quizzes</title>
<style>
    body {
        font-family: "Segoe UI", sans-serif;
        background: linear-gradient(135deg, #FFB3BA, #BAE1FF);
        margin: 0;
        padding: 30px;
    }

    h2 {
        text-align: center;
        color: #4a2c2c;
        margin-bottom: 30px;
    }

    .quiz-card {
        background: rgba(255,255,255,0.35);
        backdrop-filter: blur(12px);
        border-radius: 12px;
        box-shadow: 0 6px 16px rgba(0, 0, 0, 0.15);
        margin-bottom: 25px;
        padding: 20px;
        transition: transform 0.2s ease, box-shadow 0.2s ease;
        cursor: pointer;
    }

    .quiz-card:hover {
        transform: translateY(-3px);
        box-shadow: 0 8px 20px rgba(0,0,0,0.2);
    }

    .quiz-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .quiz-title {
        font-size: 20px;
        font-weight: 600;
        color: #4a2c2c;
    }

    .quiz-category {
        background: #FFB3BA;
        color: #4a2c2c;
        padding: 5px 12px;
        border-radius: 8px;
        font-size: 14px;
    }

    .question-section {
        margin-top: 15px;
        display: none;
        animation: fadeIn 0.3s ease-in-out;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        background: rgba(255,255,255,0.7);
        border-radius: 10px;
        overflow: hidden;
        margin-top: 10px;
    }

    th, td {
        border: 1px solid rgba(255,255,255,0.5);
        padding: 10px;
        text-align: left;
        color: #4a2c2c;
    }

    th {
        background-color: #FFB3BA;
        font-weight: 500;
    }

    tr:nth-child(even) {
        background: rgba(255,255,255,0.3);
    }

    .pager {
        text-align: center;
        margin-top: 20px;
    }

    .pager a {
        text-decoration: none;
        color: #4a2c2c;
        font-weight: bold;
        margin: 0 5px;
    }

    .pager span {
        color: #d63031;
        font-weight: bold;
        margin: 0 5px;
    }

    @keyframes fadeIn {
        from {opacity: 0; transform: translateY(-10px);}
        to {opacity: 1; transform: translateY(0);}
    }
</style>
</head>
<body>

<h2>📋 Quiz List</h2>

<%
    int quizCount = offset + 1;
    for(Quiz quiz : quizzes) {
        List<Question> questions = quiz.getQuestions();
%>
    <div class="quiz-card" onclick="toggleQuestions('q<%=quiz.getId()%>')">
        <div class="quiz-header">
            <div class="quiz-title"><%= quizCount++ %>. <%= quiz.getQuizName() %></div>
            <div class="quiz-category"><%= quiz.getCategory() %></div>
        </div>

        <div id="q<%=quiz.getId()%>" class="question-section">
            <table>
                <thead>
                    <tr>
                        <th>#</th>
                        <th>Question</th>
                        <th>A</th>
                        <th>B</th>
                        <th>C</th>
                        <th>D</th>
                        <th>Correct</th>
                    </tr>
                </thead>
                <tbody>
                    <%
                        int qNum = 1;
                        for(Question q : questions) {
                    %>
                    <tr>
                        <td><%= qNum++ %></td>
                        <td><%= q.getQuestionText() %></td>
                        <td><%= q.getOptionA() %></td>
                        <td><%= q.getOptionB() %></td>
                        <td><%= q.getOptionC() %></td>
                        <td><%= q.getOptionD() %></td>
                        <td><%= q.getCorrectOption() %></td>
                    </tr>
                    <%
                        }
                    %>
                </tbody>
            </table>
        </div>
    </div>
<%
    }
%>

<div class="pager">
    <% if(currentPage > 1) { %>
        <a href="quizList.jsp?currentPage=<%=currentPage - 1%>">« Previous</a>
    <% } else { %>
        <span>« Previous</span>
    <% } %>

    <% for(int i = 1; i <= totalPages; i++) {
        if(i == currentPage) { %>
            <span><%=i%></span>
        <% } else { %>
            <a href="quizList.jsp?currentPage=<%=i%>"><%=i%></a>
        <% }
    } %>

    <% if(currentPage < totalPages) { %>
        <a href="quizList.jsp?currentPage=<%=currentPage + 1%>">Next »</a>
    <% } else { %>
        <span>Next »</span>
    <% } %>
</div>

<script>
function toggleQuestions(id) {
    let section = document.getElementById(id);
    section.style.display = (section.style.display === 'block') ? 'none' : 'block';
}
</script>

</body>
</html>
