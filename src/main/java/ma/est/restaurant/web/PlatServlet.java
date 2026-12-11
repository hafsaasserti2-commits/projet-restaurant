package ma.est.restaurant.web;

import java.io.File;
import java.io.IOException;
import java.nio.file.Files;
import java.nio.file.Paths;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import jakarta.servlet.http.Part;
import ma.estk.restaurant.model.Plat;
import ma.estk.restaurant.model.Utilisateur;
import ma.estk.restaurant.service.PlatService;

@WebServlet("/plats")
@MultipartConfig
public class PlatServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private static final String DOSSIER_IMAGES = "C:/dhf_images";

    private PlatService platService;

    @Override
    public void init() throws ServletException {
        platService = new PlatService();
        File dir = new File(DOSSIER_IMAGES);
        if (!dir.exists()) {
            dir.mkdirs();
        }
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

        if ("photo".equals(action)) {
            String name = request.getParameter("name");
            if (name != null && !name.isEmpty()) {
                File imgFile = new File(DOSSIER_IMAGES, new File(name).getName());
                if (imgFile.exists()) {
                    String mime = getServletContext().getMimeType(imgFile.getName());
                    response.setContentType(mime != null ? mime : "image/jpeg");
                    Files.copy(imgFile.toPath(), response.getOutputStream());
                    return;
                }
            }
            response.sendRedirect(request.getContextPath() + "/images/logo.png");
            return;
        }

        if ("new".equals(action) || "edit".equals(action) || "delete".equals(action)) {
            if (!estAdmin(request)) {
                response.sendRedirect(request.getContextPath() + "/login");
                return;
            }
        }

        if ("new".equals(action)) {
            request.getRequestDispatcher("/WEB-INF/jsp/formPlat.jsp").forward(request, response);
            return;
        }

        if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Plat plat = platService.chercherParId(id);
            request.setAttribute("plat", plat);
            request.getRequestDispatcher("/WEB-INF/jsp/formPlat.jsp").forward(request, response);
            return;
        }

        if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            platService.supprimer(id);
            response.sendRedirect(request.getContextPath() + "/plats");
            return;
        }

        List<Plat> plats = platService.lister();
        request.setAttribute("plats", plats);
        request.getRequestDispatcher("/WEB-INF/jsp/plats.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!estAdmin(request)) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        request.setCharacterEncoding("UTF-8");

        String idParam = request.getParameter("idPlat");
        String nom = request.getParameter("nom");
        String description = request.getParameter("description");
        String prixParam = request.getParameter("prix");
        double prix = (prixParam != null && !prixParam.isEmpty()) ? Double.parseDouble(prixParam) : 0.0;
        String categorie = request.getParameter("categorie");
        boolean disponible = Boolean.parseBoolean(request.getParameter("disponible"));

        String nomImage = request.getParameter("ancienneImage");
        Part filePart = request.getPart("imageFile");

        if (filePart != null && filePart.getSize() > 0) {
            String originalName = Paths.get(filePart.getSubmittedFileName()).getFileName().toString();
            nomImage = System.currentTimeMillis() + "_" + originalName;
            filePart.write(DOSSIER_IMAGES + File.separator + nomImage);
        }

        Plat plat = new Plat();
        plat.setNom(nom);
        plat.setDescription(description);
        plat.setPrix(prix);
        plat.setCategorie(categorie);
        plat.setDisponible(disponible);
        plat.setImage(nomImage);

        if (idParam == null || idParam.isEmpty()) {
            platService.ajouter(plat);
        } else {
            plat.setIdPlat(Integer.parseInt(idParam));
            platService.modifier(plat);
        }

        response.sendRedirect(request.getContextPath() + "/plats");
    }
}
