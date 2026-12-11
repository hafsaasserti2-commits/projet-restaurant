
package ma.estk.restaurant.util;

import java.sql.Connection;
import java.sql.SQLException;

public class TestConnection {

    public static void main(String[] args) {

        try (Connection cn = DBConnection.getConnection()) {

            System.out.println("Connexion réussie à MySQL !");
            System.out.println("Base de données : restaurant_db");

        } catch (SQLException e) {

            System.out.println("Erreur de connexion !");
            e.printStackTrace();

        }
    }
}
