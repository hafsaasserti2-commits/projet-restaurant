USE restaurant_db;
INSERT INTO table_restaurant
(numero, capacite, etat)
VALUES
(1, 2, 'LIBRE'),
(2, 4, 'LIBRE'),
(3, 4, 'OCCUPEE'),
(4, 6, 'LIBRE'),
(5, 2, 'OCCUPEE'),
(6, 4, 'LIBRE'),
(7, 8, 'LIBRE'),
(8, 2, 'LIBRE'),
(9, 6, 'OCCUPEE'),
(10, 4, 'LIBRE');
SELECT * FROM table_restaurant;
USE restaurant_db;

DELETE FROM table_restaurant;

INSERT INTO table_restaurant (numero, capacite, etat)
VALUES
(1, 2, 'LIBRE'),
(2, 4, 'LIBRE'),
(3, 6, 'LIBRE'),
(4, 6, 'LIBRE'),
(5, 2, 'OCCUPEE'),
(6, 4, 'LIBRE'),
(7, 8, 'LIBRE'),
(8, 2, 'LIBRE'),
(9, 6, 'OCCUPEE'),
(10, 4, 'LIBRE');
SELECT * FROM table_restaurant;
USE restaurant_db;
SELECT * FROM table_restaurant;
INSERT INTO plat
(nom, description, prix, categorie, disponible)
VALUES
('Pizza Margherita', 'Pizza au fromage et tomate', 55.00, 'PIZZA', TRUE),
('Pizza Poulet', 'Pizza au poulet', 65.00, 'PIZZA', TRUE),
('Tacos', 'Tacos au poulet', 40.00, 'FAST_FOOD', TRUE),
('Burger', 'Burger avec fromage', 45.00, 'FAST_FOOD', TRUE),
('Salade', 'Salade fraiche', 30.00, 'ENTREE', TRUE),
('Pates', 'Pates a la sauce tomate', 50.00, 'PLAT', TRUE),
('Couscous', 'Couscous marocain', 60.00, 'PLAT', TRUE),
('Jus Orange', 'Jus orange naturel', 15.00, 'BOISSON', TRUE),
('Eau', 'Bouteille eau', 8.00, 'BOISSON', TRUE),
('Cafe', 'Cafe noir', 12.00, 'BOISSON', TRUE);
SELECT * FROM plat;
USE restaurant_db;

INSERT INTO commande (id_table)
VALUES
(1),
(2),
(3),
(4),
(5);
SELECT * FROM commande;
SELECT * FROM commande;
SELECT * FROM plat;
USE restaurant_db;

INSERT INTO ligne_commande
(id_commande, id_plat, quantite, prix_unitaire)
VALUES
(1, 1, 2, 55.00),
(1, 8, 2, 15.00),
(2, 3, 1, 40.00),
(2, 9, 2, 8.00),
(3, 4, 2, 45.00),
(3, 10, 2, 12.00),
(4, 7, 1, 60.00),
(5, 5, 2, 30.00);
SELECT * FROM ligne_commande;
USE restaurant_db;
INSERT INTO utilisateur
(nom_utilisateur, mot_de_passe_hash, role)
VALUES
('admin', SHA2('Admin@123', 256), 'ADMIN'),
('serveur1', SHA2('Serveur@123', 256), 'SERVEUR');

USE restaurant_db;
SELECT COUNT(*) FROM table_restaurant;
SELECT COUNT(*) FROM plat;
SELECT COUNT(*) FROM commande;
SELECT COUNT(*) FROM ligne_commande;
SELECT COUNT(*) FROM utilisateur;
SELECT 'table_restaurant' AS table_name, COUNT(*) AS total FROM table_restaurant
UNION ALL
SELECT 'plat', COUNT(*) FROM plat
UNION ALL
SELECT 'commande', COUNT(*) FROM commande
UNION ALL
SELECT 'ligne_commande', COUNT(*) FROM ligne_commande
UNION ALL
SELECT 'utilisateur', COUNT(*) FROM utilisateur;
USE restaurant_db;

INSERT INTO ligne_commande
(id_commande, id_plat, quantite, prix_unitaire)
VALUES
(1, 6, 1, 50.00),
(2, 7, 1, 60.00);
SELECT COUNT(*) FROM ligne_commande;