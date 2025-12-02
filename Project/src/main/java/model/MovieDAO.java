package model;

import java.sql.*;
import java.util.*;

public class MovieDAO {

    private static final String URL = "jdbc:mysql://localhost:3306/moviebooking?useSSL=false&allowPublicKeyRetrieval=true";
    private static final String USER = "root";
    private static final String PASS = "Kavi@1919";

    static {
        try { Class.forName("com.mysql.cj.jdbc.Driver"); } 
        catch (ClassNotFoundException e) { e.printStackTrace(); }
    }

    public List<Movie> getAll() {
        List<Movie> list = new ArrayList<>();
        String sql = "SELECT * FROM movies";
        try (Connection con = DriverManager.getConnection(URL, USER, PASS);
             Statement st = con.createStatement();
             ResultSet rs = st.executeQuery(sql)) {

            while (rs.next()) {
                list.add(new Movie(rs.getInt("id"), rs.getString("name"), rs.getInt("price")));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    public Movie get(int id) {
        String sql = "SELECT * FROM movies WHERE id=?";
        try (Connection con = DriverManager.getConnection(URL, USER, PASS);
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return new Movie(id, rs.getString("name"), rs.getInt("price"));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }
}
