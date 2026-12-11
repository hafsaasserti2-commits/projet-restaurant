package ma.estk.restaurant.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import ma.estk.restaurant.dao.ReservationDAO;
import ma.estk.restaurant.model.Reservation;
import ma.estk.restaurant.util.DBConnection;

public class ReservationDAOImpl implements ReservationDAO {

    @Override
    public void ajouter(Reservation r) {
        String sql = "INSERT INTO reservation (nom_client, telephone, date_reservation, heure_reservation, nb_personnes, statut) VALUES (?, ?, ?, ?, ?, ?)";
        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, r.getNomClient());
            ps.setString(2, r.getTelephone());
            ps.setString(3, r.getDateReservation());
            ps.setString(4, r.getHeureReservation());
            ps.setInt(5, r.getNbPersonnes());
            ps.setString(6, "EN_ATTENTE");
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void modifierStatut(int idReservation, String statut) {
        String sql = "UPDATE reservation SET statut = ? WHERE id_reservation = ?";
        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, statut);
            ps.setInt(2, idReservation);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void supprimer(int idReservation) {
        String sql = "DELETE FROM reservation WHERE id_reservation = ?";
        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, idReservation);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<Reservation> lister() {
        List<Reservation> liste = new ArrayList<>();
        String sql = "SELECT * FROM reservation ORDER BY id_reservation DESC";
        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Reservation r = new Reservation();
                r.setIdReservation(rs.getInt("id_reservation"));
                r.setNomClient(rs.getString("nom_client"));
                r.setTelephone(rs.getString("telephone"));
                r.setDateReservation(rs.getString("date_reservation"));
                r.setHeureReservation(rs.getString("heure_reservation"));
                r.setNbPersonnes(rs.getInt("nb_personnes"));
                r.setStatut(rs.getString("statut"));
                liste.add(r);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return liste;
    }
}
