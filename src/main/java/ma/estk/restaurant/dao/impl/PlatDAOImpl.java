package ma.estk.restaurant.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import ma.estk.restaurant.dao.PlatDAO;
import ma.estk.restaurant.model.Plat;
import ma.estk.restaurant.util.DBConnection;

public class PlatDAOImpl implements PlatDAO {

    @Override
    public void ajouter(Plat plat) {
        String sql = "INSERT INTO plat (nom, description, prix, categorie, disponible, image) VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, plat.getNom());
            ps.setString(2, plat.getDescription());
            ps.setDouble(3, plat.getPrix());
            ps.setString(4, plat.getCategorie());
            ps.setBoolean(5, plat.isDisponible());
            ps.setString(6, plat.getImage());

            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void modifier(Plat plat) {
        String sql = "UPDATE plat SET nom = ?, description = ?, prix = ?, categorie = ?, disponible = ?, image = ? WHERE id_plat = ?";

        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, plat.getNom());
            ps.setString(2, plat.getDescription());
            ps.setDouble(3, plat.getPrix());
            ps.setString(4, plat.getCategorie());
            ps.setBoolean(5, plat.isDisponible());
            ps.setString(6, plat.getImage());
            ps.setInt(7, plat.getIdPlat());

            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void supprimer(int id) {
        String sql = "DELETE FROM plat WHERE id_plat = ?";

        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public Plat chercherParId(int id) {
        String sql = "SELECT * FROM plat WHERE id_plat = ?";

        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Plat plat = new Plat();
                plat.setIdPlat(rs.getInt("id_plat"));
                plat.setNom(rs.getString("nom"));
                plat.setDescription(rs.getString("description"));
                plat.setPrix(rs.getDouble("prix"));
                plat.setCategorie(rs.getString("categorie"));
                plat.setDisponible(rs.getBoolean("disponible"));
                plat.setImage(rs.getString("image"));
                return plat;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    @Override
    public List<Plat> lister() {
        List<Plat> plats = new ArrayList<>();
        String sql = "SELECT * FROM plat ORDER BY categorie, id_plat DESC";

        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Plat plat = new Plat();
                plat.setIdPlat(rs.getInt("id_plat"));
                plat.setNom(rs.getString("nom"));
                plat.setDescription(rs.getString("description"));
                plat.setPrix(rs.getDouble("prix"));
                plat.setCategorie(rs.getString("categorie"));
                plat.setDisponible(rs.getBoolean("disponible"));
                plat.setImage(rs.getString("image"));
                plats.add(plat);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return plats;
    }
}
