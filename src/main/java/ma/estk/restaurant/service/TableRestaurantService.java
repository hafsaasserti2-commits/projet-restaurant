package ma.estk.restaurant.service;

import java.util.List;
import ma.estk.restaurant.dao.TableRestaurantDAO;
import ma.estk.restaurant.dao.impl.TableRestaurantDAOImpl;
import ma.estk.restaurant.model.TableRestaurant;

public class TableRestaurantService {

    private TableRestaurantDAO dao = new TableRestaurantDAOImpl();

    public List<TableRestaurant> lister() {
        return dao.lister();
    }

    public TableRestaurant chercherParId(int id) {
        return dao.chercherParId(id);
    }

    public void ajouter(TableRestaurant table) {
        dao.ajouter(table);
    }

    public void modifier(TableRestaurant table) {
        dao.modifier(table);
    }

    public void supprimer(int id) {
        dao.supprimer(id);
    }
}
