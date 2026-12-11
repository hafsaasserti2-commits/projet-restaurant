package ma.estk.restaurant.util;

import ma.estk.restaurant.model.TableRestaurant;
import ma.estk.restaurant.dao.TableRestaurantDAO;
import ma.estk.restaurant.dao.impl.TableRestaurantDAOImpl;

public class TestAjouter {

    public static void main(String[] args) {

        TableRestaurantDAO dao = new TableRestaurantDAOImpl();

        TableRestaurant table = new TableRestaurant();

        table.setNumero(11);
        table.setCapacite(4);
        table.setEtat("libre");

        dao.ajouter(table);

        System.out.println("Table ajoutée avec succès !");
    }
}