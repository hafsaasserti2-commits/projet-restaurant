package ma.est.restaurant.web;

import java.io.IOException;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import ma.estk.restaurant.model.Commande;
import ma.estk.restaurant.model.LigneCommande;
import ma.estk.restaurant.model.Plat;
import ma.estk.restaurant.model.TableRestaurant;
import ma.estk.restaurant.model.Utilisateur;
import ma.estk.restaurant.service.CommandeService;
import ma.estk.restaurant.service.PlatService;
import ma.estk.restaurant.service.TableRestaurantService;

@WebServlet("/commandes")
public class CommandeServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    private CommandeService commandeService;
    private TableRestaurantService tableService;
    private PlatService platService;

    @Override
    public void init() throws ServletException {
        commandeService = new CommandeService();
        tableService = new TableRestaurantService();
        platService = new PlatService();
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

        if ("new".equals(action)) {
            List<TableRestaurant> tables = tableService.lister();
            List<Plat> plats = platService.lister();
            request.setAttribute("tables", tables);
            request.setAttribute("plats", plats);
            request.setAttribute("selectedPlatId", request.getParameter("idPlat"));
            request.getRequestDispatcher("/WEB-INF/jsp/formCommande.jsp").forward(request, response);
            return;
        }

        if ("details".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Commande commande = commandeService.chercherParId(id);
            List<LigneCommande> lignes = commandeService.listerLignesParCommande(id);
            request.setAttribute("commande", commande);
            request.setAttribute("lignes", lignes);
            request.getRequestDispatcher("/WEB-INF/jsp/detailCommande.jsp").forward(request, response);
            return;
        }

        if ("statut".equals(action)) {
            if (estAdmin(request)) {
                int id = Integer.parseInt(request.getParameter("id"));
                String etat = request.getParameter("etat");
                commandeService.modifierStatut(id, etat);
                response.sendRedirect(request.getContextPath() + "/commandes?action=details&id=" + id);
            } else {
                response.sendRedirect(request.getContextPath() + "/login");
            }
            return;
        }

        if ("delete".equals(action)) {
            if (estAdmin(request)) {
                int id = Integer.parseInt(request.getParameter("id"));
                commandeService.supprimer(id);
            }
            response.sendRedirect(request.getContextPath() + "/commandes");
            return;
        }

        List<Commande> commandes = commandeService.lister();
        request.setAttribute("commandes", commandes);
        request.getRequestDispatcher("/WEB-INF/jsp/commandes.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String typeCommande = request.getParameter("type_commande");
        String[] idPlats = request.getParameterValues("id_plat_item");
        String[] quantites = request.getParameterValues("quantite_item");
        String[] remarquesList = request.getParameterValues("remarques_item");

        double totalGeneral = 0.0;

        if (idPlats != null && idPlats.length > 0) {
            for (int i = 0; i < idPlats.length; i++) {
                int idP = Integer.parseInt(idPlats[i]);
                int qte = Integer.parseInt(quantites[i]);
                Plat p = platService.chercherParId(idP);
                if (p != null) {
                    totalGeneral += p.getPrix() * qte;
                }
            }
        } else {
            String singlePlat = request.getParameter("id_plat");
            if (singlePlat != null && !singlePlat.isEmpty()) {
                int idP = Integer.parseInt(singlePlat);
                int qte = Integer.parseInt(request.getParameter("quantite"));
                Plat p = platService.chercherParId(idP);
                if (p != null) {
                    totalGeneral = p.getPrix() * qte;
                }
            }
        }

        Commande commande = new Commande();
        commande.setStatut("EN_ATTENTE");
        commande.setTotal(totalGeneral);
        commande.setTypeCommande(typeCommande);

        if ("LIVRAISON".equals(typeCommande)) {
            commande.setIdTable(null);
            commande.setClientNom(request.getParameter("client_nom"));
            commande.setClientTel(request.getParameter("client_tel"));
            commande.setClientAdresse(request.getParameter("client_adresse"));
        } else {
            String idTableParam = request.getParameter("id_table");
            if (idTableParam != null && !idTableParam.isEmpty()) {
                commande.setIdTable(Integer.parseInt(idTableParam));
            }
        }

        int idCommande = commandeService.creerCommande(commande);

        if (idCommande > 0) {
            if (idPlats != null && idPlats.length > 0) {
                for (int i = 0; i < idPlats.length; i++) {
                    int idP = Integer.parseInt(idPlats[i]);
                    int qte = Integer.parseInt(quantites[i]);
                    String rem = (remarquesList != null && i < remarquesList.length) ? remarquesList[i] : "Standard";
                    Plat p = platService.chercherParId(idP);

                    LigneCommande ligne = new LigneCommande();
                    ligne.setIdCommande(idCommande);
                    ligne.setIdPlat(idP);
                    ligne.setQuantite(qte);
                    ligne.setPrixUnitaire(p != null ? p.getPrix() : 0.0);
                    ligne.setRemarques(rem);
                    commandeService.ajouterLigne(ligne);
                }
            } else {
                String singlePlat = request.getParameter("id_plat");
                if (singlePlat != null && !singlePlat.isEmpty()) {
                    int idP = Integer.parseInt(singlePlat);
                    int qte = Integer.parseInt(request.getParameter("quantite"));
                    String[] opts = request.getParameterValues("options");
                    String note = request.getParameter("note_libre");
                    StringBuilder sb = new StringBuilder();
                    if (opts != null && opts.length > 0) sb.append(String.join(", ", opts));
                    if (note != null && !note.trim().isEmpty()) {
                        if (sb.length() > 0) sb.append(" | ");
                        sb.append(note.trim());
                    }
                    Plat p = platService.chercherParId(idP);
                    LigneCommande ligne = new LigneCommande();
                    ligne.setIdCommande(idCommande);
                    ligne.setIdPlat(idP);
                    ligne.setQuantite(qte);
                    ligne.setPrixUnitaire(p != null ? p.getPrix() : 0.0);
                    ligne.setRemarques(sb.length() > 0 ? sb.toString() : "Standard");
                    commandeService.ajouterLigne(ligne);
                }
            }
        }

        response.sendRedirect(request.getContextPath() + "/commandes?action=details&id=" + idCommande);
    }
}
