package Controller;

import DBLogic.UserDB;
import Model.User;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
            
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        User user = new User(0, name, email, password);
        UserDB userDB = new UserDB();
        
        boolean success = userDB.registerUser(user);
        
        if (success) {
            request.setAttribute("successMessage", "Registration Successful! Please login.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Registration Failed! Email might already exist.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
}
