package controller;

import DBlogic.ShowCategoryPriceDB;
import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.ShowCategoryPrice;

@WebServlet(name = "ShowCategoryPriceServlet", urlPatterns = {"/ShowCategoryPriceServlet"})
public class ShowCategoryPriceServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        ShowCategoryPriceDB db = new ShowCategoryPriceDB();

        if (action.equals("add")) {
            int showId = Integer.parseInt(request.getParameter("showId"));
            int categoryId = Integer.parseInt(request.getParameter("categoryId"));
            double price = Double.parseDouble(request.getParameter("price"));

            ShowCategoryPrice scp = new ShowCategoryPrice();
            scp.setShowId(showId);
            scp.setCategoryId(categoryId);
            scp.setPrice(price);

            db.addShowCategoryPrice(scp);
            response.sendRedirect("GetShowCategoryPriceInfoServlet");

        } else if (action.equals("update")) {
            int id = Integer.parseInt(request.getParameter("id"));
            int showId = Integer.parseInt(request.getParameter("showId"));
            int categoryId = Integer.parseInt(request.getParameter("categoryId"));
            double price = Double.parseDouble(request.getParameter("price"));

            ShowCategoryPrice scp = new ShowCategoryPrice();
            scp.setId(id);
            scp.setShowId(showId);
            scp.setCategoryId(categoryId);
            scp.setPrice(price);

            db.updateShowCategoryPrice(scp);
            response.sendRedirect("GetShowCategoryPriceInfoServlet");

        } else if (action.equals("delete")) {
            int id = Integer.parseInt(request.getParameter("id"));
            db.deleteShowCategoryPrice(id);
            response.sendRedirect("GetShowCategoryPriceInfoServlet");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        processRequest(request, response);
    }
}
