package ma.est.restaurant.web;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.estk.restaurant.model.TableRestaurant;
import ma.estk.restaurant.service.TableRestaurantService;

@WebServlet("/tables")
public class TableRestaurantServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private TableRestaurantService tableService;

    @Override
    public void init() throws ServletException {
        tableService = new TableRestaurantService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("new".equals(action)) {
            request.getRequestDispatcher("/WEB-INF/jsp/formTable.jsp").forward(request, response);
            return;
        }

        if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            TableRestaurant table = tableService.chercherParId(id);
            request.setAttribute("table", table);
            request.getRequestDispatcher("/WEB-INF/jsp/formTable.jsp").forward(request, response);
            return;
        }

        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            tableService.supprimer(id);
            response.sendRedirect(request.getContextPath() + "/tables");
            return;
        }

        List<TableRestaurant> tables = tableService.lister();
        request.setAttribute("tables", tables);
        request.getRequestDispatcher("/WEB-INF/jsp/tables.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("idTable");
        int numero = Integer.parseInt(request.getParameter("numero"));
        int capacite = Integer.parseInt(request.getParameter("capacite"));
        String etat = request.getParameter("etat");

        TableRestaurant table = new TableRestaurant();
        table.setNumero(numero);
        table.setCapacite(capacite);
        table.setEtat(etat);

        if (idParam == null || idParam.isEmpty()) {
            tableService.ajouter(table);
        } else {
            table.setIdTable(Integer.parseInt(idParam));
            tableService.modifier(table);
        }

        response.sendRedirect(request.getContextPath() + "/tables");
    }
}
