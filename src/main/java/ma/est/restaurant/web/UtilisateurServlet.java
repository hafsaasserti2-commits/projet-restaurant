package ma.est.restaurant.web;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import ma.estk.restaurant.model.Utilisateur;
import ma.estk.restaurant.service.UtilisateurService;

@WebServlet("/utilisateurs")
public class UtilisateurServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private UtilisateurService utilisateurService;

    @Override
    public void init() throws ServletException {
        utilisateurService = new UtilisateurService();
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("new".equals(action)) {
            request.getRequestDispatcher("/WEB-INF/jsp/formUtilisateur.jsp").forward(request, response);
            return;
        }

        if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Utilisateur utilisateur = utilisateurService.chercherParId(id);
            request.setAttribute("utilisateur", utilisateur);
            request.getRequestDispatcher("/WEB-INF/jsp/formUtilisateur.jsp").forward(request, response);
            return;
        }

        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            utilisateurService.supprimer(id);
            response.sendRedirect(request.getContextPath() + "/utilisateurs");
            return;
        }

        List<Utilisateur> utilisateurs = utilisateurService.lister();
        request.setAttribute("utilisateurs", utilisateurs);
        request.getRequestDispatcher("/WEB-INF/jsp/utilisateurs.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("idUtilisateur");
        String nomUtilisateur = request.getParameter("nom_utilisateur");
        String motDePasse = request.getParameter("mot_de_passe");
        String role = request.getParameter("role");

        Utilisateur utilisateur = new Utilisateur();
        utilisateur.setNomUtilisateur(nomUtilisateur);
        utilisateur.setMotDePasseHash(motDePasse);
        utilisateur.setRole(role);

        if (idParam == null || idParam.isEmpty()) {
            utilisateurService.ajouter(utilisateur);
        } else {
            int id = Integer.parseInt(idParam);
            utilisateur.setIdUtilisateur(id);
            if (motDePasse == null || motDePasse.isEmpty()) {
                Utilisateur ancien = utilisateurService.chercherParId(id);
                if (ancien != null) {
                    utilisateur.setMotDePasseHash(ancien.getMotDePasseHash());
                }
            }
            utilisateurService.modifier(utilisateur);
        }

        response.sendRedirect(request.getContextPath() + "/utilisateurs");
    }
}
