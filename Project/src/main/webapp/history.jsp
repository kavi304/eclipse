<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Booking History</title>
<style>
    body { font-family: Arial, sans-serif; text-align: center; background-color: #f9f9f9; }
    h2 { color: #333; }
    .history { margin: 20px auto; width: 60%; text-align: left; }
    .history p { background-color: #e2f0d9; padding: 10px; border-radius: 5px; }
    a { display: inline-block; margin-top: 20px; text-decoration: none; background-color: #4CAF50; color: white; padding: 10px 20px; border-radius: 5px; }
    a:hover { background-color: #45a049; }
</style>
</head>
<body>
<h2>Your Booking History</h2>

<div class="history">
<%
    List<String> h = (List<String>) request.getAttribute("history");
    if (h == null || h.isEmpty()) {
%>
    <p>No bookings yet!</p>
<%
    } else {
        for (String s : h) {
%>
    <p><%= s %></p>
<%
        }
    }
%>
</div>

<a href="MovieListServlet">Back to Movie List</a>

</body>
</html>
