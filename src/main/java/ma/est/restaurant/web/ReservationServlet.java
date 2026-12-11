package ma.est.restaurant.web;

import java.io.IOException;
import java.net.URLEncoder;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import ma.estk.restaurant.model.Reservation;
import ma.estk.restaurant.model.Utilisateur;
import ma.estk.restaurant.service.ReservationService;

@WebServlet("/reservations")
public class ReservationServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private ReservationService reservationService;

    @Override
    public void init() throws ServletException {
        reservationService = new ReservationService();
    }

    private boolean estAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session == null) return false;
        Utilisateur u = (Utilisateur) session.getAttribute("utilisateurConnecte");
        return (u != null && "ADMIN".equalsIgnoreCase(u.getRole()));
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("confirmer".equals(action) && estAdmin(request)) {
            int id = Integer.parseInt(request.getParameter("id"));
            reservationService.modifierStatut(id, "CONFIRMEE");
            response.sendRedirect(request.getContextPath() + "/reservations");
            return;
        }

        if ("delete".equals(action) && estAdmin(request)) {
            int id = Integer.parseInt(request.getParameter("id"));
            reservationService.supprimer(id);
            response.sendRedirect(request.getContextPath() + "/reservations");
            return;
        }

        List<Reservation> reservations = reservationService.lister();
        request.setAttribute("reservations", reservations);
        request.getRequestDispatcher("/WEB-INF/jsp/reservations.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nom = request.getParameter("nom_client");
        String tel = request.getParameter("telephone");
        String date = request.getParameter("date_reservation");
        String heure = request.getParameter("heure_reservation");
        int pers = Integer.parseInt(request.getParameter("nb_personnes"));

        Reservation r = new Reservation();
        r.setNomClient(nom);
        r.setTelephone(tel);
        r.setDateReservation(date);
        r.setHeureReservation(heure);
        r.setNbPersonnes(pers);

        reservationService.ajouter(r);

        String redirectUrl = request.getContextPath() + "/reservations?success=1"
                + "&nom=" + URLEncoder.encode(nom, "UTF-8")
                + "&tel=" + URLEncoder.encode(tel, "UTF-8")
                + "&date=" + URLEncoder.encode(date, "UTF-8")
                + "&heure=" + URLEncoder.encode(heure, "UTF-8")
                + "&pers=" + pers;

        response.sendRedirect(redirectUrl);
    }
}
