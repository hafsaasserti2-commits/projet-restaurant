package ma.estk.restaurant.dao;

import java.util.List;
import ma.estk.restaurant.model.Utilisateur;

public interface UtilisateurDAO {

    void ajouter(Utilisateur utilisateur);

    void modifier(Utilisateur utilisateur);

    void supprimer(int id);

    Utilisateur chercherParId(int id);

    List<Utilisateur> lister();

    Utilisateur authentifier(String nomUtilisateur, String motDePasse);
}
