<%@ page import="java.sql.*, com.quiz.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Leaderboard</title>

<style>

  body {
    font-family: 'Poppins', sans-serif;
    background: linear-gradient(135deg, #FFB3BA, #BAE1FF);
    margin: 0;
    padding: 0;
    color: #333;
  }

  h2 {
    text-align: center;
    margin-top: 40px;
    color: #333;
    font-size: 36px;
    font-weight: 600;
    text-shadow: 0px 2px 5px rgba(255,255,255,0.6);
  }

  table {
    width: 90%;
    max-width: 750px;
    margin: 2rem auto;
    border-collapse: collapse;
    background-color: #ffffffcc;
    backdrop-filter: blur(8px);
    border-radius: 14px;
    overflow: hidden;
    box-shadow: 0 8px 25px rgba(0,0,0,0.15);
  }

  table th, table td {
    padding: 14px 16px;
    text-align: left;
    font-size: 15px;
  }

  table th {
    background: #FFDFBA;
    color: #333;
    font-weight: 700;
    text-transform: uppercase;
    font-size: 14px;
    border-bottom: 2px solid #FFC3A0;
  }

  table tr:nth-child(even) {
    background-color: #BAFFC95a;
  }

  table tr:nth-child(odd) {
    background-color: #FFFFFF;
  }

  table tr:hover {
    background-color: #FFC3A075;
    transition: 0.25s ease-in-out;
  }

  td {
    color: #444;
  }

  .action-btn {
