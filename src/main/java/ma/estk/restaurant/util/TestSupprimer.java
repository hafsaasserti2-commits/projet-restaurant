package ma.estk.restaurant.util;

import ma.estk.restaurant.dao.TableRestaurantDAO;
import ma.estk.restaurant.dao.impl.TableRestaurantDAOImpl;

public class TestSupprimer {
    public static void main(String[] args) {
        TableRestaurantDAO dao = new TableRestaurantDAOImpl();

        dao.supprimer(212);
    }
}