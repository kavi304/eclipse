<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Login</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: 'Poppins', sans-serif;
        background: url('https://wallpapercave.com/wp/wp8514523.jpg') no-repeat center center/cover;
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        position: relative;
    }

    /* Dark overlay on the background */
    body::before {
        content: "";
        position: absolute;
        top: 0;
        left: 0;
        height: 100%;
        width: 100%;
        background: rgba(0,0,0,0.55);
    }

    .container {
        position: relative;
        background: rgba(255, 255, 255, 0.08);
        padding: 40px;
        width: 380px;
        border-radius: 20px;
        box-shadow: 0 8px 30px rgba(0, 0, 0, 0.4);
        backdrop-filter: blur(10px);
        animation: slideDown 0.8s ease-out;
        color: white;
    }

    h2 {
        text-align: center;
        margin-bottom: 20px;
        font-size: 28px;
        font-weight: 700;
        letter-spacing: 1px;
    }

    input {
        width: 100%;
        padding: 14px;
        margin: 12px 0;
        border-radius: 10px;
        border: none;
        outline: none;
        font-size: 16px;
    }

    input:focus {
        background: #ffffffdd;
    }

    button {
        width: 100%;
        padding: 14px;
        border: none;
        background: linear-gradient(135deg, #ff0844, #ffb199);
        color: white;
        border-radius: 10px;
        font-size: 20px;
        cursor: pointer;
        transition: 0.3s;
        margin-top: 15px;
        font-weight: 600;
        box-shadow: 0 5px 15px rgba(255, 0, 0, 0.4);
    }

    button:hover {
        transform: scale(1.07);
        background: linear-gradient(135deg, #ff5e62, #ff9966);
    }

    @keyframes slideDown {
        from {
            opacity: 0;
            transform: translateY(-40px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }
</style>

</head>
<body>

<div class="container">
    <form action="LoginServlet" method="post">
        <h2>Login</h2>
        <input type="text" name="email" placeholder="Enter Email">
        <input type="password" name="password" placeholder="Enter Password">
        <button type="submit">Login</button>
    </form>
</div>

</body>
</html>
