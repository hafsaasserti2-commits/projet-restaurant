package ma.estk.restaurant.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import ma.estk.restaurant.dao.AvisDAO;
import ma.estk.restaurant.model.Avis;
import ma.estk.restaurant.util.DBConnection;

public class AvisDAOImpl implements AvisDAO {

    @Override
    public void ajouter(Avis avis) {
        String sql = "INSERT INTO avis (nom_client, note, commentaire) VALUES (?, ?, ?)";
        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setString(1, avis.getNomClient());
            ps.setInt(2, avis.getNote());
            ps.setString(3, avis.getCommentaire());
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void supprimer(int idAvis) {
        String sql = "DELETE FROM avis WHERE id_avis = ?";
        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {
            ps.setInt(1, idAvis);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public List<Avis> lister() {
        List<Avis> liste = new ArrayList<>();
        String sql = "SELECT * FROM avis ORDER BY id_avis DESC";
        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            while (rs.next()) {
                Avis a = new Avis();
                a.setIdAvis(rs.getInt("id_avis"));
                a.setNomClient(rs.getString("nom_client"));
                a.setNote(rs.getInt("note"));
                a.setCommentaire(rs.getString("commentaire"));
                a.setDateAvis(rs.getTimestamp("date_avis"));
                liste.add(a);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return liste;
    }

    @Override
    public double calculerMoyenne() {
        String sql = "SELECT AVG(note) AS moyenne FROM avis";
        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {
            if (rs.next()) {
                return Math.round(rs.getDouble("moyenne") * 10.0) / 10.0;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }
}
