package controller;

import model.User;
import java.io.IOException;
import java.sql.*;
import java.util.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/HistoryServlet")
public class HistoryServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if(session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User u = (User) session.getAttribute("user");
        List<String> history = new ArrayList<>();

        try (Connection con = DriverManager.getConnection(
                "jdbc:mysql://localhost:3306/moviebooking","root","Kavi@1919");
             PreparedStatement ps = con.prepareStatement(
                     "SELECT m.name, s.seat_no FROM seats s JOIN movies m ON s.movie_id=m.id WHERE s.booked_by=?")) {

            Class.forName("com.mysql.cj.jdbc.Driver");
            ps.setInt(1, u.getId());
            try (ResultSet rs = ps.executeQuery()) {
                while(rs.next()) {
                    history.add(rs.getString("name") + " - Seat " + rs.getString("seat_no"));
                }
            }

        } catch(Exception e) {
            e.printStackTrace();
        }

        req.setAttribute("history", history);
        RequestDispatcher rd = req.getRequestDispatcher("history.jsp");
        rd.forward(req, resp);
    }
}
