<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <title>Movie Ticket Booking</title>

    <style>
        body {
            margin: 0;
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #ff0844, #ffb199);
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            color: white;
        }

        .container {
            background: rgba(0, 0, 0, 0.35);
            padding: 50px;
            border-radius: 20px;
            width: 450px;
            box-shadow: 0 0 20px rgba(255, 255, 255, 0.3);
            text-align: center;
            backdrop-filter: blur(6px);
        }

        h1 {
            font-size: 32px;
            letter-spacing: 1px;
            margin-bottom: 15px;
            text-transform: uppercase;
            font-weight: 700;
        }

        p {
            font-size: 18px;
            margin-bottom: 30px;
            opacity: 0.9;
        }

        .button {
            display: block;
            width: 80%;
            margin: 15px auto;
            padding: 15px 0;
            font-size: 20px;
            text-decoration: none;
            color: white;
            font-weight: 600;
            border-radius: 10px;
            transition: 0.3s;
            background: linear-gradient(90deg, #ff512f, #dd2476);
            box-shadow: 0 5px 15px rgba(0,0,0,0.3);
        }

        .button:hover {
            transform: scale(1.05);
            background: linear-gradient(90deg, #ff9966, #ff5e62);
        }
    </style>

</head>
<body>
<div class="container">
    <h1>Movie Ticket Booking</h1>
    <p>Select an option to continue</p>

    <a class="button" href="register.jsp">Register</a>
    <a class="button" href="login.jsp">Login</a>
</div>
</body>
</html>
