package controller;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Category;
import DBlogic.CategoryDB;

public class UpdateCategoryServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
        throws ServletException, IOException {

        String categoryId = request.getParameter("categoryId");
        String categoryName = request.getParameter("categoryName");
        String action = request.getParameter("action");

        int id = 0;

        if (categoryId != null && !categoryId.isEmpty()) {
            id = Integer.parseInt(categoryId);
        }

        CategoryDB c = new CategoryDB();

        try {

            if ("update".equals(action)) {

                if (categoryName == null || categoryName.trim().isEmpty()) {
                    response.sendRedirect("GetCategoryServlet?error=empty");
                    return;
                }

                Category ct = new Category();
                ct.setCategoryId(id);
                ct.setCategoryName(categoryName.trim());

                c.updateCategory(ct);

            } else if ("delete".equals(action)) {

                if (id <= 0) {
                    response.sendRedirect("GetCategoryServlet?error=invalidId");
                    return;
                }

                c.deleteCategory(id);
            }

            response.sendRedirect("GetCategoryServlet?message=success");

        } catch (Exception e) {
            e.printStackTrace();
            response.sendRedirect("GetCategoryServlet?error=server");
        }
    }
}
