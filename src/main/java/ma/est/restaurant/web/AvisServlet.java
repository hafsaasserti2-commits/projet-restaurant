package ma.est.restaurant.web;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import ma.estk.restaurant.model.Avis;
import ma.estk.restaurant.model.Utilisateur;
import ma.estk.restaurant.service.AvisService;

@WebServlet("/avis")
public class AvisServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private AvisService avisService;

    @Override
    public void init() throws ServletException {
        avisService = new AvisService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("delete".equals(action)) {
            HttpSession session = request.getSession(false);
            Utilisateur u = (session != null) ? (Utilisateur) session.getAttribute("utilisateurConnecte") : null;
            if (u != null && "ADMIN".equalsIgnoreCase(u.getRole())) {
                int id = Integer.parseInt(request.getParameter("id"));
                avisService.supprimer(id);
            }
            response.sendRedirect(request.getContextPath() + "/avis");
            return;
        }

        List<Avis> listeAvis = avisService.lister();
        double moyenne = avisService.calculerMoyenne();

        request.setAttribute("listeAvis", listeAvis);
        request.setAttribute("moyenne", moyenne);
        request.getRequestDispatcher("/WEB-INF/jsp/avis.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String nomClient = request.getParameter("nom_client");
        int note = Integer.parseInt(request.getParameter("note"));
        String commentaire = request.getParameter("commentaire");

        Avis avis = new Avis();
        avis.setNomClient(nomClient);
        avis.setNote(note);
        avis.setCommentaire(commentaire);

        avisService.ajouter(avis);
        response.sendRedirect(request.getContextPath() + "/avis");
    }
}
