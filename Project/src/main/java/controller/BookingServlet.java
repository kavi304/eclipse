package controller;

import model.User;
import java.io.IOException;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.sql.*;

@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        if(session == null || session.getAttribute("user") == null) {
            resp.sendRedirect("login.jsp");
            return;
        }

        User u = (User) session.getAttribute("user");
        String[] selectedSeats = req.getParameterValues("seat");
        int movieId = Integer.parseInt(req.getParameter("movieId"));

        if(selectedSeats == null || selectedSeats.length == 0) {
            resp.getWriter().println("No seats selected!");
            return;
        }

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/moviebooking","root","Kavi@1919");

            // 1️⃣ Get movie details
            PreparedStatement pm = con.prepareStatement("SELECT name, price FROM movies WHERE id=?");
            pm.setInt(1, movieId);
            ResultSet rm = pm.executeQuery();

            String movieName = "";
            int price = 0;

            if (rm.next()) {
                movieName = rm.getString("name");
                price = rm.getInt("price");
            }

            // 2️⃣ Update seat bookings
            PreparedStatement ps = con.prepareStatement(
                    "UPDATE seats SET booked_by=? WHERE movie_id=? AND seat_no=? AND booked_by=0");

            for(String seat : selectedSeats) {
                ps.setInt(1, u.getId());
                ps.setInt(2, movieId);
                ps.setString(3, seat);
                ps.executeUpdate();
            }

            con.close();

            // 3️⃣ Set attributes for success.jsp
            req.setAttribute("movieName", movieName);
            req.setAttribute("seats", String.join(", ", selectedSeats));
            req.setAttribute("amount", selectedSeats.length * price);

            // 4️⃣ Forward to success page
            RequestDispatcher rd = req.getRequestDispatcher("success.jsp");
            rd.forward(req, resp);

        } catch(Exception e) {
            e.printStackTrace();
        }
    }
}
