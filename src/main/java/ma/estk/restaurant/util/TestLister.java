package ma.estk.restaurant.util;

import java.util.List;

import ma.estk.restaurant.dao.TableRestaurantDAO;
import ma.estk.restaurant.dao.impl.TableRestaurantDAOImpl;
import ma.estk.restaurant.model.TableRestaurant;

public class TestLister {

    public static void main(String[] args) {

        TableRestaurantDAO dao = new TableRestaurantDAOImpl();

        List<TableRestaurant> tables = dao.lister();

        for (TableRestaurant table : tables) {
            System.out.println("--------------------");
            System.out.println("ID : " + table.getIdTable());
            System.out.println("Numero : " + table.getNumero());
            System.out.println("Capacite : " + table.getCapacite());
            System.out.println("Etat : " + table.getEtat());
        }
    }
}