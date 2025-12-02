package controller;

import model.*;
import java.io.*;
import java.util.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/MovieListServlet")
public class MovieListServlet extends HttpServlet {

    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        List<Movie> list = new MovieDAO().getAll();
        req.setAttribute("movies", list);
        RequestDispatcher rd = req.getRequestDispatcher("movielist.jsp");
        rd.forward(req, resp);
    }
}
