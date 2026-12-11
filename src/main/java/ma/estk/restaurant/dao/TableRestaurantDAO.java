package ma.estk.restaurant.dao;
import java.util.List;

import ma.estk.restaurant.model.TableRestaurant;

public interface TableRestaurantDAO {

    void ajouter(TableRestaurant table);

    void modifier(TableRestaurant table);

    void supprimer(int id);

    TableRestaurant chercherParId(int id);

    List<TableRestaurant> lister();
}
