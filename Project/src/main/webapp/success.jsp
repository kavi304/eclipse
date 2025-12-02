<!DOCTYPE html>
<html>
<head>
<title>Booking Successful</title>

<style>
    body {
        font-family: 'Poppins', sans-serif;
        background: linear-gradient(135deg, #ff9966, #ff5e62, #ff3c78);
        background-size: 400% 400%;
        animation: gradientBG 8s ease infinite;
        text-align: center;
        padding-top: 60px;
        color: white;
    }

    @keyframes gradientBG {
        0% { background-position: 0% 50%; }
        50% { background-position: 100% 50%; }
        100% { background-position: 0% 50%; }
    }

    .box {
        background: rgba(255, 255, 255, 0.12);
        backdrop-filter: blur(12px);
        padding: 35px;
        width: 450px;
        margin: auto;
        border-radius: 20px;
        box-shadow: 0 0 25px rgba(0,0,0,0.4);
        animation: fadeIn 0.9s ease;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(30px); }
        to { opacity: 1; transform: translateY(0); }
    }

    h2 {
        font-size: 32px;
        margin-bottom: 20px;
        color: #fffd7b;
        text-shadow: 0 0 10px black;
    }

    p {
        font-size: 20px;
        margin: 12px 0;
        font-weight: 500;
    }

    .highlight {
        font-size: 24px;
        color: #7cffb2;
        font-weight: bold;
        text-shadow: 0 0 10px black;
    }

    .btn {
        text-decoration: none;
        font-size: 20px;
        padding: 12px 25px;
        display: inline-block;
        margin-top: 25px;
        background: #fff23a;
        color: black;
        border-radius: 10px;
        font-weight: bold;
        box-shadow: 0 0 10px rgba(0,0,0,0.3);
        transition: 0.2s ease;
    }

    .btn:hover {
        background: #ffeb3b;
        transform: scale(1.08);
        box-shadow: 0 0 14px yellow;
    }

    .emoji {
        font-size: 60px;
        animation: pop 1s infinite ease-in-out alternate;
    }

    @keyframes pop {
        from { transform: scale(1); }
        to { transform: scale(1.2); }
    }
</style>

</head>
<body>

<div class="box">
    <div class="emoji">🎉</div>

    <h2>Booking Successful!</h2>

    <p><b>Movie:</b> <span class="highlight">${movieName}</span></p>
    <p><b>Seats:</b> <span class="highlight">${seats}</span></p>
    <p><b>Total Amount:</b> <span class="highlight">₹${amount}</span></p>

    <a class="btn" href="MovieListServlet">Back to Movies</a>


<br><br>

<a class="btn" href="HistoryServlet" style="background:#7cffb2;">
    View Booking History
</a>
 <br><br>
    
<a class="btn" href="index.jsp">Home page</a>
</div>

</body>
</html>

