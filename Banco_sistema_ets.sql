-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Hôte : 127.0.0.1
-- Généré le : lun. 14 déc. 2026 à 17:58
-- Version du serveur : 10.4.28-MariaDB
-- Version de PHP : 8.2.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Base de données : `sistema_ets_demo`
--

-- --------------------------------------------------------

--
-- Structure de la table `acessos_usuarios`
--

CREATE TABLE `acessos_usuarios` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `nome_usuario` varchar(255) NOT NULL,
  `email_usuario` varchar(255) NOT NULL,
  `perfil` varchar(20) NOT NULL,
  `evento` varchar(20) NOT NULL,
  `ip` varchar(45) DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `acessos_usuarios`
--

INSERT INTO `acessos_usuarios` (`id`, `user_id`, `nome_usuario`, `email_usuario`, `perfil`, `evento`, `ip`, `created_at`) VALUES
(1, 1, 'Admin', 'admin@gmail.com', 'admin', 'login', '127.0.0.1', '2026-12-14 08:16:18'),
(2, 1, 'Admin', 'admin@gmail.com', 'admin', 'logout', '127.0.0.1', '2026-12-14 08:37:19'),
(3, 1, 'Admin', 'admin@gmail.com', 'admin', 'login', '127.0.0.1', '2026-12-14 08:38:34'),
(4, 1, 'Admin', 'admin@gmail.com', 'admin', 'login', '127.0.0.1', '2026-12-14 16:29:52'),
(5, 2, 'Ana Paula Silva', 'ana@demo.example', 'visitante', 'login', '192.0.2.10', '2026-12-12 11:10:00'),
(6, 2, 'Ana Paula Silva', 'ana@demo.example', 'visitante', 'logout', '192.0.2.10', '2026-12-12 11:35:00'),
(7, 2, 'Ana Paula Silva', 'ana@demo.example', 'visitante', 'login', '192.0.2.10', '2026-12-10 11:15:00'),
(8, 2, 'Ana Paula Silva', 'ana@demo.example', 'visitante', 'logout', '192.0.2.10', '2026-12-10 11:50:00'),
(9, 2, 'Ana Paula Silva', 'ana@demo.example', 'visitante', 'login', '192.0.2.10', '2026-12-08 11:20:00'),
(10, 2, 'Ana Paula Silva', 'ana@demo.example', 'visitante', 'logout', '192.0.2.10', '2026-12-08 12:05:00'),
(11, 2, 'Ana Paula Silva', 'ana@demo.example', 'visitante', 'login', '192.0.2.10', '2026-12-06 11:25:00'),
(12, 2, 'Ana Paula Silva', 'ana@demo.example', 'visitante', 'logout', '192.0.2.10', '2026-12-06 12:20:00'),
(13, 2, 'Ana Paula Silva', 'ana@demo.example', 'visitante', 'login', '192.0.2.10', '2026-12-04 11:30:00'),
(14, 2, 'Ana Paula Silva', 'ana@demo.example', 'visitante', 'logout', '192.0.2.10', '2026-12-04 12:35:00'),
(15, 3, 'Carlos Henrique Santos', 'carlos@demo.example', 'visitante', 'login', '192.0.2.11', '2026-12-11 12:10:00'),
(16, 3, 'Carlos Henrique Santos', 'carlos@demo.example', 'visitante', 'logout', '192.0.2.11', '2026-12-11 12:35:00'),
(17, 3, 'Carlos Henrique Santos', 'carlos@demo.example', 'visitante', 'login', '192.0.2.11', '2026-12-09 12:15:00'),
(18, 3, 'Carlos Henrique Santos', 'carlos@demo.example', 'visitante', 'logout', '192.0.2.11', '2026-12-09 12:50:00'),
(19, 3, 'Carlos Henrique Santos', 'carlos@demo.example', 'visitante', 'login', '192.0.2.11', '2026-12-07 12:20:00'),
(20, 3, 'Carlos Henrique Santos', 'carlos@demo.example', 'visitante', 'logout', '192.0.2.11', '2026-12-07 13:05:00'),
(21, 4, 'Juliana Oliveira', 'juliana@demo.example', 'visitante', 'login', '192.0.2.12', '2026-12-10 13:10:00'),
(22, 4, 'Juliana Oliveira', 'juliana@demo.example', 'visitante', 'logout', '192.0.2.12', '2026-12-10 13:35:00'),
(23, 4, 'Juliana Oliveira', 'juliana@demo.example', 'visitante', 'login', '192.0.2.12', '2026-12-08 13:15:00'),
(24, 4, 'Juliana Oliveira', 'juliana@demo.example', 'visitante', 'logout', '192.0.2.12', '2026-12-08 13:50:00'),
(25, 4, 'Juliana Oliveira', 'juliana@demo.example', 'visitante', 'login', '192.0.2.12', '2026-12-06 13:20:00'),
(26, 4, 'Juliana Oliveira', 'juliana@demo.example', 'visitante', 'logout', '192.0.2.12', '2026-12-06 14:05:00'),
(27, 4, 'Juliana Oliveira', 'juliana@demo.example', 'visitante', 'login', '192.0.2.12', '2026-12-04 13:25:00'),
(28, 4, 'Juliana Oliveira', 'juliana@demo.example', 'visitante', 'logout', '192.0.2.12', '2026-12-04 14:20:00'),
(29, 5, 'Pedro Almeida', 'pedro@demo.example', 'visitante', 'login', '192.0.2.13', '2026-12-09 14:10:00'),
(30, 5, 'Pedro Almeida', 'pedro@demo.example', 'visitante', 'logout', '192.0.2.13', '2026-12-09 14:35:00'),
(31, 5, 'Pedro Almeida', 'pedro@demo.example', 'visitante', 'login', '192.0.2.13', '2026-12-07 14:15:00'),
(32, 5, 'Pedro Almeida', 'pedro@demo.example', 'visitante', 'logout', '192.0.2.13', '2026-12-07 14:50:00');

-- --------------------------------------------------------

--
-- Structure de la table `cache`
--

