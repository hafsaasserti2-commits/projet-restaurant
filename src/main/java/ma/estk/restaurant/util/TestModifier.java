package ma.estk.restaurant.util;

import ma.estk.restaurant.model.TableRestaurant;
import ma.estk.restaurant.dao.TableRestaurantDAO;
import ma.estk.restaurant.dao.impl.TableRestaurantDAOImpl;

public class TestModifier {

    public static void main(String[] args) {

        TableRestaurantDAO dao = new TableRestaurantDAOImpl();

        TableRestaurant table = new TableRestaurant();

        table.setIdTable(212);
        table.setNumero(11);
        table.setCapacite(6);
        table.setEtat("libre");

        dao.modifier(table);

        System.out.println("Modification effectuée !");
    }
}