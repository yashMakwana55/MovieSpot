package controller;

import DBlogic.CategoryDB;
import DBlogic.ShowCategoryPriceDB;
import DBlogic.ShowTimeDB;
import java.io.IOException;
import java.util.List;
import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import model.Category;
import model.ShowCategoryPrice;
import model.ShowTime;

@WebServlet(name = "GetShowCategoryPriceInfoServlet", urlPatterns = {"/GetShowCategoryPriceInfoServlet"})
public class GetShowCategoryPriceInfoServlet extends HttpServlet {

    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        ShowTimeDB showDB = new ShowTimeDB();
        CategoryDB catDB = new CategoryDB();
        ShowCategoryPriceDB priceDB = new ShowCategoryPriceDB();

        List<ShowTime> showList = showDB.getShowTimeWithDetails();
        List<Category> catList = catDB.GetAllCategory();
        List<ShowCategoryPrice> priceList = priceDB.getAllShowCategoryPrices();

        request.setAttribute("showList", showList);
        request.setAttribute("catList", catList);
        request.setAttribute("priceList", priceList);

        RequestDispatcher rd = request.getRequestDispatcher("ManageShowCategoryPrice.jsp");
        rd.forward(request, response);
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
