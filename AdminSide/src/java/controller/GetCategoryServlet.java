package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Category;
import DBlogic.CategoryDB;
import java.util.*;

public class GetCategoryServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        CategoryDB c = new CategoryDB();

        List<Category> list = c.GetAllCategory();
        request.setAttribute("categorys", list);

        // ✅ Handle messages
        String message = request.getParameter("message");
        String error = request.getParameter("error");

        if (message != null) {
            request.setAttribute("message", message);
        }

        if (error != null) {
            request.setAttribute("error", error);
        }

        request.getRequestDispatcher("UpdateCategory.jsp").forward(request, response);
    }
}