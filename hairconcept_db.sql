-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : ven. 17 avr. 2026 à 17:57
-- Version du serveur : 10.4.32-MariaDB
-- Version de PHP : 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `hairconcept_db`
--

-- --------------------------------------------------------

--
-- Structure de la table `administrateurs`
--

CREATE TABLE `administrateurs` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `telephone` varchar(30) DEFAULT NULL,
  `mot_de_passe_hash` varchar(255) NOT NULL,
  `jeton_reinitialisation` varchar(255) DEFAULT NULL,
  `expiration_jeton_reinitialisation` datetime DEFAULT NULL,
  `cree_le` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `administrateurs`
--

INSERT INTO `administrateurs` (`id`, `nom`, `email`, `telephone`, `mot_de_passe_hash`, `jeton_reinitialisation`, `expiration_jeton_reinitialisation`, `cree_le`) VALUES
(1, 'Admin Principal', 'admin@hairconcept.fr', '0600000000', '$2a$12$AUbHoT6/arlnNWb.kTgtOu0Iy5/VOCUrXvbeC37eigPX2InSNflfm', NULL, NULL, '2026-04-14 13:46:42');

-- --------------------------------------------------------

--
-- Structure de la table `appointments`
--

CREATE TABLE `appointments` (
  `id` int(11) NOT NULL,
  `client_name` varchar(120) NOT NULL,
  `client_phone` varchar(30) NOT NULL,
  `service_id` int(11) NOT NULL,
  `appointment_date` datetime NOT NULL,
  `status` enum('pending','confirmed','completed','cancelled') DEFAULT 'pending',
  `notes` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `appointments`
--

INSERT INTO `appointments` (`id`, `client_name`, `client_phone`, `service_id`, `appointment_date`, `status`, `notes`, `created_at`) VALUES
(1, 'Client Demo', '0600000000', 1, '2026-03-28 13:54:56', 'pending', NULL, '2026-03-28 12:54:56');

-- --------------------------------------------------------

--
-- Structure de la table `barbiers`
--

CREATE TABLE `barbiers` (
  `id` int(11) NOT NULL,
  `nom` varchar(120) NOT NULL,
  `specialite` varchar(120) DEFAULT NULL,
  `actif` tinyint(1) DEFAULT 1,
  `cree_le` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `barbiers`
--

INSERT INTO `barbiers` (`id`, `nom`, `specialite`, `actif`, `cree_le`) VALUES
(1, 'Nassim', 'Fade & design', 1, '2026-04-10 14:54:31'),
(2, 'Yanis', 'Classic cuts', 1, '2026-04-10 14:54:31'),
(3, 'Karim', 'Beard sculpting', 1, '2026-04-10 14:54:31');

-- --------------------------------------------------------

--
-- Structure de la table `clients`
--

CREATE TABLE `clients` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `telephone` varchar(30) DEFAULT NULL,
  `mot_de_passe_hash` varchar(255) NOT NULL,
  `jeton_reinitialisation` varchar(255) DEFAULT NULL,
  `expiration_jeton_reinitialisation` datetime DEFAULT NULL,
  `cree_le` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `clients`
--

INSERT INTO `clients` (`id`, `nom`, `email`, `telephone`, `mot_de_passe_hash`, `jeton_reinitialisation`, `expiration_jeton_reinitialisation`, `cree_le`) VALUES
(1, 'Client Test', 'client.test.20260410145612@hairconcept.fr', NULL, '$2a$10$5SYLzsgO5mo8ayV.LHTNoeYbSOrycthM7GluG7VfKXOHTlTw9l1v2', NULL, NULL, '2026-04-10 14:56:13'),
(2, 'Client Dup', 'duplicate.client@hairconcept.fr', NULL, '$2a$10$5uabFbFmgX0AynFKBkKTmuka1EWe69XR/NgKOKra3fTpXe4l75L6y', NULL, NULL, '2026-04-10 14:56:33'),
(3, 'mohammed', 'zmamine024@gmail.com', '+21629334670', '$2a$10$fXtoqXU/TTpOKmJUZmpqaul8MFF1IsHeDo05.bWy4Pizp2z8JO1Rq', NULL, NULL, '2026-04-10 14:59:39');

-- --------------------------------------------------------

--
-- Structure de la table `client_reco_profiles`
--

CREATE TABLE `client_reco_profiles` (
  `client_id` int(11) NOT NULL,
  `visite_count` int(11) NOT NULL DEFAULT 0,
  `last_login_at` datetime DEFAULT NULL,
  `last_activity_at` datetime DEFAULT NULL,
  `cree_le` timestamp NOT NULL DEFAULT current_timestamp(),
  `modifie_le` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `client_service_usage`
--

CREATE TABLE `client_service_usage` (
  `id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `service_id` int(11) NOT NULL,
  `usage_count` int(11) NOT NULL DEFAULT 0,
  `last_used_at` datetime DEFAULT NULL,
  `cree_le` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `creneaux_bloques`
--

CREATE TABLE `creneaux_bloques` (
  `id` int(11) NOT NULL,
  `date` date NOT NULL,
  `creneau` varchar(10) NOT NULL,
  `raison` varchar(255) NOT NULL,
  `cree_le` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `global_service_stats`
--

CREATE TABLE `global_service_stats` (
  `service_id` int(11) NOT NULL,
  `booking_count` int(11) NOT NULL DEFAULT 0,
  `last_booked_at` datetime DEFAULT NULL,
  `cree_le` timestamp NOT NULL DEFAULT current_timestamp(),
  `modifie_le` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `panier_items`
--

CREATE TABLE `panier_items` (
  `id` int(11) NOT NULL,
  `client_id` int(11) NOT NULL,
  `produit_id` int(11) NOT NULL,
  `quantite` int(11) NOT NULL DEFAULT 1,
  `cree_le` timestamp NOT NULL DEFAULT current_timestamp(),
  `modifie_le` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `password_resets`
--

CREATE TABLE `password_resets` (
  `id` bigint(20) NOT NULL,
  `email` varchar(150) NOT NULL,
  `entity` enum('client','admin') NOT NULL,
  `user_table` varchar(64) NOT NULL,
  `user_id` int(11) NOT NULL,
  `token_hash` varchar(255) NOT NULL,
  `expires_at` datetime NOT NULL,
  `consumed_at` datetime DEFAULT NULL,
  `request_ip` varchar(64) DEFAULT NULL,
  `user_agent` varchar(255) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `produits`
--

CREATE TABLE `produits` (
  `id` int(11) NOT NULL,
  `nom` varchar(120) NOT NULL,
  `description` text DEFAULT NULL,
  `categorie` varchar(80) DEFAULT 'General',
  `prix` decimal(10,2) NOT NULL,
  `stock` int(11) DEFAULT 0,
  `image_url` varchar(255) DEFAULT NULL,
  `actif` tinyint(1) DEFAULT 1,
  `cree_le` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `promotions`
--

CREATE TABLE `promotions` (
  `id` int(11) NOT NULL,
  `code` varchar(80) NOT NULL,
  `libelle` varchar(150) NOT NULL,
  `pourcentage_reduction` int(11) NOT NULL,
  `date_debut` date NOT NULL,
  `date_fin` date NOT NULL,
  `actif` tinyint(1) DEFAULT 1,
  `cree_le` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `promotions`
--

INSERT INTO `promotions` (`id`, `code`, `libelle`, `pourcentage_reduction`, `date_debut`, `date_fin`, `actif`, `cree_le`) VALUES
(1, '415', 'rr', 12, '2026-04-14', '2026-04-14', 1, '2026-04-14 14:01:29');

-- --------------------------------------------------------

--
-- Structure de la table `recommendation_packs`
--

CREATE TABLE `recommendation_packs` (
  `id` int(11) NOT NULL,
  `nom` varchar(150) NOT NULL,
  `description` text DEFAULT NULL,
  `service_ids_json` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin NOT NULL CHECK (json_valid(`service_ids_json`)),
  `remise_percent` int(11) NOT NULL DEFAULT 10,
  `actif` tinyint(1) DEFAULT 1,
  `cree_le` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `rendez_vous`
--

CREATE TABLE `rendez_vous` (
  `id` int(11) NOT NULL,
  `client_id` int(11) DEFAULT NULL,
  `nom_client` varchar(120) NOT NULL,
  `telephone_client` varchar(30) DEFAULT NULL,
  `service_id` int(11) NOT NULL,
  `barbier_id` int(11) DEFAULT NULL,
  `date_rdv` date DEFAULT NULL,
  `creneau` varchar(10) DEFAULT NULL,
  `date_rendez_vous` datetime DEFAULT NULL,
  `statut` enum('pending','confirmed','refused','completed','cancelled') DEFAULT 'pending',
  `notes` text DEFAULT NULL,
  `prix_total` decimal(10,2) DEFAULT 0.00,
  `cree_le` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Structure de la table `services`
--

CREATE TABLE `services` (
  `id` int(11) NOT NULL,
  `name` varchar(120) NOT NULL,
  `description` text DEFAULT NULL,
  `price` decimal(10,2) NOT NULL,
  `duration_minutes` int(11) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `type_service` enum('service','package') DEFAULT 'service',
  `actif` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `services`
--

INSERT INTO `services` (`id`, `name`, `description`, `price`, `duration_minutes`, `created_at`, `type_service`, `actif`) VALUES
(1, 'Test Service', 'Smoke', 10.00, 30, '2026-03-28 12:54:56', 'service', 1);

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `name` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `password_hash`, `created_at`) VALUES
(1, 'Admin Demo', 'admin.demo@hairconcept.com', '$2a$10$HuJEZtSgxl4sYqwUmfg17.nerXNjEstLx0Wcx9GkPmpFuFAPA2wpS', '2026-03-28 12:54:56');

-- --------------------------------------------------------

--
-- Structure de la table `utilisateurs`
--

CREATE TABLE `utilisateurs` (
  `id` int(11) NOT NULL,
  `nom` varchar(100) NOT NULL,
  `email` varchar(150) NOT NULL,
  `mot_de_passe_hash` varchar(255) NOT NULL,
  `jeton_reinitialisation` varchar(255) DEFAULT NULL,
  `expiration_jeton_reinitialisation` datetime DEFAULT NULL,
  `cree_le` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `administrateurs`
--
ALTER TABLE `administrateurs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Index pour la table `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_appointments_service` (`service_id`);

--
-- Index pour la table `barbiers`
--
ALTER TABLE `barbiers`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `clients`
--
ALTER TABLE `clients`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Index pour la table `client_reco_profiles`
--
ALTER TABLE `client_reco_profiles`
  ADD PRIMARY KEY (`client_id`);

--
-- Index pour la table `client_service_usage`
--
ALTER TABLE `client_service_usage`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_client_service_usage` (`client_id`,`service_id`),
  ADD KEY `fk_usage_service` (`service_id`);

--
-- Index pour la table `creneaux_bloques`
--
ALTER TABLE `creneaux_bloques`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_creneau_bloque` (`date`,`creneau`);

--
-- Index pour la table `global_service_stats`
--
ALTER TABLE `global_service_stats`
  ADD PRIMARY KEY (`service_id`);

--
-- Index pour la table `panier_items`
--
ALTER TABLE `panier_items`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_panier_client_produit` (`client_id`,`produit_id`),
  ADD KEY `fk_panier_produit` (`produit_id`);

--
-- Index pour la table `password_resets`
--
ALTER TABLE `password_resets`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_password_resets_email_entity_created` (`email`,`entity`,`created_at`),
  ADD KEY `idx_password_resets_token_hash` (`token_hash`),
  ADD KEY `idx_password_resets_expires` (`expires_at`);

--
-- Index pour la table `produits`
--
ALTER TABLE `produits`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `promotions`
--
ALTER TABLE `promotions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`);

--
-- Index pour la table `recommendation_packs`
--
ALTER TABLE `recommendation_packs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `uq_reco_pack_nom` (`nom`);

--
-- Index pour la table `rendez_vous`
--
ALTER TABLE `rendez_vous`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_rendez_vous_client` (`client_id`),
  ADD KEY `fk_rendez_vous_service` (`service_id`),
  ADD KEY `fk_rendez_vous_barbier` (`barbier_id`);

--
-- Index pour la table `services`
--
ALTER TABLE `services`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Index pour la table `utilisateurs`
--
ALTER TABLE `utilisateurs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `administrateurs`
--
ALTER TABLE `administrateurs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `barbiers`
--
ALTER TABLE `barbiers`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `clients`
--
ALTER TABLE `clients`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pour la table `client_service_usage`
--
ALTER TABLE `client_service_usage`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `creneaux_bloques`
--
ALTER TABLE `creneaux_bloques`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `panier_items`
--
ALTER TABLE `panier_items`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `password_resets`
--
ALTER TABLE `password_resets`
  MODIFY `id` bigint(20) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `produits`
--
ALTER TABLE `produits`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `promotions`
--
ALTER TABLE `promotions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `recommendation_packs`
--
ALTER TABLE `recommendation_packs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `rendez_vous`
--
ALTER TABLE `rendez_vous`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `services`
--
ALTER TABLE `services`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT pour la table `utilisateurs`
--
ALTER TABLE `utilisateurs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `fk_appointments_service` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON UPDATE CASCADE;

--
-- Contraintes pour la table `client_reco_profiles`
--
ALTER TABLE `client_reco_profiles`
  ADD CONSTRAINT `fk_reco_profile_client` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `client_service_usage`
--
ALTER TABLE `client_service_usage`
  ADD CONSTRAINT `fk_usage_client` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_usage_service` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `global_service_stats`
--
ALTER TABLE `global_service_stats`
  ADD CONSTRAINT `fk_global_stats_service` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `panier_items`
--
ALTER TABLE `panier_items`
  ADD CONSTRAINT `fk_panier_client` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_panier_produit` FOREIGN KEY (`produit_id`) REFERENCES `produits` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Contraintes pour la table `rendez_vous`
--
ALTER TABLE `rendez_vous`
  ADD CONSTRAINT `fk_rendez_vous_barbier` FOREIGN KEY (`barbier_id`) REFERENCES `barbiers` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_rendez_vous_client` FOREIGN KEY (`client_id`) REFERENCES `clients` (`id`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_rendez_vous_service` FOREIGN KEY (`service_id`) REFERENCES `services` (`id`) ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
