package ma.estk.restaurant.util;

import ma.estk.restaurant.dao.TableRestaurantDAO;
import ma.estk.restaurant.dao.impl.TableRestaurantDAOImpl;
import ma.estk.restaurant.model.TableRestaurant;

public class TestChercherParId {

    public static void main(String[] args) {

        TableRestaurantDAO dao = new TableRestaurantDAOImpl();

        TableRestaurant table = dao.chercherParId(1);

        if (table != null) {
            System.out.println("ID : " + table.getIdTable());
            System.out.println("Numero : " + table.getNumero());
            System.out.println("Capacite : " + table.getCapacite());
            System.out.println("Etat : " + table.getEtat());
        } else {
            System.out.println("Aucune table trouvée !");
        }
    }
}