package ma.estk.restaurant.dao;

import java.util.List;
import ma.estk.restaurant.model.Commande;
import ma.estk.restaurant.model.LigneCommande;

public interface CommandeDAO {
    int creerCommande(Commande commande);
    void ajouterLigne(LigneCommande ligne);
    void supprimer(int idCommande);
    void modifierStatut(int idCommande, String statut);
    Commande chercherParId(int idCommande);
    List<Commande> lister();
    List<LigneCommande> listerLignesParCommande(int idCommande);
}
