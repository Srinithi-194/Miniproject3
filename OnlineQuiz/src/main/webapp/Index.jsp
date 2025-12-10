<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Online Quiz Portal</title>

    <style>
        body {
            margin: 0;
            height: 100vh;
            font-family: "Poppins", sans-serif;
            background: linear-gradient(135deg, #FFB3BA, #BAE1FF);
            display: flex;
            justify-content: center;
            align-items: center;
            color: #333;
        }

        .container {
            text-align: center;
        }

        h1 {
            font-size: 42px;
            font-weight: 600;
            margin-bottom: 50px;
            letter-spacing: 1px;
            color: #333;
            text-shadow: 0px 3px 6px rgba(255,255,255,0.6);
        }

        .card-container {
            display: flex;
            justify-content: center;
            gap: 60px;
        }

        .card {
            background: rgba(255, 255, 255, 0.35);
            border-radius: 18px;
            padding: 45px 35px;
            width: 240px;
            text-align: center;
            backdrop-filter: blur(12px);
            border: 2px solid #FFC3A0;
            box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
            transition: transform 0.35s ease, box-shadow 0.35s ease;
            cursor: pointer;
        }

        .card:hover {
            transform: translateY(-12px) scale(1.03);
            box-shadow: 0 12px 35px rgba(0, 0, 0, 0.25),
                        0 0 20px rgba(255, 255, 255, 0.7);
        }

        .card img {
            width: 90px;
            height: 90px;
            margin-bottom: 20px;
            filter: drop-shadow(0 4px 6px rgba(0,0,0,0.2));
        }

        .card h2 {
            font-size: 24px;
            margin-bottom: 18px;
            color: #333;
        }

        .card button {
            background: #FFDFBA;
            color: #333;
            padding: 11px 24px;
            font-size: 15px;
            font-weight: 600;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s ease;
        }

        .card button:hover {
            background: #FFC3A0;
            transform: scale(1.05);
        }

        .footer {
            margin-top: 45px;
            font-size: 15px;
            color: #333;
            opacity: 0.85;
            text-shadow: 0px 2px 6px rgba(255,255,255,0.5);
        }
    </style>

</head>
<body>

    <div class="container">
        <h1>Welcome to Online Quiz Portal</h1>

        <div class="card-container">
            <div class="card" onclick="window.location.href='<%=request.getContextPath()%>/admin/AdminLogin.jsp'">
                <img src="https://cdn-icons-png.flaticon.com/512/3135/3135715.png" alt="Admin">
                <h2>Admin</h2>
                <button>Go to Admin</button>
            </div>

            <div class="card" onclick="window.location.href='<%=request.getContextPath()%>/User/User.jsp'">
                <img src="https://cdn-icons-png.flaticon.com/512/219/219983.png" alt="User">
                <h2>User</h2>
                <button>Go to User</button>
            </div>
        </div>

        <div class="footer">
            © 2025 Online Quiz Portal by Srinithi B(2660480)
        </div>
    </div>

</body>
</html>
