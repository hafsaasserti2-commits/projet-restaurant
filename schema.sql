CREATE DATABASE IF NOT EXISTS restaurant_db;
USE restaurant_db;
USE restaurant_db;
SELECT DATABASE();
USE restaurant_db;

DROP TABLE IF EXISTS ligne_commande;
DROP TABLE IF EXISTS commande;
DROP TABLE IF EXISTS plat;
DROP TABLE IF EXISTS table_restaurant;
DROP TABLE IF EXISTS utilisateur;
CREATE TABLE table_restaurant (
    id_table INT AUTO_INCREMENT PRIMARY KEY,
    numero INT NOT NULL UNIQUE,
    capacite INT NOT NULL,
    etat VARCHAR(20) NOT NULL DEFAULT 'LIBRE'
);
SHOW TABLES;
DESCRIBE table_restaurant;
CREATE TABLE plat (
    id_plat INT AUTO_INCREMENT PRIMARY KEY,
    nom VARCHAR(100) NOT NULL,
    description VARCHAR(255),
    prix DECIMAL(10,2) NOT NULL,
    categorie VARCHAR(50) NOT NULL,
    disponible BOOLEAN NOT NULL DEFAULT TRUE
);
SHOW TABLES;
CREATE TABLE commande (
    id_commande INT AUTO_INCREMENT PRIMARY KEY,
    date_commande DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    statut VARCHAR(30) NOT NULL DEFAULT 'EN_ATTENTE',
    total DECIMAL(10,2) NOT NULL DEFAULT 0.00,
    id_table INT NOT NULL,

    CONSTRAINT fk_commande_table
    FOREIGN KEY (id_table)
    REFERENCES table_restaurant(id_table)
);
SHOW TABLES;
CREATE TABLE ligne_commande (

    id_ligne INT AUTO_INCREMENT PRIMARY KEY,
    id_commande INT NOT NULL,
    id_plat INT NOT NULL,
    quantite INT NOT NULL,
    prix_unitaire DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_ligne_commande
    FOREIGN KEY (id_commande)
    REFERENCES commande(id_commande),

    CONSTRAINT fk_ligne_plat
    FOREIGN KEY (id_plat)
    REFERENCES plat(id_plat),

    CONSTRAINT chk_quantite
    CHECK (quantite > 0)
);
SHOW TABLES;
CREATE TABLE utilisateur (
    id_utilisateur INT AUTO_INCREMENT PRIMARY KEY,
    nom_utilisateur VARCHAR(50) NOT NULL UNIQUE,
    mot_de_passe_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL
);
USE restaurant_db;
ALTER TABLE plat ADD COLUMN image VARCHAR(255);

SHOW TABLES;
USE restaurant_db;
SET SQL_SAFE_UPDATES = 0;
DELETE FROM ligne_commande;
DELETE FROM commande;
DELETE FROM plat;

INSERT INTO plat (nom, description, prix, categorie, disponible, image) VALUES
-- Entrées (3 choix)
('Pastilla au poulet', 'Pastilla traditionnelle marocaine au poulet et amandes', 55.00, 'Entrée', true, 'pastilla.jpg'),
('Harira', 'Soupe traditionnelle marocaine riche aux légumes secs et épices', 25.00, 'Entrée', true, 'harira.jpg'),
('Salade composée', 'Assortiment frais de légumes de saison, riz, thon et œufs', 35.00, 'Entrée', true, 'salade.jpg'),

-- Plats (8 choix)
('Couscous aux sept légumes', 'Semoule fine accompagnée de viande tendre et sept légumes', 80.00, 'Plat principal', true, 'couscous.jpg'),
('Tajine d''agneau aux pruneaux', 'Tajine mijoté à l''agneau, pruneaux caramélisés et amandes grillées', 85.00, 'Plat principal', true, 'tajine_agneau.jpg'),
('Poulet rôti aux amandes', 'Poulet fermier doré aux citrons confits, olives et amandes', 70.00, 'Plat principal', true, 'poulet_roti.jpg'),
('Spaghetti bolognaise', 'Pâtes italiennes à la sauce tomate maison et viande hachée', 45.00, 'Plat principal', true, 'spaghetti.jpg'),
('Gratin dauphinois', 'Pommes de terre fondantes gratinées à la crème et au fromage', 40.00, 'Plat principal', true, 'gratin.jpg'),
('Pizza pepperoni', 'Pâte fine croustillante, sauce tomate, mozzarella et pepperoni', 50.00, 'Plat principal', true, 'pizza.jpg'),
('Poisson grillé', 'Poisson frais du jour grillé aux herbes et citron', 90.00, 'Plat principal', true, 'poisson.jpg'),
('Brochettes de bœuf', 'Brochettes de bœuf marinées grillées avec poivrons et oignons', 75.00, 'Plat principal', true, 'brochettes.jpg'),

