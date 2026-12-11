package ma.estk.restaurant.service;

import java.util.List;
import ma.estk.restaurant.dao.PlatDAO;
import ma.estk.restaurant.dao.impl.PlatDAOImpl;
import ma.estk.restaurant.model.Plat;

public class PlatService {

    private PlatDAO dao = new PlatDAOImpl();

    public List<Plat> lister() {
        return dao.lister();
    }

    public Plat chercherParId(int id) {
        return dao.chercherParId(id);
    }

    public void ajouter(Plat plat) {
        dao.ajouter(plat);
    }

    public void modifier(Plat plat) {
        dao.modifier(plat);
    }

    public void supprimer(int id) {
        dao.supprimer(id);
    }
}
