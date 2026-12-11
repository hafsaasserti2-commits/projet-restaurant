package ma.estk.restaurant.service;

import java.util.List;
import ma.estk.restaurant.dao.AvisDAO;
import ma.estk.restaurant.dao.impl.AvisDAOImpl;
import ma.estk.restaurant.model.Avis;

public class AvisService {

    private AvisDAO dao = new AvisDAOImpl();

    public void ajouter(Avis avis) {
        dao.ajouter(avis);
    }

    public void supprimer(int idAvis) {
        dao.supprimer(idAvis);
    }

    public List<Avis> lister() {
        return dao.lister();
    }

    public double calculerMoyenne() {
        return dao.calculerMoyenne();
    }
}
