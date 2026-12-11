package ma.estk.restaurant.service;

import java.util.List;
import ma.estk.restaurant.dao.ReservationDAO;
import ma.estk.restaurant.dao.impl.ReservationDAOImpl;
import ma.estk.restaurant.model.Reservation;

public class ReservationService {

    private ReservationDAO dao = new ReservationDAOImpl();

    public void ajouter(Reservation r) {
        dao.ajouter(r);
    }

    public void modifierStatut(int idReservation, String statut) {
        dao.modifierStatut(idReservation, statut);
    }

    public void supprimer(int idReservation) {
        dao.supprimer(idReservation);
    }

    public List<Reservation> lister() {
        return dao.lister();
    }
}
