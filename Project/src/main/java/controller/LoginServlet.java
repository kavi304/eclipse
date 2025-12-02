package controller;

import model.*;
import java.io.*;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws IOException, ServletException {
        String email = req.getParameter("email");
        String pass = req.getParameter("password");

        User u = new UserDAO().login(email, pass);

        if (u != null) {
            HttpSession s = req.getSession();
            s.setAttribute("user", u);
            resp.sendRedirect("MovieListServlet");
        } else {
            resp.getWriter().println("Invalid Login!");
        }
    }
}
