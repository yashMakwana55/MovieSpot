package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.*;
import DBlogic.LoginDB;
import model.Login;

public class LoginServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("username");
        String password = request.getParameter("password");

        Login user = new Login();
        user.setEmail(email);
        user.setPassword(password);

        LoginDB dao = new LoginDB();

        boolean status = dao.checklogin(user);

        if (status) {
            // session create
            HttpSession session = request.getSession();
            session.setAttribute("user", email);

            response.sendRedirect("DashboardServlet");
        } else {
            response.sendRedirect("index.html?error=invalid");
        }
    }
}