-- Snacks (6 choix)
('Tacos au fromage', 'Galette grillée garnie de viande, frites et sauce fromagère', 35.00, 'Snack', true, 'tacos.jpg'),
('Sandwich shawarma', 'Pain wrap garni d''émincé de viande marinée et sauce maison', 30.00, 'Snack', true, 'shawarma.jpg'),
('Club sandwich', 'Pain de mie grillé, poulet, fromage, salade, tomates et frites', 40.00, 'Snack', true, 'club_sandwich.jpg'),
('Sandwich légumes', 'Pain grillé garni de légumes frais croquants et fromage', 25.00, 'Snack', true, 'sandwich_legumes.jpg'),
('Burger double cheese & frites', 'Double steak haché, cheddar fondant et frites maison', 55.00, 'Snack', true, 'burger.jpg'),
('Msemen au miel', 'Crêpe feuilletée marocaine servie chaude avec du miel pur', 15.00, 'Snack', true, 'msemen.jpg'),

-- Desserts (5 choix)
('Red velvet aux fraises', 'Gâteau moelleux velours rouge, crème légère et fraises fraîches', 35.00, 'Dessert', true, 'red_velvet.jpg'),
('Crêpes au chocolat', 'Crêpes fines nappées de chocolat fondant', 25.00, 'Dessert', true, 'crepes.jpg'),
('Seffa sucrée', 'Vermicelles vapeur sucrés à la cannelle, raisins secs et amandes', 30.00, 'Dessert', true, 'seffa.jpg'),
('Beignets sucrés', 'Beignets dorés et moelleux saupoudrés de sucre', 15.00, 'Dessert', true, 'beignets.jpg'),
('Muffins', 'Muffins moelleux faits maison', 12.00, 'Dessert', true, 'muffins.jpg'),

-- Boissons (8 choix)
('Thé à la menthe', 'Thé vert marocain infusé à la menthe fraîche', 10.00, 'Boisson', true, 'the_menthe.jpg'),
('Jus d''orange frais', 'Oranges pressées minute', 15.00, 'Boisson', true, 'jus_orange.jpg'),
('Jus de mangue', 'Jus onctueux de mangue fraîche', 20.00, 'Boisson', true, 'jus_mangue.jpg'),
('Jus d''avocat', 'Smoothie crémeux d''avocat frais', 20.00, 'Boisson', true, 'jus_avocat.jpg'),
('Limonade à la menthe', 'Citronnade fraîche glacée à la menthe', 15.00, 'Boisson', true, 'limonade.jpg'),
('Boisson pomme pétillante', 'Boisson rafraîchissante pétillante à la pomme', 18.00, 'Boisson', true, 'boisson_pomme.jpg'),
('Café', 'Café expresso aromatique', 12.00, 'Boisson', true, 'cafe.jpg'),
('Eau minérale', 'Bouteille d''eau minérale fraîche', 5.00, 'Boisson', true, 'eau.jpg');
USE restaurant_db;
SELECT * FROM utilisateur;
INSERT INTO utilisateur (nom_utilisateur, mot_de_passe_hash, role) VALUES ('admin', '1234', 'ADMIN');
USE restaurant_db;
ALTER TABLE ligne_commande ADD COLUMN remarques VARCHAR(255);
USE restaurant_db;
ALTER TABLE commande MODIFY id_table INT NULL, ADD COLUMN type_commande VARCHAR(30) DEFAULT 'LIVRAISON', ADD COLUMN client_nom VARCHAR(100), ADD COLUMN client_tel VARCHAR(30), ADD COLUMN client_adresse VARCHAR(255);
ALTER TABLE ligne_commande ADD COLUMN remarques VARCHAR(255);

USE restaurant_db;

CREATE TABLE avis (
    id_avis INT AUTO_INCREMENT PRIMARY KEY,
    nom_client VARCHAR(100) NOT NULL,
    note INT NOT NULL CHECK (note BETWEEN 1 AND 5),
    commentaire TEXT,
    date_avis TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO avis (nom_client, note, commentaire) VALUES
('Salma Benali', 5, 'Service rapide et tajine délicieux, je recommande vivement !'),
('Youssef Amrani', 4, 'Très bon accueil et pizzas bien garnies.');
CREATE TABLE IF NOT EXISTS avis (
    id_avis INT AUTO_INCREMENT PRIMARY KEY,
    nom_client VARCHAR(100) NOT NULL,
    note INT NOT NULL,
    commentaire TEXT,
    date_avis TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
USE restaurant_db;

CREATE TABLE IF NOT EXISTS reservation (
    id_reservation INT AUTO_INCREMENT PRIMARY KEY,
    nom_client VARCHAR(100) NOT NULL,
    telephone VARCHAR(30) NOT NULL,
    date_reservation VARCHAR(20) NOT NULL,
    heure_reservation VARCHAR(10) NOT NULL,
    nb_personnes INT NOT NULL,
    statut VARCHAR(30) DEFAULT 'EN_ATTENTE'
);

INSERT INTO avis (nom_client, note, commentaire) VALUES
('Salma Benali', 5, 'Service rapide et tajine délicieux, je recommande vivement !'),
('Youssef Amrani', 4, 'Très bon accueil et pizzas bien garnies.');
INSERT INTO avis (nom_client, note, commentaire) VALUES ('Salma Benali', 5, 'Service rapide et tajine delicieux !'), ('Youssef Amrani', 4, 'Tres bon accueil et pizzas bien garnies.');

