
<%@ page import="java.sql.*,java.util.*" %>
<%
    int movieId = Integer.parseInt(request.getParameter("id"));
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    List<String> bookedSeats = new ArrayList<>();

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        con = DriverManager.getConnection("jdbc:mysql://localhost/moviebooking","root","Kavi@1919");
        ps = con.prepareStatement("SELECT seat_no FROM seats WHERE movie_id=? AND booked_by>0");
        ps.setInt(1, movieId);
        rs = ps.executeQuery();
        while(rs.next()) {
            bookedSeats.add(rs.getString("seat_no"));
        }
    } catch(Exception e) { e.printStackTrace(); } 
    finally {
        try { if(rs != null) rs.close(); } catch(Exception e) {}
        try { if(ps != null) ps.close(); } catch(Exception e) {}
        try { if(con != null) con.close(); } catch(Exception e) {}
    }
%>

<!DOCTYPE html>
<html>
<head>
<title>Select Seats</title>

<style>
    body {
        margin: 0;
        padding: 0;
        font-family: Arial;
        background: url('https://images.unsplash.com/photo-1524985069026-dd778a71c7b4') center/cover;
        display: flex;
        justify-content: center;
        align-items: center;
        height: 100vh;
        backdrop-filter: blur(4px);
    }

    .container {
        background: rgba(0,0,0,0.75);
        padding: 30px;
        width: 650px;
        border-radius: 15px;
        color: white;
        text-align: center;
        box-shadow: 0 0 20px rgba(255,255,255,0.3);
    }

    h2 {
        color: #ffcc00;
        margin-bottom: 20px;
        text-shadow: 0 0 8px black;
    }

    .screen {
        width: 80%;
        margin: auto;
        padding: 10px;
        background: linear-gradient(to right, #bbbbbb, #ffffff, #bbbbbb);
        border-radius: 8px;
        margin-bottom: 20px;
        font-weight: bold;
        color: black;
    }

    .seats {
        display: grid;
        grid-template-columns: repeat(10, 1fr);
        gap: 12px;
        padding: 10px;
    }

    input[type="checkbox"] {
        display: none;
    }

    .seat {
        background: rgba(255,255,255,0.1);
        padding: 12px;
        border-radius: 6px;
        cursor: pointer;
        border: 2px solid white;
        transition: 0.3s;
    }

    .seat:hover {
        transform: scale(1.1);
        box-shadow: 0 0 10px #ffcc00;
    }

    input:checked + label {
        background: #4caf50;
        border-color: #4caf50;
        box-shadow: 0 0 10px #4caf50;
        transform: scale(1.1);
    }

    .booked {
        background: red !important;
        border-color: darkred !important;
        opacity: 0.6;
        cursor: not-allowed;
        text-decoration: line-through;
    }

    .btn {
        margin-top: 20px;
        padding: 12px 20px;
        background: #ffcc00;
        color: black;
        border-radius: 10px;
        border: none;
        font-size: 18px;
        cursor: pointer;
        font-weight: bold;
        transition: 0.3s;
    }

    .btn:hover {
        transform: scale(1.05);
        background: #e6b800;
    }
</style>

</head>
<body>

<div class="container">
    <h2>Select Seats (60 Seats)</h2>

    <div class="screen">SCREEN</div>

    <form action="BookingServlet" method="post">

        <div class="seats">

        <%
            String[] seats = {
                "A1","A2","A3","A4","A5","A6","A7","A8","A9","A10",
                "B1","B2","B3","B4","B5","B6","B7","B8","B9","B10",
                "C1","C2","C3","C4","C5","C6","C7","C8","C9","C10",
                "D1","D2","D3","D4","D5","D6","D7","D8","D9","D10",
                "E1","E2","E3","E4","E5","E6","E7","E8","E9","E10",
                "F1","F2","F3","F4","F5","F6","F7","F8","F9","F10"
            };

            for(String seat : seats) {
                boolean isBooked = bookedSeats.contains(seat);
        %>

            <input type="checkbox" id="<%=seat%>" name="seat" value="<%=seat%>" <%=isBooked ? "disabled" : ""%>>
            <label class="seat <%=isBooked ? "booked" : ""%>" for="<%=seat%>"><%=seat%></label>

        <% } %>

        </div>

        <input type="hidden" name="movieId" value="<%=movieId%>">
        <button class="btn" type="submit">Book Selected Seats</button>

    </form>
</div>

</body>
</html>
