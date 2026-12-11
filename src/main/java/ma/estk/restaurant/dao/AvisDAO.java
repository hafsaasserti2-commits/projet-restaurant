package ma.estk.restaurant.dao;

import java.util.List;
import ma.estk.restaurant.model.Avis;

public interface AvisDAO {
    void ajouter(Avis avis);
    void supprimer(int idAvis);
    List<Avis> lister();
    double calculerMoyenne();
}
