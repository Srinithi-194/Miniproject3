<%@ page import="java.sql.*, com.quiz.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Leaderboard</title>
<style>
  body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #FFB3BA, #BAE1FF);
    margin: 0;
    padding: 0;
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    align-items: center;
  }

  h2 {
    text-align: center;
    margin: 40px 0 20px;
    color: #4a2c2c;
  }

  table {
    width: 90%;
    max-width: 700px;
    border-collapse: collapse;
    background-color: rgba(255,255,255,0.35);
    backdrop-filter: blur(12px);
    border-radius: 12px;
    overflow: hidden;
    box-shadow: 0 4px 20px rgba(0,0,0,0.15);
    margin-bottom: 40px;
  }

  table th, table td {
    padding: 12px 15px;
    text-align: left;
  }

  table th {
    background-color: #FFB3BA;
    color: #4a2c2c;
    font-weight: 600;
    text-transform: uppercase;
    font-size: 14px;
  }

  table tr:nth-child(even) {
    background-color: rgba(255,255,255,0.25);
  }

  table tr:hover {
    background-color: rgba(255,223,186,0.5);
  }

  td {
    font-size: 14px;
    color: #4a2c2c;
  }

  .action-btn {
    display: inline-block;
    margin: 0 0 40px;
    padding: 10px 20px;
    background-color: #FFB3BA;
    color: #4a2c2c;
    border-radius: 6px;
    text-decoration: none;
    font-weight: 500;
    transition: background 0.3s;
  }

  .action-btn:hover {
    background-color: #FFDFBA;
  }

  @media (max-width: 600px) {
    table th, table td {
      padding: 10px;
      font-size: 13px;
    }

    .action-btn {
      padding: 8px 16px;
    }
  }
</style>
</head>
<body>

<h2>Leaderboard</h2>

<table>
  <tr>
    <th>Rank</th>
    <th>Username</th>
    <th>Quiz</th>
    <th>Score</th>
  </tr>

<%
try (Connection conn = DBConnector.getConnection()) {
    PreparedStatement ps = conn.prepareStatement(
        "SELECT u.username, q.name, r.score FROM result r " +
        "JOIN user u ON r.user_id=u.id JOIN quiz q ON r.quiz_id=q.id " +
        "ORDER BY r.score DESC"
    );
    ResultSet rs = ps.executeQuery();
    int rank = 1;
    while (rs.next()) {
%>
  <tr>
    <td><%= rank++ %></td>
    <td><%= rs.getString("username") %></td>
    <td><%= rs.getString("name") %></td>
    <td><%= rs.getInt("score") %></td>
  </tr>
<%
    }
} catch(Exception e){
%>
  <tr>
    <td colspan="4" style="text-align:center; color:red;">Error: <%= e.getMessage() %></td>
  </tr>
<% } %>
</table>

<a href="Home.jsp" class="action-btn">Back to Home</a>

</body>
</html>
