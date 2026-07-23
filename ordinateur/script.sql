TRUNCATE TABLE ordinateur_etat RESTART IDENTITY CASCADE;
TRUNCATE TABLE ordinateur RESTART IDENTITY CASCADE;
TRUNCATE TABLE modele RESTART IDENTITY CASCADE;
TRUNCATE TABLE marque RESTART IDENTITY CASCADE;
TRUNCATE TABLE etat RESTART IDENTITY CASCADE;
TRUNCATE TABLE utilisateur RESTART IDENTITY CASCADE;
TRUNCATE TABLE panne RESTART IDENTITY CASCADE;

INSERT INTO marque (id_marque, libelle) VALUES
(1, 'Dell'),
(2, 'HP'),
(3, 'Lenovo'),
(4, 'ACER');

INSERT INTO modele (id_modele, libelle, id_marque) VALUES
(1, 'Optiplex', 1),
(2, 'Prodesk', 2),
(3, 'ThinCenter', 3),
(4, 'ProBook', 2),
(5, 'Latitude', 1),
(6, 'Precision', 1),
(7, 'ThinkCenter', 3),
(8, 'Veriton', 4);


INSERT INTO ordinateur (id_ordinateur, id_modele, ram, processeur, stockage) VALUES
(1, 1, 16, 'Intel Core i7', 512),
(2, 2, 8, 'Intel Core i7', 256),
(3, 3, 8, 'Intel Core i5', 512),
(4, 4, 16, 'Intel Core i9', 512),
(5, 5, 16, 'Intel Core i5', 512),
(6, 6, 16, 'Intel Core i7', 256),
(7, 7, 8, 'Intel Core i9', 256),
(8, 8, 8, 'Intel Core i7', 256);

INSERT INTO utilisateur (id_utilisateur, nom_utilisateur, email, mot_de_passe, role) VALUES
(1, 'admin', 'admin@gmail.com', 'admin123', 'admin'),
(2, 'user1', 'user1@gmail.com', 'password1', 'user'),
(3, 'user2', 'user2@gmail.com', 'password2', 'user');

INSERT INTO etat (id_etat, libelle) VALUES
(1, 'Fonctionnel'),
(2, 'Non fonctionnel');

INSERT INTO panne (id_panne, libelle) VALUES
(1, 'Alimentation'),
(2, 'disque dur'),
(3, 'carte mere');

INSERT INTO ordinateur_etat (id_ordinateur, id_etat, id_panne, date_changement, observations) VALUES
(1, 1, NULL, '2026-07-21 00:00:00', 'Nety tsara'),
(1, 2, 2, '2026-07-22 00:00:00', 'Tsy nandeh tampoka'),
(1, 1, NULL, '2026-07-23 00:00:00', 'Zay vo nety'),
(2, 1, NULL, '2026-07-22 00:00:00', 'milamina'),
(2, 2, 1, '2026-07-23 00:00:00', 'tsy milamina'),
(3, 2, 1, '2026-07-21 00:00:00', 'tsy nandeha'),
(3, 1, NULL, '2026-07-22 00:00:00', 'nandeha'),
(3, 2, 3, '2026-07-23 00:00:00', 'tsy nandeha'),
(4, 1, NULL, '2026-07-23 00:00:00', 'tsy misy kianina'),
(5, 1, NULL, '2026-07-21 00:00:00', 'mandeha tsara'),
(5, 2, 2, '2026-07-23 00:00:00', 'tsy hay hoe ahoana'),
(6, 2, 1, '2026-07-23 00:00:00', 'tsy mety velona mihitsy'),
(7, 1, NULL, '2026-07-21 00:00:00', 'nandeha'),
(7, 2, 3, '2026-07-23 00:00:00', 'maty tampoka'),
(8, 1, NULL, '2026-07-23 00:00:00', 'milamina tsara');
