<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="model.Movie" %>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Movie List</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial, sans-serif;
        background: url('https://images.unsplash.com/photo-1524985069026-dd778a71c7b4')
            no-repeat center center/cover;
        min-height: 100vh;
        display: flex;
        justify-content: center;
        padding-top: 40px;
    }

    .container {
        background: rgba(0,0,0,0.7);
        width: 70%;
        padding: 30px;
        border-radius: 15px;
        color: white;
        box-shadow: 0 0 20px rgba(255,255,255,0.2);
    }

    .movie-card {
        display: flex;
        align-items: center;
        gap: 20px;
        background: rgba(255,255,255,0.1);
        padding: 15px;
        margin: 12px 0;
        border-radius: 10px;
        transition: 0.3s;
    }

    .movie-card img {
        width: 120px;
        height: 170px;
        object-fit: cover;
        border-radius: 10px;
        box-shadow: 0 0 10px black;
    }

    .movie-card:hover {
        transform: scale(1.03);
        background: rgba(255,255,255,0.2);
    }

    .movie-card a {
        text-decoration: none;
        color: white;
        font-size: 22px;
        font-weight: bold;
    }

    h2 {
        text-align: center;
        color: #ffea00;
        margin-bottom: 25px;
    }
</style>

</head>
<body>

<div class="container">
    <h2>Available Movies</h2>

    <%
       List<Movie> list = (List<Movie>) request.getAttribute("movies");
       if (list != null) {
           for (Movie m : list) {

               String imageFile = "images/" + m.getName().toLowerCase().replace(" ", "") + ".jpg";
    %>

    <div class="movie-card">
        <img src="<%= imageFile %>" alt="Movie Poster">

        <a href="MovieDetailsServlet?id=<%=m.getId()%>">
            🎬 <%=m.getName()%> — ₹<%=m.getPrice()%>
        </a>
    </div>

    <%  }
       }
    %>
<a class="history-btn" href="HistoryServlet">📜 View Booking History</a>

</div>

</body>
</html>





