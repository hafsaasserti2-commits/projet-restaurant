
package ma.estk.restaurant.dao;

import java.util.List;
import ma.estk.restaurant.model.Plat;

public interface PlatDAO {

    void ajouter(Plat plat);

    void modifier(Plat plat);

    void supprimer(int id);

    Plat chercherParId(int id);

    List<Plat> lister();
}
