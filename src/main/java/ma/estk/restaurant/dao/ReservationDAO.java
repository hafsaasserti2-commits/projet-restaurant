package ma.estk.restaurant.dao;

import java.util.List;
import ma.estk.restaurant.model.Reservation;

public interface ReservationDAO {
    void ajouter(Reservation r);
    void modifierStatut(int idReservation, String statut);
    void supprimer(int idReservation);
    List<Reservation> lister();
}
