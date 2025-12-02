package controller;

import model.*;
import java.io.*;
import java.util.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/MovieDetailsServlet")
public class MovieDetailsServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        int id = Integer.parseInt(req.getParameter("id"));

        Movie m = new MovieDAO().get(id);
        SeatDAO dao = new SeatDAO();

        List<String> rem = dao.getRemaining(id);
        List<String> book = dao.getBooked(id);

        req.setAttribute("movie", m);
        req.setAttribute("remaining", rem);
        req.setAttribute("booked", book);
        req.setAttribute("remCount", rem.size());
        req.setAttribute("bookCount", book.size());

        RequestDispatcher rd = req.getRequestDispatcher("movieDetails.jsp");
        rd.forward(req, resp);
    }
}

