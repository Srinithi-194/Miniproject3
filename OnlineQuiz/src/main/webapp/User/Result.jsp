<%@ page import="java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Quiz Result</title>
<style>
  body {
    font-family: 'Segoe UI', sans-serif;
    background: linear-gradient(135deg, #FFDFBA, #BAE1FF);
    margin: 0;
    padding: 0;
  }

  h2 {
    text-align: center;
    margin-top: 40px;
    color: #333;
  }

  .score-banner {
    max-width: 400px;
    margin: 20px auto;
    padding: 15px 20px;
    background-color: #FFC3A0;
    color: #333;
    text-align: center;
    font-size: 20px;
    border-radius: 10px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.15);
    font-weight: 600;
  }

  table {
    width: 90%;
    max-width: 800px;
    margin: 25px auto;
    border-collapse: collapse;
    background-color: #ffffffaa;
    backdrop-filter: blur(8px)
