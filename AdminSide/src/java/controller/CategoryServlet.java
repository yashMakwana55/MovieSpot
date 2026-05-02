package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Category;
import DBlogic.CategoryDB;

public class CategoryServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        CategoryDB ct = new CategoryDB();
        
        String categoryName = request.getParameter("categoryName");

        Category c = new Category();
        c.setCategoryName(categoryName);

        boolean status = ct.addCategory(c);

        if (status) {
            response.sendRedirect("ManageCategory.jsp?message=success");
        } else {
            response.sendRedirect("ManageCategory.jsp?errorMessage=Failed");
        }
    }
}