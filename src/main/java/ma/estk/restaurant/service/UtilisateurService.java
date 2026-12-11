package ma.estk.restaurant.service;

import java.util.List;
import ma.estk.restaurant.dao.UtilisateurDAO;
import ma.estk.restaurant.dao.impl.UtilisateurDAOImpl;
import ma.estk.restaurant.model.Utilisateur;

public class UtilisateurService {

    private UtilisateurDAO dao = new UtilisateurDAOImpl();

    public List<Utilisateur> lister() {
        return dao.lister();
    }

    public Utilisateur chercherParId(int id) {
        return dao.chercherParId(id);
    }

    public void ajouter(Utilisateur utilisateur) {
        dao.ajouter(utilisateur);
    }

    public void modifier(Utilisateur utilisateur) {
        dao.modifier(utilisateur);
    }

    public void supprimer(int id) {
        dao.supprimer(id);
    }

    public Utilisateur authentifier(String nomUtilisateur, String motDePasse) {
        return dao.authentifier(nomUtilisateur, motDePasse);
    }
}
