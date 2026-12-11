package ma.estk.restaurant.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

import ma.estk.restaurant.dao.UtilisateurDAO;
import ma.estk.restaurant.model.Utilisateur;
import ma.estk.restaurant.util.DBConnection;

public class UtilisateurDAOImpl implements UtilisateurDAO {

    @Override
    public void ajouter(Utilisateur utilisateur) {
        String sql = "INSERT INTO utilisateur (nom_utilisateur, mot_de_passe_hash, role) VALUES (?, ?, ?)";

        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, utilisateur.getNomUtilisateur());
            ps.setString(2, utilisateur.getMotDePasseHash());
            ps.setString(3, utilisateur.getRole());

            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void modifier(Utilisateur utilisateur) {
        String sql = "UPDATE utilisateur SET nom_utilisateur = ?, mot_de_passe_hash = ?, role = ? WHERE id_utilisateur = ?";

        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, utilisateur.getNomUtilisateur());
            ps.setString(2, utilisateur.getMotDePasseHash());
            ps.setString(3, utilisateur.getRole());
            ps.setInt(4, utilisateur.getIdUtilisateur());

            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void supprimer(int id) {
        String sql = "DELETE FROM utilisateur WHERE id_utilisateur = ?";

        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public Utilisateur chercherParId(int id) {
        String sql = "SELECT * FROM utilisateur WHERE id_utilisateur = ?";

        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Utilisateur u = new Utilisateur();
                u.setIdUtilisateur(rs.getInt("id_utilisateur"));
                u.setNomUtilisateur(rs.getString("nom_utilisateur"));
                u.setMotDePasseHash(rs.getString("mot_de_passe_hash"));
                u.setRole(rs.getString("role"));
                return u;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }

    @Override
    public List<Utilisateur> lister() {
        List<Utilisateur> utilisateurs = new ArrayList<>();
        String sql = "SELECT * FROM utilisateur";

        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Utilisateur u = new Utilisateur();
                u.setIdUtilisateur(rs.getInt("id_utilisateur"));
                u.setNomUtilisateur(rs.getString("nom_utilisateur"));
                u.setMotDePasseHash(rs.getString("mot_de_passe_hash"));
                u.setRole(rs.getString("role"));
                utilisateurs.add(u);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return utilisateurs;
    }

    @Override
    public Utilisateur authentifier(String nomUtilisateur, String motDePasse) {
        String sql = "SELECT * FROM utilisateur WHERE nom_utilisateur = ? AND mot_de_passe_hash = ?";

        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, nomUtilisateur);
            ps.setString(2, motDePasse);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Utilisateur u = new Utilisateur();
                u.setIdUtilisateur(rs.getInt("id_utilisateur"));
                u.setNomUtilisateur(rs.getString("nom_utilisateur"));
                u.setMotDePasseHash(rs.getString("mot_de_passe_hash"));
                u.setRole(rs.getString("role"));
                return u;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }
}
