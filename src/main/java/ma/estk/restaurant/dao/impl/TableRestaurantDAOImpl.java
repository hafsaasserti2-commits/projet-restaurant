package ma.estk.restaurant.dao.impl;
import java.util.List;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import ma.estk.restaurant.util.DBConnection;
import ma.estk.restaurant.dao.TableRestaurantDAO;
import ma.estk.restaurant.model.TableRestaurant;
import java.sql.ResultSet;
import java.util.ArrayList;

public class TableRestaurantDAOImpl implements TableRestaurantDAO {

	@Override
	public void ajouter(TableRestaurant table) {
		String sql = "INSERT INTO table_restaurant (numero, capacite, etat) VALUES (?, ?, ?)";

	    try (Connection cn = DBConnection.getConnection();
	         PreparedStatement ps = cn.prepareStatement(sql)) {

	        ps.setInt(1, table.getNumero());
	        ps.setInt(2, table.getCapacite());
	        ps.setString(3, table.getEtat());

	        ps.executeUpdate();

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
		
	}

	@Override
	public void modifier(TableRestaurant table) {

	    String sql = "UPDATE table_restaurant SET numero = ?, capacite = ?, etat = ? WHERE id_table = ?";

	    try (Connection cn = DBConnection.getConnection();
	         PreparedStatement ps = cn.prepareStatement(sql)) {

	        ps.setInt(1, table.getNumero());
	        ps.setInt(2, table.getCapacite());
	        ps.setString(3, table.getEtat());
	        ps.setInt(4, table.getIdTable());

	        int lignes = ps.executeUpdate();

	        if (lignes > 0) {
	            System.out.println("Modification réussie !");
	        } else {
	            System.out.println("Aucune table trouvée avec cet ID !");
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	}
	@Override
	public void supprimer(int id) {

	    String sql = "DELETE FROM table_restaurant WHERE id_table = ?";

	    try (Connection cn = DBConnection.getConnection();
	         PreparedStatement ps = cn.prepareStatement(sql)) {

	        ps.setInt(1, id);

	        int lignes = ps.executeUpdate();

	        if (lignes > 0) {
	            System.out.println("Suppression réussie !");
	        } else {
	            System.out.println("Aucune table trouvée avec cet ID !");
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }
	}

	
	@Override
	public TableRestaurant chercherParId(int id) {
	    String sql = "SELECT * FROM table_restaurant WHERE id_table = ?";

	    try (Connection cn = DBConnection.getConnection();
	         PreparedStatement ps = cn.prepareStatement(sql)) {

	        ps.setInt(1, id);

	        ResultSet rs = ps.executeQuery();

	        if (rs.next()) {
	            TableRestaurant table = new TableRestaurant();

	            table.setIdTable(rs.getInt("id_table"));
	            table.setNumero(rs.getInt("numero"));
	            table.setCapacite(rs.getInt("capacite"));
	            table.setEtat(rs.getString("etat"));

	            return table;
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return null;
	}

	@Override
	public List<TableRestaurant> lister() {
	    List<TableRestaurant> tables = new ArrayList<>();

	    String sql = "SELECT * FROM table_restaurant";

	    try (Connection cn = DBConnection.getConnection();
	         PreparedStatement ps = cn.prepareStatement(sql);
	         ResultSet rs = ps.executeQuery()) {

	        while (rs.next()) {
	            TableRestaurant table = new TableRestaurant();

	            table.setIdTable(rs.getInt("id_table"));
	            table.setNumero(rs.getInt("numero"));
	            table.setCapacite(rs.getInt("capacite"));
	            table.setEtat(rs.getString("etat"));

	            tables.add(table);
	        }

	    } catch (SQLException e) {
	        e.printStackTrace();
	    }

	    return tables;
	}

}