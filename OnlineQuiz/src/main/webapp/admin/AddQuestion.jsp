<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Add New Question</title>

<style>
  body {
    font-family: 'Segoe UI', sans-serif;
    margin: 0;
    padding: 0;
    height: 100vh;
    background: linear-gradient(135deg, #FFB3BA, #BAE1FF);
  }

  /* Header */
  header {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 55px;
    background: rgba(255, 255, 255, 0.35);
    backdrop-filter: blur(8px);
    color: #4a2c2c;
    display: flex;
    align-items: center;
    padding: 0 20px;
    box-shadow: 0 2px 4px rgba(0,0,0,0.1);
    z-index: 1001;
    border-bottom: 2px solid #FFC3A0;
  }

  header h2 {
    margin: 0;
    font-size: 18px;
    font-weight: 600;
  }

  .burger {
    width: 25px;
    height: 20px;
    cursor: pointer;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    margin-right: 15px;
  }

  .burger div {
    height: 3px;
    background-color: #4a2c2c;
    border-radius: 2px;
  }

  /* Sidebar */
  nav.sidebar {
    position: fixed;
    top: 55px;
    left: -220px;
    width: 220px;
    height: calc(100vh - 55px);
    background: linear-gradient(180deg, #FFB3BA, #BAE1FF);
    padding-top: 20px;
    transition: left 0.3s ease;
    z-index: 1000;
    border-right: 2px solid #FFC3A0;
  }

  nav.sidebar.open {
    left: 0;
  }

  nav.sidebar button {
    background: rgba(255,255,255,0.6);
    border: 2px solid #FFC3A0;
    color: #4a2c2c;
    padding: 12px 20px;
    text-align: left;
    font-size: 15px;
    width: 100%;
    cursor: pointer;
    margin-bottom: 10px;
    border-radius: 8px;
    font-weight: 600;
    transition: 0.3s ease;
  }

  nav.sidebar button:hover {
    background: #FFC3A0;
    color: white;
    transform: scale(1.03);
  }

  /* Main Content */
  main.content {
    padding: 80px 20px;
    max-width: 600px;
    margin: auto;
  }

  form {
    background: rgba(255, 255, 255, 0.5);
    padding: 30px 35px;
    border-radius: 15px;
    box-shadow: 0 6px 20px rgba(0,0,0,0.15);
    border: 2px solid #FFC3A0;
    backdrop-filter: blur(12px);
  }

  label {
    font-weight: 600;
    margin-top: 12px;
    display: block;
    color: #4a2c2c;
  }

  input[type="text"],
  textarea,
  select {
    width: 100%;
    padding: 10px;
    margin-top: 6px;
    border: 2px solid #FFC3A0;
    border-radius: 8px;
    font-size: 14px;
    transition: 0.3s ease;
  }

  input[type="text"]:focus,
  textarea:focus,
  select:focus {
    border-color: #FFDFBA;
    outline: none;
    box-shadow: 0 0 8px rgba(255, 223, 186, 0.6);
  }

  textarea {
    resize: none;
  }

  input[type="submit"] {
    background: linear-gradient(135deg, #FFDFBA, #FFC3A0);
    color: #4a2c2c;
    border: 2px solid #FFC3A0;
    padding: 12px 18px;
    margin-top: 20px;
    cursor: pointer;
    border-radius: 10px;
    font-size: 15px;
    font-weight: 600;
    width: 100%;
    transition: 0.3s ease;
    box-shadow: 0 4px 12px rgba(0,0,0,0.12);
  }

  input[type="submit"]:hover {
    transform: scale(1.05);
    box-shadow: 0 6px 18px rgba(0,0,0,0.2);
  }

  .message {
    text-align: center;
    font-weight: bold;
    margin-bottom: 15px;
  }

  .success { color: green; }
  .error { color: red; }

  a.back-link {
    display: block;
    text-align: center;
    margin-top: 15px;
    color: #4a2c2c;
    text-decoration: none;
    font-weight: 600;
  }

  a.back-link:hover {
    text-decoration: underline;
  }

  @media (max-width: 600px) {
    main.content {
      padding: 75px 10px 20px;
    }

    form {
      padding: 20px;
    }

    input[type="submit"] {
      width: 100%;
    }
  }

</style>
</head>

<body>

  <!-- Header -->
  <header>
    <div class="burger" id="burger">
      <div></div>
      <div></div>
      <div></div>
    </div>
    <h2>Add New Question</h2>
  </header>

  <!-- Sidebar -->
  <nav class="sidebar" id="sidebar">
    <button onclick="window.location.href='AdminDashboard.jsp'"> Dashboard</button>
    <button onclick="window.location.href='AdminLogin.jsp'"> Logout</button>
    <button onclick="window.location.href='/OnlineQuiz/QuestionListServlet'"> Question List</button>
  </nav>

  <!-- Content -->
  <main class="content">

    <% 
      String success = request.getParameter("success");
      String error = request.getParameter("error");
      if (success != null) { 
    %>
      <p class="message success"><%= success %></p>
    <% } else if (error != null) { %>
      <p class="message error"><%= error %></p>
    <% } %>

    <form action="/OnlineQuiz/AddQuestionServlet" method="post">
      <label>Category:</label>
      <select name="category" required>
        <option value="">--Select Category--</option>
        <option value="Java">Java</option> 
        <option value="Python">Python</option>
        <option value="Web Development">Web Development</option>
        <option value="Databases">Databases</option>
        <option value="Networking">Networking</option>
      </select>

      <label>Question Text:</label>
      <textarea name="questionText" rows="3" required></textarea>

      <label>Option A:</label>
      <input type="text" name="optionA" required>

      <label>Option B:</label>
      <input type="text" name="optionB" required>

      <label>Option C:</label>
      <input type="text" name="optionC" required>

      <label>Option D:</label>
      <input type="text" name="optionD" required>

      <label>Correct Option:</label>
      <select name="correctOption" required>
        <option value="">--Select Correct Option--</option>
        <option value="A">Option A</option>
        <option value="B">Option B</option>
        <option value="C">Option C</option>
        <option value="D">Option D</option>
      </select>

      <input type="submit" value="Add Question">
    </form>

    <a href="<%=request.getContextPath()%>/admin/AdminDashboard.jsp" class="back-link">
      ⬅ Back to Dashboard
    </a>
  </main>

  <script>
    const burger = document.getElementById('burger');
    const sidebar = document.getElementById('sidebar');

    burger.addEventListener('click', () => {
      sidebar.classList.toggle('open');
    });
  </script>

</body>
</html>
