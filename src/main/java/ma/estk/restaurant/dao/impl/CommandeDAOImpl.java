package ma.estk.restaurant.dao.impl;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.sql.Types;
import java.util.ArrayList;
import java.util.List;

import ma.estk.restaurant.dao.CommandeDAO;
import ma.estk.restaurant.model.Commande;
import ma.estk.restaurant.model.LigneCommande;
import ma.estk.restaurant.util.DBConnection;

public class CommandeDAOImpl implements CommandeDAO {

    @Override
    public int creerCommande(Commande commande) {
        String sql = "INSERT INTO commande (statut, total, id_table, type_commande, client_nom, client_tel, client_adresse) VALUES (?, ?, ?, ?, ?, ?, ?)";
        int idGenere = -1;

        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setString(1, commande.getStatut());
            ps.setDouble(2, commande.getTotal());
            if (commande.getIdTable() != null) {
                ps.setInt(3, commande.getIdTable());
            } else {
                ps.setNull(3, Types.INTEGER);
            }
            ps.setString(4, commande.getTypeCommande());
            ps.setString(5, commande.getClientNom());
            ps.setString(6, commande.getClientTel());
            ps.setString(7, commande.getClientAdresse());
            ps.executeUpdate();

            ResultSet rs = ps.getGeneratedKeys();
            if (rs.next()) {
                idGenere = rs.getInt(1);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return idGenere;
    }

    @Override
    public void ajouterLigne(LigneCommande ligne) {
        String sql = "INSERT INTO ligne_commande (id_commande, id_plat, quantite, prix_unitaire, remarques) VALUES (?, ?, ?, ?, ?)";

        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, ligne.getIdCommande());
            ps.setInt(2, ligne.getIdPlat());
            ps.setInt(3, ligne.getQuantite());
            ps.setDouble(4, ligne.getPrixUnitaire());
            ps.setString(5, ligne.getRemarques());
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void modifierStatut(int idCommande, String statut) {
        String sql = "UPDATE commande SET statut = ? WHERE id_commande = ?";

        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setString(1, statut);
            ps.setInt(2, idCommande);
            ps.executeUpdate();

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public void supprimer(int idCommande) {
        String sqlLignes = "DELETE FROM ligne_commande WHERE id_commande = ?";
        String sqlCmd = "DELETE FROM commande WHERE id_commande = ?";

        try (Connection cn = DBConnection.getConnection()) {
            try (PreparedStatement ps1 = cn.prepareStatement(sqlLignes)) {
                ps1.setInt(1, idCommande);
                ps1.executeUpdate();
            }
            try (PreparedStatement ps2 = cn.prepareStatement(sqlCmd)) {
                ps2.setInt(1, idCommande);
                ps2.executeUpdate();
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    @Override
    public Commande chercherParId(int idCommande) {
        String sql = "SELECT c.*, t.numero AS numero_table " +
                     "FROM commande c " +
                     "LEFT JOIN table_restaurant t ON c.id_table = t.id_table " +
                     "WHERE c.id_commande = ?";

        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, idCommande);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Commande c = new Commande();
                c.setIdCommande(rs.getInt("id_commande"));
                c.setDateCommande(rs.getTimestamp("date_commande"));
                c.setStatut(rs.getString("statut"));
                c.setTotal(rs.getDouble("total"));
                int idT = rs.getInt("id_table");
                c.setIdTable(rs.wasNull() ? null : idT);
                c.setNumeroTable(rs.getInt("numero_table"));
                c.setTypeCommande(rs.getString("type_commande"));
                c.setClientNom(rs.getString("client_nom"));
                c.setClientTel(rs.getString("client_tel"));
                c.setClientAdresse(rs.getString("client_adresse"));
                return c;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    @Override
    public List<Commande> lister() {
        List<Commande> commandes = new ArrayList<>();
        String sql = "SELECT c.*, t.numero AS numero_table " +
                     "FROM commande c " +
                     "LEFT JOIN table_restaurant t ON c.id_table = t.id_table " +
                     "ORDER BY c.id_commande DESC";

        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Commande c = new Commande();
                c.setIdCommande(rs.getInt("id_commande"));
                c.setDateCommande(rs.getTimestamp("date_commande"));
                c.setStatut(rs.getString("statut"));
                c.setTotal(rs.getDouble("total"));
                int idT = rs.getInt("id_table");
                c.setIdTable(rs.wasNull() ? null : idT);
                c.setNumeroTable(rs.getInt("numero_table"));
                c.setTypeCommande(rs.getString("type_commande"));
                c.setClientNom(rs.getString("client_nom"));
                c.setClientTel(rs.getString("client_tel"));
                c.setClientAdresse(rs.getString("client_adresse"));
                commandes.add(c);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return commandes;
    }

    @Override
    public List<LigneCommande> listerLignesParCommande(int idCommande) {
        List<LigneCommande> lignes = new ArrayList<>();
        String sql = "SELECT l.*, p.nom AS nom_plat " +
                     "FROM ligne_commande l " +
                     "JOIN plat p ON l.id_plat = p.id_plat " +
                     "WHERE l.id_commande = ?";

        try (Connection cn = DBConnection.getConnection();
             PreparedStatement ps = cn.prepareStatement(sql)) {

            ps.setInt(1, idCommande);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                LigneCommande l = new LigneCommande();
                l.setIdLigne(rs.getInt("id_ligne"));
                l.setIdCommande(rs.getInt("id_commande"));
                l.setIdPlat(rs.getInt("id_plat"));
                l.setNomPlat(rs.getString("nom_plat"));
                l.setQuantite(rs.getInt("quantite"));
                l.setPrixUnitaire(rs.getDouble("prix_unitaire"));
                l.setRemarques(rs.getString("remarques"));
                lignes.add(l);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lignes;
    }
}
