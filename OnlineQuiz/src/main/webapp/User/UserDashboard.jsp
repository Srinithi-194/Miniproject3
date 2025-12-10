<%@ page import="java.sql.*, com.quiz.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>User Dashboard</title>

<style>

  body {
    font-family: 'Segoe UI', sans-serif;
    margin: 0;
    padding: 0;
    height: 100vh;
    background: linear-gradient(135deg, #FFB3BA, #BAE1FF);
  }

  .container {
    width: 100%;
    padding: 40px 0;
    min-height: 100vh;
  }

  h2 {
    text-align: center;
    margin-top: 20px;
    color: #333;
    font-weight: 700;
    text-shadow: 0px 2px 5px rgba(255,255,255,0.6);
  }

  table {
    width: 90%;
    max-width: 750px;
    margin: 2rem auto;
    border-collapse: collapse;
    background-color: rgba(255,255,255,0.5);
    border-radius: 12px;
    overflow: hidden;
    backdrop-filter: blur(10px);
    box-shadow: 0 8px 20px rgba(0,0,0,0.18);
    border: 2px solid #FFC3A0;
  }

  table th, table td {
    padding: 14px 18px;
    text-align: left;
    font-size: 15px;
    color: #333;
  }

  /* HEADER COLOR UPDATED TO TRANSPARENT */
  table th {
    background: rgba(255, 179, 186, 0.5); /* Semi-transparent pastel pink */
    color: #333;
    font-weight: 700;
    letter-spacing: 0.5px;
  }

  table tr:nth-child(even) {
    background-color: #FFDFBA;
  }

  table tr:nth-child(odd) {
    background-color: #FFC3A0;
  }

  table tr:hover {
    background-color: #BAFFC9;
    transition: 0.25s ease-in-out;
  }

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
    background-color: #FFC3A0;
    transform: scale(1.05);
  }

  @media (max-width: 600px) {
    table th, table td {
      padding: 10px;
      font-size: 13px;
    }

    .action-btn {
      padding: 6px 12px;
    }
  }

</style>
</head>

<body>

<jsp:include page="UserHeader.jsp" />

<div class="container">

<h2>Welcome, <%= session.getAttribute("username") %></h2>

<table>
<tr>
  <th>ID</th>
  <th>Quiz Name</th>
  <th>Action</th>
</tr>

<%
    try (Connection conn = DBConnector.getConnection()) {
        PreparedStatement ps = conn.prepareStatement("SELECT * FROM quiz");
        ResultSet rs = ps.executeQuery();
        while(rs.next()) {
%>

<tr>
    <td><%= rs.getInt("id") %></td>
    <td><%= rs.getString("name") %></td>
    <td>
        <a class="action-btn"
           href="<%=request.getContextPath() %>/attemptQuiz?quizId=<%= rs.getInt("id") %>">
           Attempt Quiz
        </a>
    </td>
</tr>

<%
      } 
    } catch(Exception e){ 
%>
<tr>
    <td colspan="3" style="text-align:center; color:red;">Error: <%= e.getMessage() %></td>
</tr>
<% } %>

</table>

</div>

</body>
</html>
