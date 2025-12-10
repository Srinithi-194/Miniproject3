<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Attempt Quiz</title>

<style>
  body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #FFB3BA, #BAE1FF);
    margin: 0;
    padding: 0;
    color: #333;
  }

  h2 {
    text-align: center;
    margin-top: 40px;
    color: #333;
    text-shadow: 0 2px 5px rgba(255,255,255,0.6);
  }

  form {
    background-color: rgba(255, 255, 255, 0.65);
    max-width: 700px;
    margin: 2rem auto;
    padding: 25px 30px;
    border-radius: 12px;
    border: 2px solid #FFC3A0;
    backdrop-filter: blur(10px);
    box-shadow: 0 6px 20px rgba(0,0,0,0.15);
  }

  p.question {
    font-weight: 600;
    margin-bottom: 10px;
    color: #333;
  }

  .option {
    display: block;
    padding: 10px 14px;
    margin-bottom: 10px;
    border-radius: 8px;
    border: 1px solid #FFDFBA;
    background-color: #FFDFBA;
    cursor: pointer;
    transition: 0.25s ease;
  }

  .option:hover {
    background-color: #FFC3A0;
    border-color: #FFC3A0;
    transform: scale(1.02);
  }

  input[type="radio"] {
    margin-right: 10px;
  }

  input[type="submit"] {
    display: block;
    margin: 20px auto 0 auto;
    background-color: #BAFFC9;
    color: #333;
    border: none;
    padding: 12px 28px;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
    font-weight: 600;
    transition: 0.25s ease;
    box-shadow: 0 4px 10px rgba(0,0,0,0.15);
  }

  input[type="submit"]:hover {
    background-color: #BAE1FF;
    transform: scale(1.05);
  }

  @media (max-width: 600px) {
    form {
      padding: 20px;
    }

    input[type="submit"] {
      width: 100%;
      padding: 12px;
    }
  }
</style>

</head>
<body>

<jsp:include page="UserHeader.jsp" />

<h2>Quiz Attempt</h2>

<%
    List<Map<String,Object>> questions = (List<Map<String,Object>>) session.getAttribute("questions");
    if (questions == null) { response.sendRedirect("User/UserDashboard.jsp"); return; }
%>

<form action="<%=request.getContextPath() %>/submitQuiz" method="post">

<%
    int qNo = 1;
    for (Map<String,Object> q : questions) {
%>

    <p class="question"><%= qNo++ %>. <%= q.get("question_text") %></p>

    <label class="option">
      <input type="radio" name="q<%= q.get("id") %>" value="A"> <%= q.get("option_a") %>
    </label>

    <label class="option">
      <input type="radio" name="q<%= q.get("id") %>" value="B"> <%= q.get("option_b") %>
    </label>

    <label class="option">
      <input type="radio" name="q<%= q.get("id") %>" value="C"> <%= q.get("option_c") %>
    </label>

    <label class="option">
      <input type="radio" name="q<%= q.get("id") %>" value="D"> <%= q.get("option_d") %>
    </label>

<% } %>

<input type="submit" value="Submit Quiz">

</form>

</body>
</html>
