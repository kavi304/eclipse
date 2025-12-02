package model;

import java.sql.*;
import java.util.*;

public class SeatDAO {

    private static final String URL = "jdbc:mysql://localhost:3306/moviebooking?useSSL=false&allowPublicKeyRetrieval=true";
    private static final String USER = "root";
    private static final String PASS = "Kavi@1919";

    static {
        try { Class.forName("com.mysql.cj.jdbc.Driver"); } 
        catch (ClassNotFoundException e) { e.printStackTrace(); }
    }

    public List<String> getRemaining(int movieId) {
        List<String> rem = new ArrayList<>();
        String sql = "SELECT seat_no FROM seats WHERE movie_id=? AND booked_by=0";
        try (Connection con = DriverManager.getConnection(URL, USER, PASS);
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, movieId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) rem.add(rs.getString("seat_no"));
            }

        } catch (SQLException e) { e.printStackTrace(); }
        return rem;
    }

    public List<String> getBooked(int movieId) {
        List<String> book = new ArrayList<>();
        String sql = "SELECT seat_no FROM seats WHERE movie_id=? AND booked_by>0";
        try (Connection con = DriverManager.getConnection(URL, USER, PASS);
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, movieId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) book.add(rs.getString("seat_no"));
            }

        } catch (SQLException e) { e.printStackTrace(); }
        return book;
    }
}
