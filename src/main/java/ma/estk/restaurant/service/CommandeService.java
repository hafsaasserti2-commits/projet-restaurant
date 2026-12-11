package ma.estk.restaurant.service;

import java.util.List;
import ma.estk.restaurant.dao.CommandeDAO;
import ma.estk.restaurant.dao.impl.CommandeDAOImpl;
import ma.estk.restaurant.model.Commande;
import ma.estk.restaurant.model.LigneCommande;

public class CommandeService {

    private CommandeDAO dao = new CommandeDAOImpl();

    public int creerCommande(Commande commande) {
        return dao.creerCommande(commande);
    }

    public void ajouterLigne(LigneCommande ligne) {
        dao.ajouterLigne(ligne);
    }

    public void modifierStatut(int idCommande, String statut) {
        dao.modifierStatut(idCommande, statut);
    }

    public void supprimer(int idCommande) {
        dao.supprimer(idCommande);
    }

    public Commande chercherParId(int idCommande) {
        return dao.chercherParId(idCommande);
    }

    public List<Commande> lister() {
        return dao.lister();
    }

    public List<LigneCommande> listerLignesParCommande(int idCommande) {
        return dao.listerLignesParCommande(idCommande);
    }
}