CREATE TABLE `cache` (
  `key` varchar(255) NOT NULL,
  `value` mediumtext NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `cache`
--

INSERT INTO `cache` (`key`, `value`, `expiration`) VALUES
('analise-de-cargas-horarias-de-cursos-etsufpb-cache-356a192b7913b04c54574d18c28d46e6395428ab', 'i:1;', 1797263184),
('analise-de-cargas-horarias-de-cursos-etsufpb-cache-356a192b7913b04c54574d18c28d46e6395428ab:timer', 'i:1797263184;', 1797263184);

-- --------------------------------------------------------

--
-- Structure de la table `cache_locks`
--

CREATE TABLE `cache_locks` (
  `key` varchar(255) NOT NULL,
  `owner` varchar(255) NOT NULL,
  `expiration` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `cursos`
--

CREATE TABLE `cursos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nome` varchar(255) NOT NULL,
  `codigo_estrutura` varchar(30) NOT NULL,
  `turno` varchar(255) NOT NULL,
  `periodo_vigencia` varchar(6) NOT NULL,
  `ativo` tinyint(1) NOT NULL DEFAULT 1,
  `prazo_minimo` int(10) UNSIGNED DEFAULT NULL,
  `prazo_maximo` int(10) UNSIGNED DEFAULT NULL,
  `carga_horaria_total` int(10) UNSIGNED NOT NULL,
  `quantidade_modulos` int(10) UNSIGNED NOT NULL,
  `resolucao` varchar(255) DEFAULT NULL,
  `projeto_pedagogico` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `tipo_curso` varchar(30) NOT NULL DEFAULT 'Presencial'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `cursos`
--

INSERT INTO `cursos` (`id`, `nome`, `codigo_estrutura`, `turno`, `periodo_vigencia`, `ativo`, `prazo_minimo`, `prazo_maximo`, `carga_horaria_total`, `quantidade_modulos`, `resolucao`, `projeto_pedagogico`, `created_at`, `updated_at`, `tipo_curso`) VALUES
(1, 'Técnico em Enfermagem', 'TEC-ENF-001', 'Matutino', '2026.2', 1, 4, 8, 2560, 4, NULL, NULL, '2026-12-14 08:11:44', '2026-12-14 16:29:31', 'Presencial'),
(2, 'Técnico em Saúde Bucal', 'TEC-SBU-002', 'Vespertino', '2026.2', 1, 4, 8, 1600, 4, NULL, NULL, '2026-12-14 08:11:45', '2026-12-14 16:29:31', 'Presencial'),
(3, 'Técnico em Cuidados de Idosos', 'TEC-CID-003', 'Noturno', '2026.2', 1, 4, 8, 1920, 4, NULL, NULL, '2026-12-14 08:11:45', '2026-12-14 16:29:31', 'Hibrido'),
(4, 'Técnico em Análises Clínicas', 'TEC-ACL-004', 'Integral', '2026.2', 1, 4, 8, 1600, 4, NULL, NULL, '2026-12-14 08:11:45', '2026-12-14 16:29:31', 'Presencial'),
(5, 'Técnico em Gerência em Saúde', 'TEC-GSA-005', 'Noturno', '2027.1', 1, 4, 8, 1200, 4, NULL, NULL, '2026-12-14 16:29:31', '2026-12-14 16:29:31', 'EAD'),
(6, 'Técnico em Registros e Informações em Saúde', 'TEC-REG-006', 'Vespertino', '2027.1', 0, 4, 8, 1200, 4, NULL, NULL, '2026-12-14 16:29:31', '2026-12-14 16:29:31', 'Hibrido');

-- --------------------------------------------------------

--
-- Structure de la table `disciplinas`
--

CREATE TABLE `disciplinas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `nome` varchar(255) NOT NULL,
  `carga_horaria` int(10) UNSIGNED NOT NULL,
  `tipo` varchar(20) NOT NULL,
  `curso_id` bigint(20) UNSIGNED NOT NULL,
  `modulo_id` bigint(20) UNSIGNED DEFAULT NULL,
  `categoria` varchar(20) NOT NULL DEFAULT 'Regular'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `disciplinas`
--

INSERT INTO `disciplinas` (`id`, `created_at`, `updated_at`, `nome`, `carga_horaria`, `tipo`, `curso_id`, `modulo_id`, `categoria`) VALUES
(1, '2026-12-14 08:11:44', '2026-12-14 16:43:50', 'Fundamentos de Enfermagem', 80, 'Presencial', 1, 1, 'Regular'),
(2, '2026-12-14 08:11:44', '2026-12-14 16:43:50', 'Anatomia e Fisiologia I', 80, 'EAD', 1, 1, 'Regular'),
(3, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Biossegurança', 80, 'Presencial', 1, 1, 'Regular'),
(4, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Ética Profissional', 80, 'Presencial', 1, 1, 'Regular'),
(5, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Saúde Coletiva', 80, 'Presencial', 1, 1, 'Regular'),
(6, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Comunicação Terapêutica', 80, 'Presencial', 1, 1, 'Regular'),
(7, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Psicologia Aplicada', 80, 'Presencial', 1, 1, 'Regular'),
(8, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Primeiros Socorros', 80, 'Presencial', 1, 1, 'Regular'),
(9, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Anatomia e Fisiologia II', 80, 'Presencial', 1, 2, 'Regular'),
(10, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Farmacologia', 80, 'EAD', 1, 2, 'Regular'),
(11, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Microbiologia', 80, 'Presencial', 1, 2, 'Regular'),
(12, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Semiologia', 80, 'Presencial', 1, 2, 'Regular'),
(13, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Enfermagem Clínica I', 80, 'Presencial', 1, 2, 'Regular'),
(14, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Nutrição Aplicada', 80, 'Presencial', 1, 2, 'Regular'),
(15, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Processos de Esterilização', 80, 'Presencial', 1, 2, 'Regular'),
(16, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Práticas de Enfermagem I', 80, 'Presencial', 1, 2, 'Regular'),
(17, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Enfermagem Clínica II', 80, 'Presencial', 1, 3, 'Regular'),
(18, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Enfermagem Cirúrgica', 80, 'EAD', 1, 3, 'Regular'),
(19, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Saúde da Mulher', 80, 'Presencial', 1, 3, 'Regular'),
(20, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Saúde da Criança', 80, 'Presencial', 1, 3, 'Regular'),
(21, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Saúde Mental', 80, 'Presencial', 1, 3, 'Regular'),
(22, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Saúde do Idoso', 80, 'Presencial', 1, 3, 'Regular'),
(23, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Vigilância Epidemiológica', 80, 'Presencial', 1, 3, 'Regular'),
(24, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Práticas de Enfermagem II', 80, 'Presencial', 1, 3, 'Regular'),
(25, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Urgência e Emergência', 80, 'Presencial', 1, 4, 'Regular'),
(26, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Cuidados Intensivos', 80, 'EAD', 1, 4, 'Regular'),
(27, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Saúde do Trabalhador', 80, 'Presencial', 1, 4, 'Regular'),
(28, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Gestão em Enfermagem', 80, 'Presencial', 1, 4, 'Regular'),
(29, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Atenção Domiciliar', 80, 'Presencial', 1, 4, 'Regular'),
(30, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Estágio em Clínica Médica', 80, 'Presencial', 1, 4, 'Regular'),
(31, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Estágio em Saúde Coletiva', 80, 'Presencial', 1, 4, 'Regular'),
(32, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Estágio em Clínica Cirúrgica', 80, 'Presencial', 1, 4, 'Regular'),
(33, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Anatomia Dental I', 80, 'Presencial', 2, 5, 'Regular'),
(34, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Biossegurança Odontológica', 80, 'EAD', 2, 5, 'Regular'),
(35, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Introdução à Saúde Bucal', 80, 'Presencial', 2, 5, 'Regular'),
(36, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Ética Odontológica', 80, 'Presencial', 2, 5, 'Regular'),
(37, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Informática Aplicada', 80, 'Presencial', 2, 5, 'Regular'),
(38, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Anatomia Dental II', 80, 'Presencial', 2, 6, 'Regular'),
(39, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Microbiologia Oral', 80, 'EAD', 2, 6, 'Regular'),
(40, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Materiais Dentários', 80, 'Presencial', 2, 6, 'Regular'),
(41, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Radiologia Odontológica', 80, 'Presencial', 2, 6, 'Regular'),
(42, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Ergonomia Odontológica', 80, 'Presencial', 2, 6, 'Regular'),
(43, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Dentística', 80, 'Presencial', 2, 7, 'Regular'),
(44, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Periodontia', 80, 'EAD', 2, 7, 'Regular'),
(45, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Odontologia Preventiva', 80, 'Presencial', 2, 7, 'Regular'),
(46, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Instrumentação Odontológica', 80, 'Presencial', 2, 7, 'Regular'),
(47, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Educação em Saúde Bucal', 80, 'Presencial', 2, 7, 'Regular'),
(48, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Urgências Odontológicas', 80, 'Presencial', 2, 8, 'Regular'),
(49, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Gestão de Serviços Odontológicos', 80, 'EAD', 2, 8, 'Regular'),
(50, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Práticas Clínicas', 80, 'Presencial', 2, 8, 'Regular'),
(51, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Estágio Supervisionado', 80, 'Presencial', 2, 8, 'Regular'),
(52, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Projeto Integrador', 80, 'Presencial', 2, 8, 'Regular'),
(53, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Gerontologia', 80, 'Presencial', 3, 9, 'Regular'),
(54, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Cuidados Básicos', 80, 'EAD', 3, 9, 'Regular'),
(55, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Anatomia Humana', 80, 'Presencial', 3, 9, 'Regular'),
(56, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Ética e Cidadania', 80, 'Presencial', 3, 9, 'Regular'),
(57, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Comunicação com o Idoso', 80, 'Presencial', 3, 9, 'Regular'),
(58, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Promoção da Saúde', 80, 'Presencial', 3, 9, 'Regular'),
(59, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Nutrição do Idoso', 80, 'Presencial', 3, 10, 'Regular'),
(60, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Higiene e Conforto', 80, 'EAD', 3, 10, 'Regular'),
(61, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Mobilidade e Acessibilidade', 80, 'Presencial', 3, 10, 'Regular'),
(62, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Farmacologia Básica', 80, 'Presencial', 3, 10, 'Regular'),
(63, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Primeiros Socorros', 80, 'Presencial', 3, 10, 'Regular'),
(64, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Prevenção de Quedas', 80, 'Presencial', 3, 10, 'Regular'),
(65, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Doenças Crônicas', 80, 'Presencial', 3, 11, 'Regular'),
(66, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Saúde Mental do Idoso', 80, 'EAD', 3, 11, 'Regular'),
(67, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Cuidados Domiciliares', 80, 'Presencial', 3, 11, 'Regular'),
(68, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Atividades de Convivência', 80, 'Presencial', 3, 11, 'Regular'),
(69, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Cuidados Paliativos', 80, 'Presencial', 3, 11, 'Regular'),
(70, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Práticas de Cuidado I', 80, 'Presencial', 3, 11, 'Regular'),
(71, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Gestão do Cuidado', 80, 'Presencial', 3, 12, 'Regular'),
(72, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Direitos da Pessoa Idosa', 80, 'EAD', 3, 12, 'Regular'),
(73, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Apoio à Família', 80, 'Presencial', 3, 12, 'Regular'),
(74, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Práticas de Cuidado II', 80, 'Presencial', 3, 12, 'Regular'),
(75, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Estágio Supervisionado', 80, 'Presencial', 3, 12, 'Regular'),
(76, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Projeto Integrador', 80, 'Presencial', 3, 12, 'Regular'),
(77, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Biossegurança Laboratorial', 80, 'Presencial', 4, 13, 'Regular'),
(78, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Anatomia e Fisiologia', 80, 'EAD', 4, 13, 'Regular'),
(79, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Química Aplicada', 80, 'Presencial', 4, 13, 'Regular'),
(80, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Ética Profissional', 80, 'Presencial', 4, 13, 'Regular'),
(81, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Introdução ao Laboratório', 80, 'Presencial', 4, 13, 'Regular'),
(82, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Hematologia I', 80, 'Presencial', 4, 14, 'Regular'),
(83, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Microbiologia I', 80, 'EAD', 4, 14, 'Regular'),
(84, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Bioquímica Clínica I', 80, 'Presencial', 4, 14, 'Regular'),
(85, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Parasitologia', 80, 'Presencial', 4, 14, 'Regular'),
(86, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Coleta de Amostras', 80, 'Presencial', 4, 14, 'Regular'),
(87, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Hematologia II', 80, 'Presencial', 4, 15, 'Regular'),
(88, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Microbiologia II', 80, 'EAD', 4, 15, 'Regular'),
(89, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Bioquímica Clínica II', 80, 'Presencial', 4, 15, 'Regular'),
(90, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Imunologia', 80, 'Presencial', 4, 15, 'Regular'),
(91, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Urinálise', 80, 'Presencial', 4, 15, 'Regular'),
(92, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Controle de Qualidade', 80, 'Presencial', 4, 16, 'Regular'),
(93, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Gestão Laboratorial', 80, 'EAD', 4, 16, 'Regular'),
(94, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Biologia Molecular', 80, 'Presencial', 4, 16, 'Regular'),
(95, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Práticas Laboratoriais', 80, 'Presencial', 4, 16, 'Regular'),
(96, '2026-12-14 08:11:45', '2026-12-14 16:43:50', 'Estágio Supervisionado', 80, 'Presencial', 4, 16, 'Regular'),
(97, '2026-12-14 16:29:31', '2026-12-14 16:29:31', 'Comunicação em Saúde', 40, 'EAD', 1, NULL, 'Complementar');

-- --------------------------------------------------------

--
-- Structure de la table `docentes`
--

CREATE TABLE `docentes` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `nome` varchar(255) NOT NULL,
  `colegiado` varchar(255) NOT NULL,
  `siape` varchar(20) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `docentes`
--

INSERT INTO `docentes` (`id`, `nome`, `colegiado`, `siape`, `created_at`, `updated_at`) VALUES
(1, 'Mariana Costa', 'Enfermagem', 'FIC-00001', '2026-12-14 08:11:44', '2026-12-14 16:29:31'),
(2, 'Rafael Almeida', 'Saúde Bucal', 'FIC-00002', '2026-12-14 08:11:44', '2026-12-14 16:29:31'),
(3, 'Camila Ribeiro', 'Saúde Coletiva', 'FIC-00003', '2026-12-14 08:11:44', '2026-12-14 16:29:31'),
(4, 'Daniel Martins', 'Análises Clínicas', 'FIC-00004', '2026-12-14 08:11:44', '2026-12-14 16:29:31'),
(5, 'Helena Souza', 'Enfermagem', 'FIC-00005', '2026-12-14 08:11:44', '2026-12-14 16:29:31'),
(6, 'Lucas Ferreira', 'Saúde Bucal', 'FIC-00006', '2026-12-14 08:11:44', '2026-12-14 16:29:31'),
(7, 'Patrícia Gomes', 'Saúde Coletiva', 'FIC-00007', '2026-12-14 08:11:44', '2026-12-14 16:29:31'),
(8, 'André Lima', 'Análises Clínicas', 'FIC-00008', '2026-12-14 08:11:44', '2026-12-14 16:29:31');

-- --------------------------------------------------------

--
-- Structure de la table `failed_jobs`
--

CREATE TABLE `failed_jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `uuid` varchar(255) NOT NULL,
  `connection` text NOT NULL,
  `queue` text NOT NULL,
  `payload` longtext NOT NULL,
  `exception` longtext NOT NULL,
  `failed_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `jobs`
--

CREATE TABLE `jobs` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `queue` varchar(255) NOT NULL,
  `payload` longtext NOT NULL,
  `attempts` tinyint(3) UNSIGNED NOT NULL,
  `reserved_at` int(10) UNSIGNED DEFAULT NULL,
  `available_at` int(10) UNSIGNED NOT NULL,
  `created_at` int(10) UNSIGNED NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `job_batches`
--

CREATE TABLE `job_batches` (
  `id` varchar(255) NOT NULL,
  `name` varchar(255) NOT NULL,
  `total_jobs` int(11) NOT NULL,
  `pending_jobs` int(11) NOT NULL,
  `failed_jobs` int(11) NOT NULL,
  `failed_job_ids` longtext NOT NULL,
  `options` mediumtext DEFAULT NULL,
  `cancelled_at` int(11) DEFAULT NULL,
  `created_at` int(11) NOT NULL,
  `finished_at` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `migrations`
--

CREATE TABLE `migrations` (
  `id` int(10) UNSIGNED NOT NULL,
  `migration` varchar(255) NOT NULL,
  `batch` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `migrations`
--

INSERT INTO `migrations` (`id`, `migration`, `batch`) VALUES
(1, '0001_01_01_000000_create_users_table', 1),
(2, '0001_01_01_000001_create_cache_table', 1),
(3, '0001_01_01_000002_create_jobs_table', 1),
(4, '2026_10_29_021948_create_docentes_table', 1),
(5, '2026_10_30_013012_create_cursos_table', 1),
(6, '2026_10_30_031715_create_modulos_table', 1),
(7, '2026_10_31_034031_create_disciplinas_table', 1),
(8, '2026_10_31_035057_create_semestres_table', 1),
(9, '2026_10_31_042458_add_campos_to_disciplinas_table', 1),
(10, '2026_10_31_044607_add_categoria_to_disciplinas_table', 1),
(11, '2026_11_01_004011_create_oferta_disciplinas_table', 1),
(12, '2026_11_12_015049_create_oferta_cursos_table', 1),
(13, '2026_11_19_023441_add_semestre_fim_id_to_oferta_cursos_table', 1),
(14, '2026_11_19_120000_add_acompanhamento_to_oferta_disciplinas_table', 1),
(15, '2026_11_19_125000_add_horas_legadas_to_oferta_disciplinas', 1),
(16, '2026_11_19_130000_create_registros_aulas_table', 1),
(17, '2026_11_19_140000_add_perfil_to_users_table', 1),
(18, '2026_11_19_141000_create_acessos_usuarios_table', 1),
(19, '2026_11_19_142000_add_foto_perfil_to_users_table', 1),
(20, '2026_11_20_010000_add_tipo_curso_to_cursos_table', 1),
(21, '2026_12_08_230000_add_quantidade_alunos_to_oferta_disciplinas_table', 1),
(22, '2026_12_14_120000_add_quantidade_alunos_to_oferta_cursos_table', 1);

-- --------------------------------------------------------

--
-- Structure de la table `modulos`
--

CREATE TABLE `modulos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `curso_id` bigint(20) UNSIGNED NOT NULL,
  `nome` varchar(255) NOT NULL,
  `carga_horaria` int(10) UNSIGNED NOT NULL,
  `periodo_oferta` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `modulos`
--

INSERT INTO `modulos` (`id`, `curso_id`, `nome`, `carga_horaria`, `periodo_oferta`, `created_at`, `updated_at`) VALUES
(1, 1, 'Módulo 1', 640, 1, '2026-12-14 08:11:44', '2026-12-14 08:11:44'),
(2, 1, 'Módulo 2', 640, 2, '2026-12-14 08:11:45', '2026-12-14 08:11:45'),
(3, 1, 'Módulo 3', 640, 3, '2026-12-14 08:11:45', '2026-12-14 08:11:45'),
(4, 1, 'Módulo 4', 640, 4, '2026-12-14 08:11:45', '2026-12-14 08:11:45'),
(5, 2, 'Módulo 1', 400, 1, '2026-12-14 08:11:45', '2026-12-14 08:11:45'),
(6, 2, 'Módulo 2', 400, 2, '2026-12-14 08:11:45', '2026-12-14 08:11:45'),
(7, 2, 'Módulo 3', 400, 3, '2026-12-14 08:11:45', '2026-12-14 08:11:45'),
(8, 2, 'Módulo 4', 400, 4, '2026-12-14 08:11:45', '2026-12-14 08:11:45'),
(9, 3, 'Módulo 1', 480, 1, '2026-12-14 08:11:45', '2026-12-14 08:11:45'),
(10, 3, 'Módulo 2', 480, 2, '2026-12-14 08:11:45', '2026-12-14 08:11:45'),
(11, 3, 'Módulo 3', 480, 3, '2026-12-14 08:11:45', '2026-12-14 08:11:45'),
(12, 3, 'Módulo 4', 480, 4, '2026-12-14 08:11:45', '2026-12-14 08:11:45'),
(13, 4, 'Módulo 1', 400, 1, '2026-12-14 08:11:45', '2026-12-14 08:11:45'),
(14, 4, 'Módulo 2', 400, 2, '2026-12-14 08:11:45', '2026-12-14 08:11:45'),
(15, 4, 'Módulo 3', 400, 3, '2026-12-14 08:11:45', '2026-12-14 08:11:45'),
(16, 4, 'Módulo 4', 400, 4, '2026-12-14 08:11:45', '2026-12-14 08:11:45');

-- --------------------------------------------------------

--
-- Structure de la table `oferta_cursos`
--

CREATE TABLE `oferta_cursos` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `curso_id` bigint(20) UNSIGNED NOT NULL,
  `semestre_id` bigint(20) UNSIGNED NOT NULL,
  `quantidade_turmas` int(10) UNSIGNED NOT NULL DEFAULT 1,
  `situacao` varchar(30) NOT NULL DEFAULT 'Planejada',
  `observacao` text DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `semestre_fim_id` bigint(20) UNSIGNED DEFAULT NULL,
  `quantidade_alunos` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `oferta_cursos`
--

INSERT INTO `oferta_cursos` (`id`, `curso_id`, `semestre_id`, `quantidade_turmas`, `situacao`, `observacao`, `created_at`, `updated_at`, `semestre_fim_id`, `quantidade_alunos`) VALUES
(1, 1, 1, 4, 'Em andamento', 'Turmas organizadas conforme o planejamento acadêmico.', '2026-12-14 08:11:44', '2026-12-14 08:11:44', 4, 120),
(2, 2, 1, 2, 'Em andamento', 'Turmas organizadas conforme o planejamento acadêmico.', '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 60),
(3, 3, 1, 3, 'Em andamento', 'Turmas organizadas conforme o planejamento acadêmico.', '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 90),
(4, 4, 1, 3, 'Em andamento', 'Turmas organizadas conforme o planejamento acadêmico.', '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 80),
(5, 2, 5, 1, 'Concluída', 'Oferta histórica com carga horária integralizada.', '2026-12-14 08:32:05', '2026-12-14 08:32:05', 8, 30),
(6, 5, 2, 1, 'Planejada', 'Previsão de abertura de turma.', '2026-12-14 16:29:31', '2026-12-14 16:29:31', 9, 30),
(7, 1, 10, 1, 'Concluída', 'Oferta histórica com carga horária integralizada (dados simulados).', '2026-12-14 17:39:40', '2026-12-14 17:39:40', 7, 40),
(8, 4, 5, 1, 'Concluída', 'Oferta histórica com carga horária integralizada (dados simulados).', '2026-12-14 17:39:41', '2026-12-14 17:39:41', 8, 35);

-- --------------------------------------------------------

--
-- Structure de la table `oferta_disciplinas`
--

CREATE TABLE `oferta_disciplinas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `disciplina_id` bigint(20) UNSIGNED NOT NULL,
  `semestre_id` bigint(20) UNSIGNED NOT NULL,
  `docente_id` bigint(20) UNSIGNED DEFAULT NULL,
  `carga_horaria_prevista` int(10) UNSIGNED NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `oferta_curso_id` bigint(20) UNSIGNED DEFAULT NULL,
  `carga_horaria_cumprida` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `horas_legadas` int(10) UNSIGNED NOT NULL DEFAULT 0,
  `quantidade_alunos` int(10) UNSIGNED DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `oferta_disciplinas`
--

INSERT INTO `oferta_disciplinas` (`id`, `disciplina_id`, `semestre_id`, `docente_id`, `carga_horaria_prevista`, `created_at`, `updated_at`, `oferta_curso_id`, `carga_horaria_cumprida`, `horas_legadas`, `quantidade_alunos`) VALUES
(1, 1, 1, 1, 80, '2026-12-14 08:11:44', '2026-12-14 08:11:44', 1, 80, 0, 120),
(2, 2, 1, 2, 80, '2026-12-14 08:11:44', '2026-12-14 08:11:44', 1, 40, 0, 120),
(3, 3, 1, 3, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 16, 0, 120),
(4, 4, 1, 4, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(5, 5, 1, 5, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(6, 6, 1, 6, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(7, 7, 1, 7, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(8, 8, 1, 8, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(9, 9, 2, 1, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(10, 10, 2, 2, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(11, 11, 2, 3, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(12, 12, 2, 4, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(13, 13, 2, 5, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(14, 14, 2, 6, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(15, 15, 2, 7, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(16, 16, 2, 8, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(17, 17, 3, 1, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(18, 18, 3, 2, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(19, 19, 3, 3, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(20, 20, 3, 4, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(21, 21, 3, 5, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(22, 22, 3, 6, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(23, 23, 3, 7, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(24, 24, 3, 8, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(25, 25, 4, 1, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(26, 26, 4, 2, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(27, 27, 4, 3, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(28, 28, 4, 4, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(29, 29, 4, 5, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(30, 30, 4, 6, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(31, 31, 4, 7, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(32, 32, 4, 8, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 1, 0, 0, 120),
(33, 33, 1, 2, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 80, 0, 60),
(34, 34, 1, 3, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 40, 0, 60),
(35, 35, 1, 4, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 16, 0, 60),
(36, 36, 1, 5, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 0, 0, 60),
(37, 37, 1, 6, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 0, 0, 60),
(38, 38, 2, 2, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 0, 0, 60),
(39, 39, 2, 3, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 0, 0, 60),
(40, 40, 2, 4, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 0, 0, 60),
(41, 41, 2, 5, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 0, 0, 60),
(42, 42, 2, 6, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 0, 0, 60),
(43, 43, 3, 2, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 0, 0, 60),
(44, 44, 3, 3, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 0, 0, 60),
(45, 45, 3, 4, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 0, 0, 60),
(46, 46, 3, 5, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 0, 0, 60),
(47, 47, 3, 6, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 0, 0, 60),
(48, 48, 4, 2, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 0, 0, 60),
(49, 49, 4, 3, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 0, 0, 60),
(50, 50, 4, 4, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 0, 0, 60),
(51, 51, 4, 5, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 0, 0, 60),
(52, 52, 4, 6, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 2, 0, 0, 60),
(53, 53, 1, 3, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 80, 0, 90),
(54, 54, 1, 4, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 40, 0, 90),
(55, 55, 1, 5, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 16, 0, 90),
(56, 56, 1, 6, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(57, 57, 1, 7, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(58, 58, 1, 8, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(59, 59, 2, 3, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(60, 60, 2, 4, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(61, 61, 2, 5, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(62, 62, 2, 6, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(63, 63, 2, 7, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(64, 64, 2, 8, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(65, 65, 3, 3, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(66, 66, 3, 4, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(67, 67, 3, 5, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(68, 68, 3, 6, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(69, 69, 3, 7, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(70, 70, 3, 8, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(71, 71, 4, 3, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(72, 72, 4, 4, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(73, 73, 4, 5, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(74, 74, 4, 6, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(75, 75, 4, 7, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(76, 76, 4, 8, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 3, 0, 0, 90),
(77, 77, 1, 4, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 80, 0, 80),
(78, 78, 1, 5, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 40, 0, 80),
(79, 79, 1, 6, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 16, 0, 80),
(80, 80, 1, 7, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 0, 0, 80),
(81, 81, 1, 8, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 0, 0, 80),
(82, 82, 2, 4, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 0, 0, 80),
(83, 83, 2, 5, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 0, 0, 80),
(84, 84, 2, 6, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 0, 0, 80),
(85, 85, 2, 7, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 0, 0, 80),
(86, 86, 2, 8, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 0, 0, 80),
(87, 87, 3, 4, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 0, 0, 80),
(88, 88, 3, 5, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 0, 0, 80),
(89, 89, 3, 6, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 0, 0, 80),
(90, 90, 3, 7, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 0, 0, 80),
(91, 91, 3, 8, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 0, 0, 80),
(92, 92, 4, 4, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 0, 0, 80),
(93, 93, 4, 5, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 0, 0, 80),
(94, 94, 4, 6, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 0, 0, 80),
(95, 95, 4, 7, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 0, 0, 80),
(96, 96, 4, 8, 80, '2026-12-14 08:11:45', '2026-12-14 08:11:45', 4, 0, 0, 80),
(97, 33, 5, 2, 80, '2026-12-14 08:32:05', '2026-12-14 08:32:05', 5, 80, 0, 30),
(98, 34, 5, 3, 80, '2026-12-14 08:32:05', '2026-12-14 08:32:05', 5, 80, 0, 30),
(99, 35, 5, 4, 80, '2026-12-14 08:32:05', '2026-12-14 08:32:05', 5, 80, 0, 30),
(100, 36, 5, 5, 80, '2026-12-14 08:32:05', '2026-12-14 08:32:05', 5, 80, 0, 30),
(101, 37, 5, 6, 80, '2026-12-14 08:32:05', '2026-12-14 08:32:05', 5, 80, 0, 30),
(102, 38, 6, 2, 80, '2026-12-14 08:32:05', '2026-12-14 08:32:05', 5, 80, 0, 30),
(103, 39, 6, 3, 80, '2026-12-14 08:32:05', '2026-12-14 08:32:05', 5, 80, 0, 30),
(104, 40, 6, 4, 80, '2026-12-14 08:32:05', '2026-12-14 08:32:05', 5, 80, 0, 30),
(105, 41, 6, 5, 80, '2026-12-14 08:32:05', '2026-12-14 08:32:05', 5, 80, 0, 30),
(106, 42, 6, 6, 80, '2026-12-14 08:32:05', '2026-12-14 08:32:05', 5, 80, 0, 30),
(107, 43, 7, 2, 80, '2026-12-14 08:32:05', '2026-12-14 08:32:05', 5, 80, 0, 30),
(108, 44, 7, 3, 80, '2026-12-14 08:32:05', '2026-12-14 08:32:05', 5, 80, 0, 30),
(109, 45, 7, 4, 80, '2026-12-14 08:32:06', '2026-12-14 08:32:06', 5, 80, 0, 30),
(110, 46, 7, 5, 80, '2026-12-14 08:32:06', '2026-12-14 08:32:06', 5, 80, 0, 30),
(111, 47, 7, 6, 80, '2026-12-14 08:32:06', '2026-12-14 08:32:06', 5, 80, 0, 30),
(112, 48, 8, 2, 80, '2026-12-14 08:32:06', '2026-12-14 08:32:06', 5, 80, 0, 30),
(113, 49, 8, 3, 80, '2026-12-14 08:32:06', '2026-12-14 08:32:06', 5, 80, 0, 30),
(114, 50, 8, 4, 80, '2026-12-14 08:32:06', '2026-12-14 08:32:06', 5, 80, 0, 30),
(115, 51, 8, 5, 80, '2026-12-14 08:32:06', '2026-12-14 08:32:06', 5, 80, 0, 30),
(116, 52, 8, 6, 80, '2026-12-14 08:32:06', '2026-12-14 08:32:06', 5, 80, 0, 30),
(117, 1, 10, 1, 80, '2026-12-14 17:39:40', '2026-12-14 17:39:40', 7, 80, 0, 40),
(118, 2, 10, 2, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(119, 3, 10, 3, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(120, 4, 10, 4, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(121, 5, 10, 5, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(122, 6, 10, 6, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(123, 7, 10, 7, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(124, 8, 10, 8, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(125, 9, 5, 1, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(126, 10, 5, 2, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(127, 11, 5, 3, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(128, 12, 5, 4, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(129, 13, 5, 5, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(130, 14, 5, 6, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(131, 15, 5, 7, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(132, 16, 5, 8, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(133, 17, 6, 1, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(134, 18, 6, 2, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(135, 19, 6, 3, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(136, 20, 6, 4, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(137, 21, 6, 5, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(138, 22, 6, 6, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(139, 23, 6, 7, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(140, 24, 6, 8, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(141, 25, 7, 1, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(142, 26, 7, 2, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(143, 27, 7, 3, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(144, 28, 7, 4, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(145, 29, 7, 5, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(146, 30, 7, 6, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(147, 31, 7, 7, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(148, 32, 7, 8, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 7, 80, 0, 40),
(149, 77, 5, 4, 80, '2026-12-14 17:39:41', '2026-12-14 17:39:41', 8, 80, 0, 35),
(150, 78, 5, 5, 80, '2026-12-14 17:39:42', '2026-12-14 17:39:42', 8, 80, 0, 35),
(151, 79, 5, 6, 80, '2026-12-14 17:39:42', '2026-12-14 17:39:42', 8, 80, 0, 35),
(152, 80, 5, 7, 80, '2026-12-14 17:39:42', '2026-12-14 17:39:42', 8, 80, 0, 35),
(153, 81, 5, 8, 80, '2026-12-14 17:39:42', '2026-12-14 17:39:42', 8, 80, 0, 35),
(154, 82, 6, 4, 80, '2026-12-14 17:39:42', '2026-12-14 17:39:42', 8, 80, 0, 35),
(155, 83, 6, 5, 80, '2026-12-14 17:39:42', '2026-12-14 17:39:42', 8, 80, 0, 35),
(156, 84, 6, 6, 80, '2026-12-14 17:39:42', '2026-12-14 17:39:42', 8, 80, 0, 35),
(157, 85, 6, 7, 80, '2026-12-14 17:39:42', '2026-12-14 17:39:42', 8, 80, 0, 35),
(158, 86, 6, 8, 80, '2026-12-14 17:39:42', '2026-12-14 17:39:42', 8, 80, 0, 35),
(159, 87, 7, 4, 80, '2026-12-14 17:39:42', '2026-12-14 17:39:42', 8, 80, 0, 35),
(160, 88, 7, 5, 80, '2026-12-14 17:39:42', '2026-12-14 17:39:42', 8, 80, 0, 35),
(161, 89, 7, 6, 80, '2026-12-14 17:39:42', '2026-12-14 17:39:42', 8, 80, 0, 35),
(162, 90, 7, 7, 80, '2026-12-14 17:39:42', '2026-12-14 17:39:42', 8, 80, 0, 35),
(163, 91, 7, 8, 80, '2026-12-14 17:39:42', '2026-12-14 17:39:42', 8, 80, 0, 35),
(164, 92, 8, 4, 80, '2026-12-14 17:39:42', '2026-12-14 17:39:42', 8, 80, 0, 35),
(165, 93, 8, 5, 80, '2026-12-14 17:39:42', '2026-12-14 17:39:42', 8, 80, 0, 35),
(166, 94, 8, 6, 80, '2026-12-14 17:39:42', '2026-12-14 17:39:42', 8, 80, 0, 35),
(167, 95, 8, 7, 80, '2026-12-14 17:39:42', '2026-12-14 17:39:42', 8, 80, 0, 35),
(168, 96, 8, 8, 80, '2026-12-14 17:39:42', '2026-12-14 17:39:42', 8, 80, 0, 35);

-- --------------------------------------------------------

--
-- Structure de la table `password_reset_tokens`
--

CREATE TABLE `password_reset_tokens` (
  `email` varchar(255) NOT NULL,
  `token` varchar(255) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Structure de la table `registros_aulas`
--

CREATE TABLE `registros_aulas` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `oferta_disciplina_id` bigint(20) UNSIGNED NOT NULL,
  `data_aula` date NOT NULL,
  `horas_realizadas` int(10) UNSIGNED NOT NULL,
  `tipo_atividade` varchar(30) NOT NULL,
  `conteudo_ministrado` text NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `registros_aulas`
--

INSERT INTO `registros_aulas` (`id`, `oferta_disciplina_id`, `data_aula`, `horas_realizadas`, `tipo_atividade`, `conteudo_ministrado`, `created_at`, `updated_at`) VALUES
(1, 1, '2026-09-01', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(2, 1, '2026-09-02', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(3, 1, '2026-09-03', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(4, 1, '2026-09-04', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(5, 1, '2026-09-05', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(6, 1, '2026-09-06', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(7, 1, '2026-09-07', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(8, 1, '2026-09-08', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(9, 1, '2026-09-09', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(10, 1, '2026-09-10', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(11, 1, '2026-09-11', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(12, 1, '2026-09-12', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(13, 1, '2026-09-13', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(14, 1, '2026-09-14', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(15, 1, '2026-09-15', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(16, 1, '2026-09-16', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(17, 1, '2026-09-17', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(18, 1, '2026-09-18', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(19, 1, '2026-09-19', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(20, 1, '2026-09-20', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Fundamentos de Enfermagem', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(21, 2, '2026-09-01', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia I', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(22, 2, '2026-09-02', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia I', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(23, 2, '2026-09-03', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia I', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(24, 2, '2026-09-04', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia I', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(25, 2, '2026-09-05', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia I', '2026-12-14 08:11:44', '2026-12-14 16:43:50'),
(26, 2, '2026-09-06', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(27, 2, '2026-09-07', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(28, 2, '2026-09-08', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(29, 2, '2026-09-09', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(30, 2, '2026-09-10', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(31, 3, '2026-09-01', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(32, 3, '2026-09-02', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(33, 3, '2026-09-03', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(34, 3, '2026-09-04', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(35, 33, '2026-09-01', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(36, 33, '2026-09-02', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(37, 33, '2026-09-03', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(38, 33, '2026-09-04', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(39, 33, '2026-09-05', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(40, 33, '2026-09-06', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(41, 33, '2026-09-07', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(42, 33, '2026-09-08', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(43, 33, '2026-09-09', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(44, 33, '2026-09-10', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(45, 33, '2026-09-11', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(46, 33, '2026-09-12', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(47, 33, '2026-09-13', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(48, 33, '2026-09-14', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(49, 33, '2026-09-15', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(50, 33, '2026-09-16', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(51, 33, '2026-09-17', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(52, 33, '2026-09-18', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(53, 33, '2026-09-19', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(54, 33, '2026-09-20', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(55, 34, '2026-09-01', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(56, 34, '2026-09-02', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(57, 34, '2026-09-03', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(58, 34, '2026-09-04', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(59, 34, '2026-09-05', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(60, 34, '2026-09-06', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(61, 34, '2026-09-07', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(62, 34, '2026-09-08', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(63, 34, '2026-09-09', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(64, 34, '2026-09-10', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(65, 35, '2026-09-01', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(66, 35, '2026-09-02', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(67, 35, '2026-09-03', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(68, 35, '2026-09-04', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(69, 53, '2026-09-01', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(70, 53, '2026-09-02', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(71, 53, '2026-09-03', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(72, 53, '2026-09-04', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(73, 53, '2026-09-05', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(74, 53, '2026-09-06', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(75, 53, '2026-09-07', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(76, 53, '2026-09-08', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(77, 53, '2026-09-09', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(78, 53, '2026-09-10', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(79, 53, '2026-09-11', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(80, 53, '2026-09-12', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(81, 53, '2026-09-13', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(82, 53, '2026-09-14', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(83, 53, '2026-09-15', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(84, 53, '2026-09-16', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(85, 53, '2026-09-17', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(86, 53, '2026-09-18', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(87, 53, '2026-09-19', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(88, 53, '2026-09-20', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gerontologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(89, 54, '2026-09-01', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Cuidados Básicos', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(90, 54, '2026-09-02', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Cuidados Básicos', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(91, 54, '2026-09-03', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Cuidados Básicos', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(92, 54, '2026-09-04', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Cuidados Básicos', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(93, 54, '2026-09-05', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Cuidados Básicos', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(94, 54, '2026-09-06', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Cuidados Básicos', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(95, 54, '2026-09-07', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Cuidados Básicos', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(96, 54, '2026-09-08', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Cuidados Básicos', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(97, 54, '2026-09-09', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Cuidados Básicos', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(98, 54, '2026-09-10', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Cuidados Básicos', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(99, 55, '2026-09-01', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Humana', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(100, 55, '2026-09-02', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Humana', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(101, 55, '2026-09-03', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Humana', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(102, 55, '2026-09-04', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Humana', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(103, 77, '2026-09-01', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(104, 77, '2026-09-02', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(105, 77, '2026-09-03', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(106, 77, '2026-09-04', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(107, 77, '2026-09-05', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(108, 77, '2026-09-06', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(109, 77, '2026-09-07', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(110, 77, '2026-09-08', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(111, 77, '2026-09-09', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(112, 77, '2026-09-10', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(113, 77, '2026-09-11', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(114, 77, '2026-09-12', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(115, 77, '2026-09-13', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(116, 77, '2026-09-14', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(117, 77, '2026-09-15', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(118, 77, '2026-09-16', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(119, 77, '2026-09-17', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(120, 77, '2026-09-18', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(121, 77, '2026-09-19', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(122, 77, '2026-09-20', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Laboratorial', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(123, 78, '2026-09-01', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(124, 78, '2026-09-02', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(125, 78, '2026-09-03', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(126, 78, '2026-09-04', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(127, 78, '2026-09-05', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(128, 78, '2026-09-06', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(129, 78, '2026-09-07', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(130, 78, '2026-09-08', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(131, 78, '2026-09-09', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(132, 78, '2026-09-10', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia e Fisiologia', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(133, 79, '2026-09-01', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Química Aplicada', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(134, 79, '2026-09-02', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Química Aplicada', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(135, 79, '2026-09-03', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Química Aplicada', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(136, 79, '2026-09-04', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Química Aplicada', '2026-12-14 08:11:45', '2026-12-14 16:43:50'),
(137, 97, '2024-07-29', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(138, 97, '2024-07-31', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(139, 97, '2024-08-05', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(140, 97, '2024-08-07', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(141, 97, '2024-08-12', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(142, 97, '2024-08-14', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(143, 97, '2024-08-19', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(144, 97, '2024-08-21', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(145, 97, '2024-08-26', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(146, 97, '2024-08-28', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(147, 97, '2024-09-02', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(148, 97, '2024-09-04', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(149, 97, '2024-09-09', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(150, 97, '2024-09-11', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(151, 97, '2024-09-16', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(152, 97, '2024-09-18', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(153, 97, '2024-09-23', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(154, 97, '2024-09-25', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(155, 97, '2024-09-30', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(156, 97, '2024-10-02', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental I', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(157, 98, '2024-07-30', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(158, 98, '2024-08-01', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(159, 98, '2024-08-06', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(160, 98, '2024-08-08', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(161, 98, '2024-08-13', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(162, 98, '2024-08-15', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(163, 98, '2024-08-20', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(164, 98, '2024-08-22', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(165, 98, '2024-08-27', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(166, 98, '2024-08-29', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(167, 98, '2024-09-03', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(168, 98, '2024-09-05', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(169, 98, '2024-09-10', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(170, 98, '2024-09-12', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(171, 98, '2024-09-17', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(172, 98, '2024-09-19', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(173, 98, '2024-09-24', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(174, 98, '2024-09-26', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(175, 98, '2024-10-01', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(176, 98, '2024-10-03', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Biossegurança Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(177, 99, '2024-07-31', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(178, 99, '2024-08-02', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(179, 99, '2024-08-07', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(180, 99, '2024-08-09', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(181, 99, '2024-08-14', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(182, 99, '2024-08-16', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(183, 99, '2024-08-21', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(184, 99, '2024-08-23', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(185, 99, '2024-08-28', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(186, 99, '2024-08-30', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(187, 99, '2024-09-04', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(188, 99, '2024-09-06', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(189, 99, '2024-09-11', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(190, 99, '2024-09-13', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(191, 99, '2024-09-18', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(192, 99, '2024-09-20', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(193, 99, '2024-09-25', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(194, 99, '2024-09-27', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(195, 99, '2024-10-02', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(196, 99, '2024-10-04', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Introdução à Saúde Bucal', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(197, 100, '2024-08-01', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(198, 100, '2024-07-29', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(199, 100, '2024-08-08', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(200, 100, '2024-08-05', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(201, 100, '2024-08-15', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(202, 100, '2024-08-12', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(203, 100, '2024-08-22', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(204, 100, '2024-08-19', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(205, 100, '2024-08-29', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(206, 100, '2024-08-26', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(207, 100, '2024-09-05', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(208, 100, '2024-09-02', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(209, 100, '2024-09-12', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(210, 100, '2024-09-09', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(211, 100, '2024-09-19', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(212, 100, '2024-09-16', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(213, 100, '2024-09-26', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(214, 100, '2024-09-23', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(215, 100, '2024-10-03', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(216, 100, '2024-09-30', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ética Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(217, 101, '2024-08-02', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(218, 101, '2024-07-30', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(219, 101, '2024-08-09', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(220, 101, '2024-08-06', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(221, 101, '2024-08-16', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(222, 101, '2024-08-13', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(223, 101, '2024-08-23', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(224, 101, '2024-08-20', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(225, 101, '2024-08-30', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(226, 101, '2024-08-27', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(227, 101, '2024-09-06', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(228, 101, '2024-09-03', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(229, 101, '2024-09-13', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(230, 101, '2024-09-10', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(231, 101, '2024-09-20', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(232, 101, '2024-09-17', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(233, 101, '2024-09-27', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(234, 101, '2024-09-24', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(235, 101, '2024-10-04', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(236, 101, '2024-10-01', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Informática Aplicada', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(237, 102, '2025-02-03', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(238, 102, '2025-02-05', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(239, 102, '2025-02-10', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(240, 102, '2025-02-12', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(241, 102, '2025-02-17', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(242, 102, '2025-02-19', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(243, 102, '2025-02-24', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(244, 102, '2025-02-26', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(245, 102, '2025-03-03', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(246, 102, '2025-03-05', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(247, 102, '2025-03-10', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(248, 102, '2025-03-12', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(249, 102, '2025-03-17', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(250, 102, '2025-03-19', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(251, 102, '2025-03-24', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(252, 102, '2025-03-26', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(253, 102, '2025-03-31', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(254, 102, '2025-04-02', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(255, 102, '2025-04-07', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(256, 102, '2025-04-09', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Anatomia Dental II', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(257, 103, '2025-02-04', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(258, 103, '2025-02-06', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(259, 103, '2025-02-11', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(260, 103, '2025-02-13', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(261, 103, '2025-02-18', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(262, 103, '2025-02-20', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(263, 103, '2025-02-25', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(264, 103, '2025-02-27', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(265, 103, '2025-03-04', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(266, 103, '2025-03-06', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(267, 103, '2025-03-11', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(268, 103, '2025-03-13', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(269, 103, '2025-03-18', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(270, 103, '2025-03-20', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(271, 103, '2025-03-25', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(272, 103, '2025-03-27', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(273, 103, '2025-04-01', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(274, 103, '2025-04-03', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(275, 103, '2025-04-08', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(276, 103, '2025-04-10', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Microbiologia Oral', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(277, 104, '2025-02-05', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(278, 104, '2025-02-07', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(279, 104, '2025-02-12', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(280, 104, '2025-02-14', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(281, 104, '2025-02-19', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(282, 104, '2025-02-21', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(283, 104, '2025-02-26', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(284, 104, '2025-02-28', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(285, 104, '2025-03-05', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(286, 104, '2025-03-07', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(287, 104, '2025-03-12', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(288, 104, '2025-03-14', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(289, 104, '2025-03-19', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(290, 104, '2025-03-21', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(291, 104, '2025-03-26', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(292, 104, '2025-03-28', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(293, 104, '2025-04-02', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(294, 104, '2025-04-04', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(295, 104, '2025-04-09', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(296, 104, '2025-04-11', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Materiais Dentários', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(297, 105, '2025-02-06', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(298, 105, '2025-02-03', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(299, 105, '2025-02-13', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(300, 105, '2025-02-10', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(301, 105, '2025-02-20', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(302, 105, '2025-02-17', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(303, 105, '2025-02-27', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(304, 105, '2025-02-24', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(305, 105, '2025-03-06', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(306, 105, '2025-03-03', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(307, 105, '2025-03-13', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(308, 105, '2025-03-10', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(309, 105, '2025-03-20', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(310, 105, '2025-03-17', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(311, 105, '2025-03-27', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(312, 105, '2025-03-24', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(313, 105, '2025-04-03', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(314, 105, '2025-03-31', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(315, 105, '2025-04-10', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(316, 105, '2025-04-07', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Radiologia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(317, 106, '2025-02-07', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(318, 106, '2025-02-04', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(319, 106, '2025-02-14', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(320, 106, '2025-02-11', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(321, 106, '2025-02-21', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(322, 106, '2025-02-18', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(323, 106, '2025-02-28', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50');
INSERT INTO `registros_aulas` (`id`, `oferta_disciplina_id`, `data_aula`, `horas_realizadas`, `tipo_atividade`, `conteudo_ministrado`, `created_at`, `updated_at`) VALUES
(324, 106, '2025-02-25', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(325, 106, '2025-03-07', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(326, 106, '2025-03-04', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(327, 106, '2025-03-14', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(328, 106, '2025-03-11', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(329, 106, '2025-03-21', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(330, 106, '2025-03-18', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(331, 106, '2025-03-28', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(332, 106, '2025-03-25', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(333, 106, '2025-04-04', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(334, 106, '2025-04-01', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(335, 106, '2025-04-11', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(336, 106, '2025-04-08', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Ergonomia Odontológica', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(337, 107, '2025-07-28', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(338, 107, '2025-07-30', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(339, 107, '2025-08-04', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(340, 107, '2025-08-06', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(341, 107, '2025-08-11', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(342, 107, '2025-08-13', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(343, 107, '2025-08-18', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(344, 107, '2025-08-20', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(345, 107, '2025-08-25', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(346, 107, '2025-08-27', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(347, 107, '2025-09-01', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(348, 107, '2025-09-03', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(349, 107, '2025-09-08', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(350, 107, '2025-09-10', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(351, 107, '2025-09-15', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(352, 107, '2025-09-17', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(353, 107, '2025-09-22', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(354, 107, '2025-09-24', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(355, 107, '2025-09-29', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(356, 107, '2025-10-01', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Dentística', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(357, 108, '2025-07-29', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:05', '2026-12-14 16:43:50'),
(358, 108, '2025-07-31', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(359, 108, '2025-08-05', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(360, 108, '2025-08-07', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(361, 108, '2025-08-12', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(362, 108, '2025-08-14', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(363, 108, '2025-08-19', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(364, 108, '2025-08-21', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(365, 108, '2025-08-26', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(366, 108, '2025-08-28', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(367, 108, '2025-09-02', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(368, 108, '2025-09-04', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(369, 108, '2025-09-09', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(370, 108, '2025-09-11', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(371, 108, '2025-09-16', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(372, 108, '2025-09-18', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(373, 108, '2025-09-23', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(374, 108, '2025-09-25', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(375, 108, '2025-09-30', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(376, 108, '2025-10-02', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Periodontia', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(377, 109, '2025-07-30', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(378, 109, '2025-08-01', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(379, 109, '2025-08-06', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(380, 109, '2025-08-08', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(381, 109, '2025-08-13', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(382, 109, '2025-08-15', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(383, 109, '2025-08-20', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(384, 109, '2025-08-22', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(385, 109, '2025-08-27', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(386, 109, '2025-08-29', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(387, 109, '2025-09-03', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(388, 109, '2025-09-05', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(389, 109, '2025-09-10', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(390, 109, '2025-09-12', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(391, 109, '2025-09-17', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(392, 109, '2025-09-19', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(393, 109, '2025-09-24', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(394, 109, '2025-09-26', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(395, 109, '2025-10-01', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(396, 109, '2025-10-03', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Odontologia Preventiva', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(397, 110, '2025-07-31', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(398, 110, '2025-07-28', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(399, 110, '2025-08-07', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(400, 110, '2025-08-04', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(401, 110, '2025-08-14', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(402, 110, '2025-08-11', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(403, 110, '2025-08-21', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(404, 110, '2025-08-18', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(405, 110, '2025-08-28', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(406, 110, '2025-08-25', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(407, 110, '2025-09-04', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(408, 110, '2025-09-01', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(409, 110, '2025-09-11', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(410, 110, '2025-09-08', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(411, 110, '2025-09-18', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(412, 110, '2025-09-15', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(413, 110, '2025-09-25', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(414, 110, '2025-09-22', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(415, 110, '2025-10-02', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(416, 110, '2025-09-29', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Instrumentação Odontológica', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(417, 111, '2025-08-01', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(418, 111, '2025-07-29', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(419, 111, '2025-08-08', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(420, 111, '2025-08-05', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(421, 111, '2025-08-15', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(422, 111, '2025-08-12', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(423, 111, '2025-08-22', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(424, 111, '2025-08-19', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(425, 111, '2025-08-29', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(426, 111, '2025-08-26', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(427, 111, '2025-09-05', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(428, 111, '2025-09-02', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(429, 111, '2025-09-12', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(430, 111, '2025-09-09', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(431, 111, '2025-09-19', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(432, 111, '2025-09-16', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(433, 111, '2025-09-26', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(434, 111, '2025-09-23', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(435, 111, '2025-10-03', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(436, 111, '2025-09-30', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Educação em Saúde Bucal', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(437, 112, '2026-02-02', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(438, 112, '2026-02-04', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(439, 112, '2026-02-09', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(440, 112, '2026-02-11', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(441, 112, '2026-02-16', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(442, 112, '2026-02-18', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(443, 112, '2026-02-23', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(444, 112, '2026-02-25', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(445, 112, '2026-03-02', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(446, 112, '2026-03-04', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(447, 112, '2026-03-09', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(448, 112, '2026-03-11', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(449, 112, '2026-03-16', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(450, 112, '2026-03-18', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(451, 112, '2026-03-23', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(452, 112, '2026-03-25', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(453, 112, '2026-03-30', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(454, 112, '2026-04-01', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(455, 112, '2026-04-06', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(456, 112, '2026-04-08', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Urgências Odontológicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(457, 113, '2026-02-03', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(458, 113, '2026-02-05', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(459, 113, '2026-02-10', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(460, 113, '2026-02-12', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(461, 113, '2026-02-17', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(462, 113, '2026-02-19', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(463, 113, '2026-02-24', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(464, 113, '2026-02-26', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(465, 113, '2026-03-03', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(466, 113, '2026-03-05', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(467, 113, '2026-03-10', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(468, 113, '2026-03-12', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(469, 113, '2026-03-17', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(470, 113, '2026-03-19', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(471, 113, '2026-03-24', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(472, 113, '2026-03-26', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(473, 113, '2026-03-31', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(474, 113, '2026-04-02', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(475, 113, '2026-04-07', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(476, 113, '2026-04-09', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Gestão de Serviços Odontológicos', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(477, 114, '2026-02-04', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(478, 114, '2026-02-06', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(479, 114, '2026-02-11', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(480, 114, '2026-02-13', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(481, 114, '2026-02-18', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(482, 114, '2026-02-20', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(483, 114, '2026-02-25', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(484, 114, '2026-02-27', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(485, 114, '2026-03-04', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(486, 114, '2026-03-06', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(487, 114, '2026-03-11', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(488, 114, '2026-03-13', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(489, 114, '2026-03-18', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(490, 114, '2026-03-20', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(491, 114, '2026-03-25', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(492, 114, '2026-03-27', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(493, 114, '2026-04-01', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(494, 114, '2026-04-03', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(495, 114, '2026-04-08', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(496, 114, '2026-04-10', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Práticas Clínicas', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(497, 115, '2026-02-05', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(498, 115, '2026-02-02', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(499, 115, '2026-02-12', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(500, 115, '2026-02-09', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(501, 115, '2026-02-19', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(502, 115, '2026-02-16', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(503, 115, '2026-02-26', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(504, 115, '2026-02-23', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(505, 115, '2026-03-05', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(506, 115, '2026-03-02', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(507, 115, '2026-03-12', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(508, 115, '2026-03-09', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(509, 115, '2026-03-19', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(510, 115, '2026-03-16', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(511, 115, '2026-03-26', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(512, 115, '2026-03-23', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(513, 115, '2026-04-02', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(514, 115, '2026-03-30', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(515, 115, '2026-04-09', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(516, 115, '2026-04-06', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Estágio Supervisionado', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(517, 116, '2026-02-06', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(518, 116, '2026-02-03', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(519, 116, '2026-02-13', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(520, 116, '2026-02-10', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(521, 116, '2026-02-20', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(522, 116, '2026-02-17', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(523, 116, '2026-02-27', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(524, 116, '2026-02-24', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(525, 116, '2026-03-06', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(526, 116, '2026-03-03', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(527, 116, '2026-03-13', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(528, 116, '2026-03-10', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(529, 116, '2026-03-20', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(530, 116, '2026-03-17', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(531, 116, '2026-03-27', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(532, 116, '2026-03-24', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(533, 116, '2026-04-03', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(534, 116, '2026-03-31', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(535, 116, '2026-04-10', 4, 'Teórica', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(536, 116, '2026-04-07', 4, 'Prática', 'Estudo orientado e atividades de aprendizagem: Projeto Integrador', '2026-12-14 08:32:06', '2026-12-14 16:43:50'),
(537, 117, '2024-01-29', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:40', '2026-12-14 17:39:40'),
(538, 117, '2024-01-31', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:40', '2026-12-14 17:39:40'),
(539, 117, '2024-02-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(540, 117, '2024-02-07', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(541, 117, '2024-02-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(542, 117, '2024-02-14', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(543, 117, '2024-02-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(544, 117, '2024-02-21', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(545, 117, '2024-02-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(546, 117, '2024-02-28', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(547, 117, '2024-03-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(548, 117, '2024-03-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(549, 117, '2024-03-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(550, 117, '2024-03-13', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(551, 117, '2024-03-18', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(552, 117, '2024-03-20', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(553, 117, '2024-03-25', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(554, 117, '2024-03-27', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(555, 117, '2024-04-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(556, 117, '2024-04-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(557, 118, '2024-01-30', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(558, 118, '2024-02-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(559, 118, '2024-02-06', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(560, 118, '2024-02-08', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(561, 118, '2024-02-13', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(562, 118, '2024-02-15', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(563, 118, '2024-02-20', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(564, 118, '2024-02-22', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(565, 118, '2024-02-27', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(566, 118, '2024-02-29', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(567, 118, '2024-03-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(568, 118, '2024-03-07', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(569, 118, '2024-03-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(570, 118, '2024-03-14', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(571, 118, '2024-03-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(572, 118, '2024-03-21', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(573, 118, '2024-03-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(574, 118, '2024-03-28', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(575, 118, '2024-04-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(576, 118, '2024-04-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(577, 119, '2024-01-31', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(578, 119, '2024-02-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(579, 119, '2024-02-07', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(580, 119, '2024-02-09', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(581, 119, '2024-02-14', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(582, 119, '2024-02-16', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(583, 119, '2024-02-21', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(584, 119, '2024-02-23', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(585, 119, '2024-02-28', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(586, 119, '2024-03-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(587, 119, '2024-03-06', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(588, 119, '2024-03-08', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(589, 119, '2024-03-13', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(590, 119, '2024-03-15', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(591, 119, '2024-03-20', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(592, 119, '2024-03-22', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(593, 119, '2024-03-27', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(594, 119, '2024-03-29', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(595, 119, '2024-04-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(596, 119, '2024-04-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(597, 120, '2024-02-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(598, 120, '2024-01-29', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(599, 120, '2024-02-08', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(600, 120, '2024-02-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(601, 120, '2024-02-15', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(602, 120, '2024-02-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(603, 120, '2024-02-22', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(604, 120, '2024-02-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(605, 120, '2024-02-29', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(606, 120, '2024-02-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(607, 120, '2024-03-07', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(608, 120, '2024-03-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(609, 120, '2024-03-14', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(610, 120, '2024-03-11', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(611, 120, '2024-03-21', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(612, 120, '2024-03-18', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(613, 120, '2024-03-28', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(614, 120, '2024-03-25', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(615, 120, '2024-04-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(616, 120, '2024-04-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(617, 121, '2024-02-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(618, 121, '2024-01-30', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(619, 121, '2024-02-09', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(620, 121, '2024-02-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(621, 121, '2024-02-16', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(622, 121, '2024-02-13', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(623, 121, '2024-02-23', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(624, 121, '2024-02-20', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(625, 121, '2024-03-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(626, 121, '2024-02-27', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(627, 121, '2024-03-08', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(628, 121, '2024-03-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(629, 121, '2024-03-15', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(630, 121, '2024-03-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(631, 121, '2024-03-22', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(632, 121, '2024-03-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(633, 121, '2024-03-29', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(634, 121, '2024-03-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(635, 121, '2024-04-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(636, 121, '2024-04-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(637, 122, '2024-01-29', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(638, 122, '2024-01-31', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(639, 122, '2024-02-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(640, 122, '2024-02-07', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(641, 122, '2024-02-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(642, 122, '2024-02-14', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(643, 122, '2024-02-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(644, 122, '2024-02-21', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(645, 122, '2024-02-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(646, 122, '2024-02-28', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(647, 122, '2024-03-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(648, 122, '2024-03-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(649, 122, '2024-03-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(650, 122, '2024-03-13', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(651, 122, '2024-03-18', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(652, 122, '2024-03-20', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(653, 122, '2024-03-25', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(654, 122, '2024-03-27', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(655, 122, '2024-04-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(656, 122, '2024-04-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(657, 123, '2024-01-30', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(658, 123, '2024-02-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(659, 123, '2024-02-06', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(660, 123, '2024-02-08', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(661, 123, '2024-02-13', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(662, 123, '2024-02-15', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(663, 123, '2024-02-20', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(664, 123, '2024-02-22', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(665, 123, '2024-02-27', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(666, 123, '2024-02-29', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(667, 123, '2024-03-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41');
INSERT INTO `registros_aulas` (`id`, `oferta_disciplina_id`, `data_aula`, `horas_realizadas`, `tipo_atividade`, `conteudo_ministrado`, `created_at`, `updated_at`) VALUES
(668, 123, '2024-03-07', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(669, 123, '2024-03-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(670, 123, '2024-03-14', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(671, 123, '2024-03-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(672, 123, '2024-03-21', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(673, 123, '2024-03-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(674, 123, '2024-03-28', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(675, 123, '2024-04-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(676, 123, '2024-04-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(677, 124, '2024-01-31', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(678, 124, '2024-02-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(679, 124, '2024-02-07', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(680, 124, '2024-02-09', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(681, 124, '2024-02-14', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(682, 124, '2024-02-16', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(683, 124, '2024-02-21', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(684, 124, '2024-02-23', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(685, 124, '2024-02-28', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(686, 124, '2024-03-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(687, 124, '2024-03-06', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(688, 124, '2024-03-08', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(689, 124, '2024-03-13', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(690, 124, '2024-03-15', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(691, 124, '2024-03-20', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(692, 124, '2024-03-22', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(693, 124, '2024-03-27', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(694, 124, '2024-03-29', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(695, 124, '2024-04-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(696, 124, '2024-04-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(697, 125, '2024-07-29', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(698, 125, '2024-07-31', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(699, 125, '2024-08-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(700, 125, '2024-08-07', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(701, 125, '2024-08-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(702, 125, '2024-08-14', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(703, 125, '2024-08-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(704, 125, '2024-08-21', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(705, 125, '2024-08-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(706, 125, '2024-08-28', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(707, 125, '2024-09-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(708, 125, '2024-09-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(709, 125, '2024-09-09', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(710, 125, '2024-09-11', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(711, 125, '2024-09-16', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(712, 125, '2024-09-18', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(713, 125, '2024-09-23', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(714, 125, '2024-09-25', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(715, 125, '2024-09-30', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(716, 125, '2024-10-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(717, 126, '2024-07-30', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(718, 126, '2024-08-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(719, 126, '2024-08-06', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(720, 126, '2024-08-08', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(721, 126, '2024-08-13', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(722, 126, '2024-08-15', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(723, 126, '2024-08-20', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(724, 126, '2024-08-22', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(725, 126, '2024-08-27', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(726, 126, '2024-08-29', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(727, 126, '2024-09-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(728, 126, '2024-09-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(729, 126, '2024-09-10', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(730, 126, '2024-09-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(731, 126, '2024-09-17', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(732, 126, '2024-09-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(733, 126, '2024-09-24', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(734, 126, '2024-09-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(735, 126, '2024-10-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(736, 126, '2024-10-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(737, 127, '2024-07-31', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(738, 127, '2024-08-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(739, 127, '2024-08-07', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(740, 127, '2024-08-09', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(741, 127, '2024-08-14', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(742, 127, '2024-08-16', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(743, 127, '2024-08-21', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(744, 127, '2024-08-23', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(745, 127, '2024-08-28', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(746, 127, '2024-08-30', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(747, 127, '2024-09-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(748, 127, '2024-09-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(749, 127, '2024-09-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(750, 127, '2024-09-13', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(751, 127, '2024-09-18', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(752, 127, '2024-09-20', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(753, 127, '2024-09-25', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(754, 127, '2024-09-27', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(755, 127, '2024-10-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(756, 127, '2024-10-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(757, 128, '2024-08-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(758, 128, '2024-07-29', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(759, 128, '2024-08-08', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(760, 128, '2024-08-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(761, 128, '2024-08-15', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(762, 128, '2024-08-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(763, 128, '2024-08-22', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(764, 128, '2024-08-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(765, 128, '2024-08-29', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(766, 128, '2024-08-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(767, 128, '2024-09-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(768, 128, '2024-09-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(769, 128, '2024-09-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(770, 128, '2024-09-09', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(771, 128, '2024-09-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(772, 128, '2024-09-16', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(773, 128, '2024-09-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(774, 128, '2024-09-23', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(775, 128, '2024-10-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(776, 128, '2024-09-30', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(777, 129, '2024-08-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(778, 129, '2024-07-30', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(779, 129, '2024-08-09', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(780, 129, '2024-08-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(781, 129, '2024-08-16', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(782, 129, '2024-08-13', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(783, 129, '2024-08-23', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(784, 129, '2024-08-20', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(785, 129, '2024-08-30', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(786, 129, '2024-08-27', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(787, 129, '2024-09-06', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(788, 129, '2024-09-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(789, 129, '2024-09-13', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(790, 129, '2024-09-10', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(791, 129, '2024-09-20', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(792, 129, '2024-09-17', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(793, 129, '2024-09-27', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(794, 129, '2024-09-24', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(795, 129, '2024-10-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(796, 129, '2024-10-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(797, 130, '2024-07-29', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(798, 130, '2024-07-31', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(799, 130, '2024-08-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(800, 130, '2024-08-07', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(801, 130, '2024-08-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(802, 130, '2024-08-14', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(803, 130, '2024-08-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(804, 130, '2024-08-21', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(805, 130, '2024-08-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(806, 130, '2024-08-28', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(807, 130, '2024-09-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(808, 130, '2024-09-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(809, 130, '2024-09-09', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(810, 130, '2024-09-11', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(811, 130, '2024-09-16', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(812, 130, '2024-09-18', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(813, 130, '2024-09-23', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(814, 130, '2024-09-25', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(815, 130, '2024-09-30', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(816, 130, '2024-10-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(817, 131, '2024-07-30', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(818, 131, '2024-08-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(819, 131, '2024-08-06', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(820, 131, '2024-08-08', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(821, 131, '2024-08-13', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(822, 131, '2024-08-15', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(823, 131, '2024-08-20', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(824, 131, '2024-08-22', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(825, 131, '2024-08-27', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(826, 131, '2024-08-29', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(827, 131, '2024-09-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(828, 131, '2024-09-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(829, 131, '2024-09-10', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(830, 131, '2024-09-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(831, 131, '2024-09-17', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(832, 131, '2024-09-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(833, 131, '2024-09-24', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(834, 131, '2024-09-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(835, 131, '2024-10-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(836, 131, '2024-10-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(837, 132, '2024-07-31', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(838, 132, '2024-08-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(839, 132, '2024-08-07', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(840, 132, '2024-08-09', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(841, 132, '2024-08-14', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(842, 132, '2024-08-16', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(843, 132, '2024-08-21', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(844, 132, '2024-08-23', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(845, 132, '2024-08-28', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(846, 132, '2024-08-30', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(847, 132, '2024-09-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(848, 132, '2024-09-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(849, 132, '2024-09-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(850, 132, '2024-09-13', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(851, 132, '2024-09-18', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(852, 132, '2024-09-20', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(853, 132, '2024-09-25', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(854, 132, '2024-09-27', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(855, 132, '2024-10-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(856, 132, '2024-10-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(857, 133, '2025-02-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(858, 133, '2025-02-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(859, 133, '2025-02-10', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(860, 133, '2025-02-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(861, 133, '2025-02-17', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(862, 133, '2025-02-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(863, 133, '2025-02-24', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(864, 133, '2025-02-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(865, 133, '2025-03-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(866, 133, '2025-03-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(867, 133, '2025-03-10', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(868, 133, '2025-03-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(869, 133, '2025-03-17', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(870, 133, '2025-03-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(871, 133, '2025-03-24', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(872, 133, '2025-03-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(873, 133, '2025-03-31', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(874, 133, '2025-04-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(875, 133, '2025-04-07', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(876, 133, '2025-04-09', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(877, 134, '2025-02-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(878, 134, '2025-02-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(879, 134, '2025-02-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(880, 134, '2025-02-13', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(881, 134, '2025-02-18', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(882, 134, '2025-02-20', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(883, 134, '2025-02-25', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(884, 134, '2025-02-27', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(885, 134, '2025-03-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(886, 134, '2025-03-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(887, 134, '2025-03-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(888, 134, '2025-03-13', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(889, 134, '2025-03-18', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(890, 134, '2025-03-20', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(891, 134, '2025-03-25', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(892, 134, '2025-03-27', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(893, 134, '2025-04-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(894, 134, '2025-04-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(895, 134, '2025-04-08', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(896, 134, '2025-04-10', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(897, 135, '2025-02-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(898, 135, '2025-02-07', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(899, 135, '2025-02-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(900, 135, '2025-02-14', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(901, 135, '2025-02-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(902, 135, '2025-02-21', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(903, 135, '2025-02-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(904, 135, '2025-02-28', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(905, 135, '2025-03-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(906, 135, '2025-03-07', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(907, 135, '2025-03-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(908, 135, '2025-03-14', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(909, 135, '2025-03-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(910, 135, '2025-03-21', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(911, 135, '2025-03-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(912, 135, '2025-03-28', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(913, 135, '2025-04-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(914, 135, '2025-04-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(915, 135, '2025-04-09', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(916, 135, '2025-04-11', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(917, 136, '2025-02-06', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(918, 136, '2025-02-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(919, 136, '2025-02-13', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(920, 136, '2025-02-10', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(921, 136, '2025-02-20', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(922, 136, '2025-02-17', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(923, 136, '2025-02-27', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(924, 136, '2025-02-24', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(925, 136, '2025-03-06', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(926, 136, '2025-03-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(927, 136, '2025-03-13', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(928, 136, '2025-03-10', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(929, 136, '2025-03-20', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(930, 136, '2025-03-17', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(931, 136, '2025-03-27', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(932, 136, '2025-03-24', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(933, 136, '2025-04-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(934, 136, '2025-03-31', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(935, 136, '2025-04-10', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(936, 136, '2025-04-07', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(937, 137, '2025-02-07', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(938, 137, '2025-02-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(939, 137, '2025-02-14', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(940, 137, '2025-02-11', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(941, 137, '2025-02-21', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(942, 137, '2025-02-18', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(943, 137, '2025-02-28', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(944, 137, '2025-02-25', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(945, 137, '2025-03-07', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(946, 137, '2025-03-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(947, 137, '2025-03-14', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(948, 137, '2025-03-11', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(949, 137, '2025-03-21', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(950, 137, '2025-03-18', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(951, 137, '2025-03-28', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(952, 137, '2025-03-25', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(953, 137, '2025-04-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(954, 137, '2025-04-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(955, 137, '2025-04-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(956, 137, '2025-04-08', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(957, 138, '2025-02-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(958, 138, '2025-02-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(959, 138, '2025-02-10', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(960, 138, '2025-02-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(961, 138, '2025-02-17', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(962, 138, '2025-02-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(963, 138, '2025-02-24', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(964, 138, '2025-02-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(965, 138, '2025-03-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(966, 138, '2025-03-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(967, 138, '2025-03-10', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(968, 138, '2025-03-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(969, 138, '2025-03-17', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(970, 138, '2025-03-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(971, 138, '2025-03-24', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(972, 138, '2025-03-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(973, 138, '2025-03-31', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(974, 138, '2025-04-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(975, 138, '2025-04-07', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(976, 138, '2025-04-09', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(977, 139, '2025-02-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(978, 139, '2025-02-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(979, 139, '2025-02-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(980, 139, '2025-02-13', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(981, 139, '2025-02-18', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(982, 139, '2025-02-20', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(983, 139, '2025-02-25', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(984, 139, '2025-02-27', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(985, 139, '2025-03-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(986, 139, '2025-03-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(987, 139, '2025-03-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(988, 139, '2025-03-13', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(989, 139, '2025-03-18', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(990, 139, '2025-03-20', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(991, 139, '2025-03-25', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(992, 139, '2025-03-27', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(993, 139, '2025-04-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(994, 139, '2025-04-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(995, 139, '2025-04-08', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(996, 139, '2025-04-10', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(997, 140, '2025-02-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(998, 140, '2025-02-07', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(999, 140, '2025-02-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1000, 140, '2025-02-14', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1001, 140, '2025-02-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1002, 140, '2025-02-21', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1003, 140, '2025-02-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1004, 140, '2025-02-28', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1005, 140, '2025-03-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1006, 140, '2025-03-07', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1007, 140, '2025-03-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1008, 140, '2025-03-14', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1009, 140, '2025-03-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1010, 140, '2025-03-21', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1011, 140, '2025-03-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1012, 140, '2025-03-28', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1013, 140, '2025-04-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1014, 140, '2025-04-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1015, 140, '2025-04-09', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1016, 140, '2025-04-11', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1017, 141, '2025-07-28', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1018, 141, '2025-07-30', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1019, 141, '2025-08-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1020, 141, '2025-08-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1021, 141, '2025-08-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1022, 141, '2025-08-13', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1023, 141, '2025-08-18', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1024, 141, '2025-08-20', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1025, 141, '2025-08-25', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1026, 141, '2025-08-27', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1027, 141, '2025-09-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1028, 141, '2025-09-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1029, 141, '2025-09-08', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1030, 141, '2025-09-10', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1031, 141, '2025-09-15', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1032, 141, '2025-09-17', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1033, 141, '2025-09-22', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1034, 141, '2025-09-24', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1035, 141, '2025-09-29', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1036, 141, '2025-10-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1037, 142, '2025-07-29', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1038, 142, '2025-07-31', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1039, 142, '2025-08-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1040, 142, '2025-08-07', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1041, 142, '2025-08-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1042, 142, '2025-08-14', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1043, 142, '2025-08-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1044, 142, '2025-08-21', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1045, 142, '2025-08-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1046, 142, '2025-08-28', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1047, 142, '2025-09-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1048, 142, '2025-09-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1049, 142, '2025-09-09', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1050, 142, '2025-09-11', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1051, 142, '2025-09-16', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1052, 142, '2025-09-18', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1053, 142, '2025-09-23', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1054, 142, '2025-09-25', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1055, 142, '2025-09-30', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1056, 142, '2025-10-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1057, 143, '2025-07-30', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1058, 143, '2025-08-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1059, 143, '2025-08-06', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1060, 143, '2025-08-08', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41');
INSERT INTO `registros_aulas` (`id`, `oferta_disciplina_id`, `data_aula`, `horas_realizadas`, `tipo_atividade`, `conteudo_ministrado`, `created_at`, `updated_at`) VALUES
(1061, 143, '2025-08-13', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1062, 143, '2025-08-15', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1063, 143, '2025-08-20', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1064, 143, '2025-08-22', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1065, 143, '2025-08-27', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1066, 143, '2025-08-29', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1067, 143, '2025-09-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1068, 143, '2025-09-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1069, 143, '2025-09-10', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1070, 143, '2025-09-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1071, 143, '2025-09-17', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1072, 143, '2025-09-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1073, 143, '2025-09-24', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1074, 143, '2025-09-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1075, 143, '2025-10-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1076, 143, '2025-10-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1077, 144, '2025-07-31', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1078, 144, '2025-07-28', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1079, 144, '2025-08-07', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1080, 144, '2025-08-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1081, 144, '2025-08-14', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1082, 144, '2025-08-11', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1083, 144, '2025-08-21', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1084, 144, '2025-08-18', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1085, 144, '2025-08-28', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1086, 144, '2025-08-25', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1087, 144, '2025-09-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1088, 144, '2025-09-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1089, 144, '2025-09-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1090, 144, '2025-09-08', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1091, 144, '2025-09-18', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1092, 144, '2025-09-15', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1093, 144, '2025-09-25', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1094, 144, '2025-09-22', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1095, 144, '2025-10-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1096, 144, '2025-09-29', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1097, 145, '2025-08-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1098, 145, '2025-07-29', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1099, 145, '2025-08-08', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1100, 145, '2025-08-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1101, 145, '2025-08-15', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1102, 145, '2025-08-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1103, 145, '2025-08-22', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1104, 145, '2025-08-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1105, 145, '2025-08-29', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1106, 145, '2025-08-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1107, 145, '2025-09-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1108, 145, '2025-09-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1109, 145, '2025-09-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1110, 145, '2025-09-09', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1111, 145, '2025-09-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1112, 145, '2025-09-16', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1113, 145, '2025-09-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1114, 145, '2025-09-23', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1115, 145, '2025-10-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1116, 145, '2025-09-30', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1117, 146, '2025-07-28', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1118, 146, '2025-07-30', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1119, 146, '2025-08-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1120, 146, '2025-08-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1121, 146, '2025-08-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1122, 146, '2025-08-13', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1123, 146, '2025-08-18', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1124, 146, '2025-08-20', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1125, 146, '2025-08-25', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1126, 146, '2025-08-27', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1127, 146, '2025-09-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1128, 146, '2025-09-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1129, 146, '2025-09-08', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1130, 146, '2025-09-10', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1131, 146, '2025-09-15', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1132, 146, '2025-09-17', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1133, 146, '2025-09-22', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1134, 146, '2025-09-24', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1135, 146, '2025-09-29', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1136, 146, '2025-10-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1137, 147, '2025-07-29', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1138, 147, '2025-07-31', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1139, 147, '2025-08-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1140, 147, '2025-08-07', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1141, 147, '2025-08-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1142, 147, '2025-08-14', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1143, 147, '2025-08-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1144, 147, '2025-08-21', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1145, 147, '2025-08-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1146, 147, '2025-08-28', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1147, 147, '2025-09-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1148, 147, '2025-09-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1149, 147, '2025-09-09', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1150, 147, '2025-09-11', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1151, 147, '2025-09-16', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1152, 147, '2025-09-18', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1153, 147, '2025-09-23', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1154, 147, '2025-09-25', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1155, 147, '2025-09-30', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1156, 147, '2025-10-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1157, 148, '2025-07-30', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1158, 148, '2025-08-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1159, 148, '2025-08-06', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1160, 148, '2025-08-08', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1161, 148, '2025-08-13', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1162, 148, '2025-08-15', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1163, 148, '2025-08-20', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1164, 148, '2025-08-22', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1165, 148, '2025-08-27', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1166, 148, '2025-08-29', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1167, 148, '2025-09-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1168, 148, '2025-09-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1169, 148, '2025-09-10', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1170, 148, '2025-09-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1171, 148, '2025-09-17', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1172, 148, '2025-09-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1173, 148, '2025-09-24', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1174, 148, '2025-09-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1175, 148, '2025-10-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1176, 148, '2025-10-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1177, 149, '2024-07-29', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:41', '2026-12-14 17:39:41'),
(1178, 149, '2024-07-31', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1179, 149, '2024-08-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1180, 149, '2024-08-07', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1181, 149, '2024-08-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1182, 149, '2024-08-14', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1183, 149, '2024-08-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1184, 149, '2024-08-21', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1185, 149, '2024-08-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1186, 149, '2024-08-28', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1187, 149, '2024-09-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1188, 149, '2024-09-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1189, 149, '2024-09-09', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1190, 149, '2024-09-11', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1191, 149, '2024-09-16', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1192, 149, '2024-09-18', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1193, 149, '2024-09-23', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1194, 149, '2024-09-25', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1195, 149, '2024-09-30', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1196, 149, '2024-10-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1197, 150, '2024-07-30', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1198, 150, '2024-08-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1199, 150, '2024-08-06', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1200, 150, '2024-08-08', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1201, 150, '2024-08-13', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1202, 150, '2024-08-15', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1203, 150, '2024-08-20', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1204, 150, '2024-08-22', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1205, 150, '2024-08-27', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1206, 150, '2024-08-29', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1207, 150, '2024-09-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1208, 150, '2024-09-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1209, 150, '2024-09-10', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1210, 150, '2024-09-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1211, 150, '2024-09-17', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1212, 150, '2024-09-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1213, 150, '2024-09-24', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1214, 150, '2024-09-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1215, 150, '2024-10-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1216, 150, '2024-10-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1217, 151, '2024-07-31', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1218, 151, '2024-08-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1219, 151, '2024-08-07', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1220, 151, '2024-08-09', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1221, 151, '2024-08-14', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1222, 151, '2024-08-16', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1223, 151, '2024-08-21', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1224, 151, '2024-08-23', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1225, 151, '2024-08-28', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1226, 151, '2024-08-30', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1227, 151, '2024-09-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1228, 151, '2024-09-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1229, 151, '2024-09-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1230, 151, '2024-09-13', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1231, 151, '2024-09-18', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1232, 151, '2024-09-20', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1233, 151, '2024-09-25', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1234, 151, '2024-09-27', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1235, 151, '2024-10-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1236, 151, '2024-10-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1237, 152, '2024-08-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1238, 152, '2024-07-29', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1239, 152, '2024-08-08', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1240, 152, '2024-08-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1241, 152, '2024-08-15', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1242, 152, '2024-08-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1243, 152, '2024-08-22', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1244, 152, '2024-08-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1245, 152, '2024-08-29', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1246, 152, '2024-08-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1247, 152, '2024-09-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1248, 152, '2024-09-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1249, 152, '2024-09-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1250, 152, '2024-09-09', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1251, 152, '2024-09-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1252, 152, '2024-09-16', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1253, 152, '2024-09-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1254, 152, '2024-09-23', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1255, 152, '2024-10-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1256, 152, '2024-09-30', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1257, 153, '2024-08-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1258, 153, '2024-07-30', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1259, 153, '2024-08-09', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1260, 153, '2024-08-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1261, 153, '2024-08-16', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1262, 153, '2024-08-13', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1263, 153, '2024-08-23', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1264, 153, '2024-08-20', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1265, 153, '2024-08-30', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1266, 153, '2024-08-27', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1267, 153, '2024-09-06', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1268, 153, '2024-09-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1269, 153, '2024-09-13', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1270, 153, '2024-09-10', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1271, 153, '2024-09-20', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1272, 153, '2024-09-17', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1273, 153, '2024-09-27', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1274, 153, '2024-09-24', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1275, 153, '2024-10-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1276, 153, '2024-10-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1277, 154, '2025-02-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1278, 154, '2025-02-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1279, 154, '2025-02-10', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1280, 154, '2025-02-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1281, 154, '2025-02-17', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1282, 154, '2025-02-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1283, 154, '2025-02-24', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1284, 154, '2025-02-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1285, 154, '2025-03-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1286, 154, '2025-03-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1287, 154, '2025-03-10', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1288, 154, '2025-03-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1289, 154, '2025-03-17', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1290, 154, '2025-03-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1291, 154, '2025-03-24', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1292, 154, '2025-03-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1293, 154, '2025-03-31', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1294, 154, '2025-04-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1295, 154, '2025-04-07', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1296, 154, '2025-04-09', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1297, 155, '2025-02-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1298, 155, '2025-02-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1299, 155, '2025-02-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1300, 155, '2025-02-13', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1301, 155, '2025-02-18', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1302, 155, '2025-02-20', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1303, 155, '2025-02-25', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1304, 155, '2025-02-27', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1305, 155, '2025-03-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1306, 155, '2025-03-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1307, 155, '2025-03-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1308, 155, '2025-03-13', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1309, 155, '2025-03-18', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1310, 155, '2025-03-20', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1311, 155, '2025-03-25', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1312, 155, '2025-03-27', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1313, 155, '2025-04-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1314, 155, '2025-04-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1315, 155, '2025-04-08', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1316, 155, '2025-04-10', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1317, 156, '2025-02-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1318, 156, '2025-02-07', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1319, 156, '2025-02-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1320, 156, '2025-02-14', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1321, 156, '2025-02-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1322, 156, '2025-02-21', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1323, 156, '2025-02-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1324, 156, '2025-02-28', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1325, 156, '2025-03-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1326, 156, '2025-03-07', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1327, 156, '2025-03-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1328, 156, '2025-03-14', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1329, 156, '2025-03-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1330, 156, '2025-03-21', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1331, 156, '2025-03-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1332, 156, '2025-03-28', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1333, 156, '2025-04-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1334, 156, '2025-04-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1335, 156, '2025-04-09', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1336, 156, '2025-04-11', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1337, 157, '2025-02-06', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1338, 157, '2025-02-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1339, 157, '2025-02-13', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1340, 157, '2025-02-10', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1341, 157, '2025-02-20', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1342, 157, '2025-02-17', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1343, 157, '2025-02-27', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1344, 157, '2025-02-24', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1345, 157, '2025-03-06', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1346, 157, '2025-03-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1347, 157, '2025-03-13', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1348, 157, '2025-03-10', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1349, 157, '2025-03-20', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1350, 157, '2025-03-17', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1351, 157, '2025-03-27', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1352, 157, '2025-03-24', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1353, 157, '2025-04-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1354, 157, '2025-03-31', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1355, 157, '2025-04-10', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1356, 157, '2025-04-07', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1357, 158, '2025-02-07', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1358, 158, '2025-02-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1359, 158, '2025-02-14', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1360, 158, '2025-02-11', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1361, 158, '2025-02-21', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1362, 158, '2025-02-18', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1363, 158, '2025-02-28', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1364, 158, '2025-02-25', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1365, 158, '2025-03-07', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1366, 158, '2025-03-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1367, 158, '2025-03-14', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1368, 158, '2025-03-11', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1369, 158, '2025-03-21', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1370, 158, '2025-03-18', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1371, 158, '2025-03-28', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1372, 158, '2025-03-25', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1373, 158, '2025-04-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1374, 158, '2025-04-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1375, 158, '2025-04-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1376, 158, '2025-04-08', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1377, 159, '2025-07-28', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1378, 159, '2025-07-30', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1379, 159, '2025-08-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1380, 159, '2025-08-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1381, 159, '2025-08-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1382, 159, '2025-08-13', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1383, 159, '2025-08-18', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1384, 159, '2025-08-20', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1385, 159, '2025-08-25', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1386, 159, '2025-08-27', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1387, 159, '2025-09-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1388, 159, '2025-09-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1389, 159, '2025-09-08', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1390, 159, '2025-09-10', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1391, 159, '2025-09-15', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1392, 159, '2025-09-17', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1393, 159, '2025-09-22', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1394, 159, '2025-09-24', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1395, 159, '2025-09-29', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1396, 159, '2025-10-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1397, 160, '2025-07-29', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1398, 160, '2025-07-31', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1399, 160, '2025-08-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1400, 160, '2025-08-07', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1401, 160, '2025-08-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1402, 160, '2025-08-14', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1403, 160, '2025-08-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1404, 160, '2025-08-21', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1405, 160, '2025-08-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1406, 160, '2025-08-28', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1407, 160, '2025-09-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1408, 160, '2025-09-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1409, 160, '2025-09-09', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1410, 160, '2025-09-11', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1411, 160, '2025-09-16', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1412, 160, '2025-09-18', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1413, 160, '2025-09-23', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1414, 160, '2025-09-25', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1415, 160, '2025-09-30', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1416, 160, '2025-10-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1417, 161, '2025-07-30', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1418, 161, '2025-08-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1419, 161, '2025-08-06', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1420, 161, '2025-08-08', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1421, 161, '2025-08-13', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1422, 161, '2025-08-15', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1423, 161, '2025-08-20', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1424, 161, '2025-08-22', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1425, 161, '2025-08-27', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1426, 161, '2025-08-29', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1427, 161, '2025-09-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1428, 161, '2025-09-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1429, 161, '2025-09-10', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1430, 161, '2025-09-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1431, 161, '2025-09-17', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1432, 161, '2025-09-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1433, 161, '2025-09-24', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1434, 161, '2025-09-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1435, 161, '2025-10-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1436, 161, '2025-10-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1437, 162, '2025-07-31', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1438, 162, '2025-07-28', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1439, 162, '2025-08-07', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1440, 162, '2025-08-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1441, 162, '2025-08-14', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1442, 162, '2025-08-11', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1443, 162, '2025-08-21', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1444, 162, '2025-08-18', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1445, 162, '2025-08-28', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1446, 162, '2025-08-25', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1447, 162, '2025-09-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1448, 162, '2025-09-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1449, 162, '2025-09-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1450, 162, '2025-09-08', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42');
INSERT INTO `registros_aulas` (`id`, `oferta_disciplina_id`, `data_aula`, `horas_realizadas`, `tipo_atividade`, `conteudo_ministrado`, `created_at`, `updated_at`) VALUES
(1451, 162, '2025-09-18', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1452, 162, '2025-09-15', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1453, 162, '2025-09-25', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1454, 162, '2025-09-22', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1455, 162, '2025-10-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1456, 162, '2025-09-29', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1457, 163, '2025-08-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1458, 163, '2025-07-29', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1459, 163, '2025-08-08', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1460, 163, '2025-08-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1461, 163, '2025-08-15', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1462, 163, '2025-08-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1463, 163, '2025-08-22', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1464, 163, '2025-08-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1465, 163, '2025-08-29', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1466, 163, '2025-08-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1467, 163, '2025-09-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1468, 163, '2025-09-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1469, 163, '2025-09-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1470, 163, '2025-09-09', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1471, 163, '2025-09-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1472, 163, '2025-09-16', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1473, 163, '2025-09-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1474, 163, '2025-09-23', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1475, 163, '2025-10-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1476, 163, '2025-09-30', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1477, 164, '2026-02-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1478, 164, '2026-02-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1479, 164, '2026-02-09', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1480, 164, '2026-02-11', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1481, 164, '2026-02-16', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1482, 164, '2026-02-18', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1483, 164, '2026-02-23', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1484, 164, '2026-02-25', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1485, 164, '2026-03-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1486, 164, '2026-03-04', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1487, 164, '2026-03-09', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1488, 164, '2026-03-11', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1489, 164, '2026-03-16', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1490, 164, '2026-03-18', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1491, 164, '2026-03-23', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1492, 164, '2026-03-25', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1493, 164, '2026-03-30', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1494, 164, '2026-04-01', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1495, 164, '2026-04-06', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1496, 164, '2026-04-08', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1497, 165, '2026-02-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1498, 165, '2026-02-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1499, 165, '2026-02-10', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1500, 165, '2026-02-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1501, 165, '2026-02-17', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1502, 165, '2026-02-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1503, 165, '2026-02-24', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1504, 165, '2026-02-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1505, 165, '2026-03-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1506, 165, '2026-03-05', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1507, 165, '2026-03-10', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1508, 165, '2026-03-12', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1509, 165, '2026-03-17', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1510, 165, '2026-03-19', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1511, 165, '2026-03-24', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1512, 165, '2026-03-26', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1513, 165, '2026-03-31', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1514, 165, '2026-04-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1515, 165, '2026-04-07', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1516, 165, '2026-04-09', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1517, 166, '2026-02-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1518, 166, '2026-02-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1519, 166, '2026-02-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1520, 166, '2026-02-13', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1521, 166, '2026-02-18', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1522, 166, '2026-02-20', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1523, 166, '2026-02-25', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1524, 166, '2026-02-27', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1525, 166, '2026-03-04', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1526, 166, '2026-03-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1527, 166, '2026-03-11', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1528, 166, '2026-03-13', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1529, 166, '2026-03-18', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1530, 166, '2026-03-20', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1531, 166, '2026-03-25', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1532, 166, '2026-03-27', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1533, 166, '2026-04-01', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1534, 166, '2026-04-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1535, 166, '2026-04-08', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1536, 166, '2026-04-10', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1537, 167, '2026-02-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1538, 167, '2026-02-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1539, 167, '2026-02-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1540, 167, '2026-02-09', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1541, 167, '2026-02-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1542, 167, '2026-02-16', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1543, 167, '2026-02-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1544, 167, '2026-02-23', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1545, 167, '2026-03-05', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1546, 167, '2026-03-02', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1547, 167, '2026-03-12', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1548, 167, '2026-03-09', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1549, 167, '2026-03-19', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1550, 167, '2026-03-16', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1551, 167, '2026-03-26', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1552, 167, '2026-03-23', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1553, 167, '2026-04-02', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1554, 167, '2026-03-30', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1555, 167, '2026-04-09', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1556, 167, '2026-04-06', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1557, 168, '2026-02-06', 4, 'Teórica', 'Atividades de aprendizagem – unidade 1', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1558, 168, '2026-02-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 2', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1559, 168, '2026-02-13', 4, 'Teórica', 'Atividades de aprendizagem – unidade 3', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1560, 168, '2026-02-10', 4, 'Prática', 'Atividades de aprendizagem – unidade 4', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1561, 168, '2026-02-20', 4, 'Teórica', 'Atividades de aprendizagem – unidade 5', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1562, 168, '2026-02-17', 4, 'Prática', 'Atividades de aprendizagem – unidade 6', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1563, 168, '2026-02-27', 4, 'Teórica', 'Atividades de aprendizagem – unidade 7', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1564, 168, '2026-02-24', 4, 'Prática', 'Atividades de aprendizagem – unidade 8', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1565, 168, '2026-03-06', 4, 'Teórica', 'Atividades de aprendizagem – unidade 9', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1566, 168, '2026-03-03', 4, 'Prática', 'Atividades de aprendizagem – unidade 10', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1567, 168, '2026-03-13', 4, 'Teórica', 'Atividades de aprendizagem – unidade 11', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1568, 168, '2026-03-10', 4, 'Prática', 'Atividades de aprendizagem – unidade 12', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1569, 168, '2026-03-20', 4, 'Teórica', 'Atividades de aprendizagem – unidade 13', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1570, 168, '2026-03-17', 4, 'Prática', 'Atividades de aprendizagem – unidade 14', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1571, 168, '2026-03-27', 4, 'Teórica', 'Atividades de aprendizagem – unidade 15', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1572, 168, '2026-03-24', 4, 'Prática', 'Atividades de aprendizagem – unidade 16', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1573, 168, '2026-04-03', 4, 'Teórica', 'Atividades de aprendizagem – unidade 17', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1574, 168, '2026-03-31', 4, 'Prática', 'Atividades de aprendizagem – unidade 18', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1575, 168, '2026-04-10', 4, 'Teórica', 'Atividades de aprendizagem – unidade 19', '2026-12-14 17:39:42', '2026-12-14 17:39:42'),
(1576, 168, '2026-04-07', 4, 'Prática', 'Atividades de aprendizagem – unidade 20', '2026-12-14 17:39:42', '2026-12-14 17:39:42');

-- --------------------------------------------------------

--
-- Structure de la table `semestres`
--

CREATE TABLE `semestres` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `identificador` varchar(6) NOT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `semestres`
--

INSERT INTO `semestres` (`id`, `identificador`, `created_at`, `updated_at`) VALUES
(1, '2026.2', '2026-12-14 08:11:44', '2026-12-14 08:11:44'),
(2, '2027.1', '2026-12-14 08:11:44', '2026-12-14 08:11:44'),
(3, '2027.2', '2026-12-14 08:11:44', '2026-12-14 08:11:44'),
(4, '2028.1', '2026-12-14 08:11:44', '2026-12-14 08:11:44'),
(5, '2024.2', '2026-12-14 08:32:05', '2026-12-14 08:32:05'),
(6, '2025.1', '2026-12-14 08:32:05', '2026-12-14 08:32:05'),
(7, '2025.2', '2026-12-14 08:32:05', '2026-12-14 08:32:05'),
(8, '2026.1', '2026-12-14 08:32:05', '2026-12-14 08:32:05'),
(9, '2028.2', '2026-12-14 16:29:31', '2026-12-14 16:29:31'),
(10, '2024.1', '2026-12-14 17:39:40', '2026-12-14 17:39:40');

-- --------------------------------------------------------

--
-- Structure de la table `sessions`
--

CREATE TABLE `sessions` (
  `id` varchar(255) NOT NULL,
  `user_id` bigint(20) UNSIGNED DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `payload` longtext NOT NULL,
  `last_activity` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `sessions`
--

INSERT INTO `sessions` (`id`, `user_id`, `ip_address`, `user_agent`, `payload`, `last_activity`) VALUES
('dQHANZsNx3futssPr49JqaCvS9Kn5n7y00Pjp2cW', 1, '127.0.0.1', 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/158.0.0.0 Safari/537.36 Edg/158.0.0.0', 'YTo2OntzOjY6Il90b2tlbiI7czo0MDoiWWtvWnhzN25aemN4S20xRmNBTmRWNHgxaUtWS21pa0pucHhMZFlTZyI7czozOiJ1cmwiO2E6MDp7fXM6OToiX3ByZXZpb3VzIjthOjI6e3M6MzoidXJsIjtzOjQyOiJodHRwOi8vMTI3LjAuMC4xOjg4ODgvb2ZlcnRhcy1jb25jbHVpZGFzLzUiO3M6NToicm91dGUiO3M6MjM6Im9mZXJ0YXMtY29uY2x1aWRhcy5zaG93Ijt9czo2OiJfZmxhc2giO2E6Mjp7czozOiJvbGQiO2E6MDp7fXM6MzoibmV3IjthOjA6e319czo1MDoibG9naW5fd2ViXzU5YmEzNmFkZGMyYjJmOTQwMTU4MGYwMTRjN2Y1OGVhNGUzMDk4OWQiO2k6MTtzOjE3OiJwYXNzd29yZF9oYXNoX3dlYiI7czo2NDoiZTRlZjQ1YmUxNDcyNzE1ZDEzOTBlMjRmMzZiMThlNmZkMDdmYzA1OGIwNzRjZjk3NTQ3M2M3MmEzNzMxNjI4OCI7fQ==', 1797266343);

-- --------------------------------------------------------

--
-- Structure de la table `users`
--

CREATE TABLE `users` (
  `id` bigint(20) UNSIGNED NOT NULL,
  `name` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `email_verified_at` timestamp NULL DEFAULT NULL,
  `password` varchar(255) NOT NULL,
  `remember_token` varchar(100) DEFAULT NULL,
  `created_at` timestamp NULL DEFAULT NULL,
  `updated_at` timestamp NULL DEFAULT NULL,
  `perfil` varchar(20) NOT NULL DEFAULT 'visitante',
  `foto_perfil` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Déchargement des données de la table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `email_verified_at`, `password`, `remember_token`, `created_at`, `updated_at`, `perfil`, `foto_perfil`) VALUES
(1, 'Admin', 'admin@gmail.com', NULL, '$2y$12$JkK2/qftOnMJj9UGjLl90O5LR7bfmKJz8joEmNgMu6pWVSaMaCtiK', NULL, '2026-12-14 08:15:21', '2026-12-14 08:15:21', 'admin', NULL),
(2, 'Ana Paula Silva', 'ana@demo.example', NULL, '$2y$12$rrjlVYO9CTyD26kjHkY8i.iuv0XiOZC/VUGvL2cSkN1xt6yuXqydW', NULL, '2026-11-29 18:29:08', '2026-12-14 18:42:42', 'visitante', NULL),
(3, 'Carlos Henrique Santos', 'carlos@demo.example', NULL, '$2y$12$TAHldRdyVhViQ.Y5tbGcR.ulOJE1naddsBzSPs2jdZlwJgOsV2aPS', NULL, '2026-11-29 18:29:08', '2026-12-14 18:29:08', 'visitante', NULL),
(4, 'Juliana Oliveira', 'juliana@demo.example', NULL, '$2y$12$abgHYX8a3IIBq46zTdD63ecTGsTQ711c5.g.ewa8jXdMEq2Mm3/kK', NULL, '2026-11-29 18:29:08', '2026-12-14 18:29:08', 'visitante', NULL),
(5, 'Pedro Almeida', 'pedro@demo.example', NULL, '$2y$12$XLsEbEILGWtkKp374V6gj.kEGCiv0ERtvtslwIsAZPd2PWvlsa7le', NULL, '2026-11-29 18:29:09', '2026-12-14 18:29:09', 'visitante', NULL),
(7, 'Ananda Valeria', 'anandavaleria@gmail.com', NULL, '$2y$12$l48K4JdSY8pTa/etIfgDi.lLyvaFJKAB9jOtSW0IBX5JLYH1VSWmi', NULL, '2026-12-14 18:43:55', '2026-12-14 18:45:24', 'visitante', NULL);

--
-- Index pour les tables déchargées
--

--
-- Index pour la table `acessos_usuarios`
--
ALTER TABLE `acessos_usuarios`
  ADD PRIMARY KEY (`id`),
  ADD KEY `acessos_usuarios_user_id_foreign` (`user_id`),
  ADD KEY `acessos_usuarios_perfil_created_at_index` (`perfil`,`created_at`);

--
-- Index pour la table `cache`
--
ALTER TABLE `cache`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_expiration_index` (`expiration`);

--
-- Index pour la table `cache_locks`
--
ALTER TABLE `cache_locks`
  ADD PRIMARY KEY (`key`),
  ADD KEY `cache_locks_expiration_index` (`expiration`);

--
-- Index pour la table `cursos`
--
ALTER TABLE `cursos`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `disciplinas`
--
ALTER TABLE `disciplinas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `disciplinas_curso_id_foreign` (`curso_id`),
  ADD KEY `disciplinas_modulo_id_foreign` (`modulo_id`);

--
-- Index pour la table `docentes`
--
ALTER TABLE `docentes`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `docentes_siape_unique` (`siape`);

--
-- Index pour la table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `failed_jobs_uuid_unique` (`uuid`);

--
-- Index pour la table `jobs`
--
ALTER TABLE `jobs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `jobs_queue_index` (`queue`);

--
-- Index pour la table `job_batches`
--
ALTER TABLE `job_batches`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `migrations`
--
ALTER TABLE `migrations`
  ADD PRIMARY KEY (`id`);

--
-- Index pour la table `modulos`
--
ALTER TABLE `modulos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `modulos_curso_id_foreign` (`curso_id`);

--
-- Index pour la table `oferta_cursos`
--
ALTER TABLE `oferta_cursos`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oferta_cursos_curso_id_foreign` (`curso_id`),
  ADD KEY `oferta_cursos_semestre_id_foreign` (`semestre_id`),
  ADD KEY `oferta_cursos_semestre_fim_id_foreign` (`semestre_fim_id`);

--
-- Index pour la table `oferta_disciplinas`
--
ALTER TABLE `oferta_disciplinas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `oferta_disciplinas_disciplina_id_foreign` (`disciplina_id`),
  ADD KEY `oferta_disciplinas_semestre_id_foreign` (`semestre_id`),
  ADD KEY `oferta_disciplinas_docente_id_foreign` (`docente_id`),
  ADD KEY `oferta_disciplinas_oferta_curso_id_foreign` (`oferta_curso_id`);

--
-- Index pour la table `password_reset_tokens`
--
ALTER TABLE `password_reset_tokens`
  ADD PRIMARY KEY (`email`);

--
-- Index pour la table `registros_aulas`
--
ALTER TABLE `registros_aulas`
  ADD PRIMARY KEY (`id`),
  ADD KEY `registros_aulas_oferta_disciplina_id_data_aula_index` (`oferta_disciplina_id`,`data_aula`);

--
-- Index pour la table `semestres`
--
ALTER TABLE `semestres`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `semestres_identificador_unique` (`identificador`);

--
-- Index pour la table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD KEY `sessions_user_id_index` (`user_id`),
  ADD KEY `sessions_last_activity_index` (`last_activity`);

--
-- Index pour la table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `users_email_unique` (`email`);

--
-- AUTO_INCREMENT pour les tables déchargées
--

--
-- AUTO_INCREMENT pour la table `acessos_usuarios`
--
ALTER TABLE `acessos_usuarios`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=33;

--
-- AUTO_INCREMENT pour la table `cursos`
--
ALTER TABLE `cursos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pour la table `disciplinas`
--
ALTER TABLE `disciplinas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=98;

--
-- AUTO_INCREMENT pour la table `docentes`
--
ALTER TABLE `docentes`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `failed_jobs`
--
ALTER TABLE `failed_jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `jobs`
--
ALTER TABLE `jobs`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT pour la table `migrations`
--
ALTER TABLE `migrations`
  MODIFY `id` int(10) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT pour la table `modulos`
--
ALTER TABLE `modulos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT pour la table `oferta_cursos`
--
ALTER TABLE `oferta_cursos`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT pour la table `oferta_disciplinas`
--
ALTER TABLE `oferta_disciplinas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=169;

--
-- AUTO_INCREMENT pour la table `registros_aulas`
--
ALTER TABLE `registros_aulas`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1577;

--
-- AUTO_INCREMENT pour la table `semestres`
--
ALTER TABLE `semestres`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- AUTO_INCREMENT pour la table `users`
--
ALTER TABLE `users`
  MODIFY `id` bigint(20) UNSIGNED NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- Contraintes pour les tables déchargées
--

--
-- Contraintes pour la table `acessos_usuarios`
--
ALTER TABLE `acessos_usuarios`
  ADD CONSTRAINT `acessos_usuarios_user_id_foreign` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Contraintes pour la table `disciplinas`
--
ALTER TABLE `disciplinas`
  ADD CONSTRAINT `disciplinas_curso_id_foreign` FOREIGN KEY (`curso_id`) REFERENCES `cursos` (`id`),
  ADD CONSTRAINT `disciplinas_modulo_id_foreign` FOREIGN KEY (`modulo_id`) REFERENCES `modulos` (`id`);

--
-- Contraintes pour la table `modulos`
--
ALTER TABLE `modulos`
  ADD CONSTRAINT `modulos_curso_id_foreign` FOREIGN KEY (`curso_id`) REFERENCES `cursos` (`id`);

--
-- Contraintes pour la table `oferta_cursos`
--
ALTER TABLE `oferta_cursos`
  ADD CONSTRAINT `oferta_cursos_curso_id_foreign` FOREIGN KEY (`curso_id`) REFERENCES `cursos` (`id`),
  ADD CONSTRAINT `oferta_cursos_semestre_fim_id_foreign` FOREIGN KEY (`semestre_fim_id`) REFERENCES `semestres` (`id`),
  ADD CONSTRAINT `oferta_cursos_semestre_id_foreign` FOREIGN KEY (`semestre_id`) REFERENCES `semestres` (`id`);

--
-- Contraintes pour la table `oferta_disciplinas`
--
ALTER TABLE `oferta_disciplinas`
  ADD CONSTRAINT `oferta_disciplinas_disciplina_id_foreign` FOREIGN KEY (`disciplina_id`) REFERENCES `disciplinas` (`id`),
  ADD CONSTRAINT `oferta_disciplinas_docente_id_foreign` FOREIGN KEY (`docente_id`) REFERENCES `docentes` (`id`),
  ADD CONSTRAINT `oferta_disciplinas_oferta_curso_id_foreign` FOREIGN KEY (`oferta_curso_id`) REFERENCES `oferta_cursos` (`id`),
  ADD CONSTRAINT `oferta_disciplinas_semestre_id_foreign` FOREIGN KEY (`semestre_id`) REFERENCES `semestres` (`id`);

--
-- Contraintes pour la table `registros_aulas`
--
ALTER TABLE `registros_aulas`
  ADD CONSTRAINT `registros_aulas_oferta_disciplina_id_foreign` FOREIGN KEY (`oferta_disciplina_id`) REFERENCES `oferta_disciplinas` (`id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
