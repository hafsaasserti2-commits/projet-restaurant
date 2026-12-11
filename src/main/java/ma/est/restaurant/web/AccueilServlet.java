package ma.est.restaurant.web;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.estk.restaurant.model.Avis;
import ma.estk.restaurant.model.Commande;
import ma.estk.restaurant.model.Plat;
import ma.estk.restaurant.model.Reservation;
import ma.estk.restaurant.model.TableRestaurant;
import ma.estk.restaurant.service.AvisService;
import ma.estk.restaurant.service.CommandeService;
import ma.estk.restaurant.service.PlatService;
import ma.estk.restaurant.service.ReservationService;
import ma.estk.restaurant.service.TableRestaurantService;

@WebServlet("/accueil")
public class AccueilServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private TableRestaurantService tableService;
    private PlatService platService;
    private CommandeService commandeService;
    private AvisService avisService;
    private ReservationService reservationService;

    @Override
    public void init() throws ServletException {
        tableService = new TableRestaurantService();
        platService = new PlatService();
        commandeService = new CommandeService();
        avisService = new AvisService();
        reservationService = new ReservationService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<TableRestaurant> tables = tableService.lister();
        List<Plat> plats = platService.lister();
        List<Commande> commandes = commandeService.lister();
        List<Avis> listeAvis = avisService.lister();
        List<Reservation> reservations = reservationService.lister();
        double moyenneAvis = avisService.calculerMoyenne();

        double chiffreAffaires = 0.0;
        for (Commande c : commandes) {
            chiffreAffaires += c.getTotal();
        }

        request.setAttribute("nbTables", tables.size());
        request.setAttribute("nbPlats", plats.size());
        request.setAttribute("nbCommandes", commandes.size());
        request.setAttribute("nbReservations", reservations.size());
        request.setAttribute("chiffreAffaires", chiffreAffaires);

        request.setAttribute("tables", tables);
        request.setAttribute("plats", plats);
        request.setAttribute("commandes", commandes);
        request.setAttribute("listeAvis", listeAvis);
        request.setAttribute("moyenneAvis", moyenneAvis);

        request.getRequestDispatcher("/WEB-INF/jsp/index.jsp").forward(request, response);
    }
}
