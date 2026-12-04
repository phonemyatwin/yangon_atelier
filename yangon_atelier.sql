-- phpMyAdmin SQL Dump
-- version 5.2.3deb1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 04, 2026 at 12:51 PM
-- Server version: 8.4.13-0ubuntu0.26.04.2
-- PHP Version: 8.5.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `yangon_atelier`
--

-- --------------------------------------------------------

--
-- Table structure for table `admins`
--

CREATE TABLE `admins` (
  `id` int NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Senior Curator',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP,
  `last_activity` timestamp NULL DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `admins`
--

INSERT INTO `admins` (`id`, `name`, `email`, `password`, `role`, `created_at`, `last_activity`) VALUES
(1, 'Phone Myat Win', 'phonemyatwin@gmail.com', '$2y$12$AORQ2nTld.nLYHxLDPeF.OZMtMW5BoxIog9Nu2cRceGfAVrOq.v3K', 'Founder & Principal Spatial Director', '2026-11-20 03:30:16', '2026-12-04 11:05:00'),
(2, 'Thae Nay Nwe Soe', 'thaenaynwesoe@gmail.com', '$2y$12$x0b5J4z1H7v2m39x9baIw.4l3ihXStNmYifVBk86f6fCbHMtqr/Me', 'Head of Interior Ergonomics & Living Cadence', '2026-11-20 05:56:20', '2026-11-25 03:09:50'),
(3, 'Su Thinzar Htet', 'suthinzarhtet@gmail.com', '$2y$12$DyLVTaytAS86q/zqfue52unxJQMYKxs9qfBLZlDW9h.6jp7KbZ8rS', 'Master Wood Craftsman & Joinery Conservator', '2026-11-20 08:43:54', NULL),
(4, 'Myat Chal Oo', 'myatchaloo@gmail.com', '$2y$12$GGBNIcJMRutmjDJm.ct0cOn1IkKFSU180auVxNt8HNTmN4AuwQTMO', 'Material & Fine Textile Curator', '2026-11-20 08:47:28', NULL),
(5, 'Nyi Nyi Aung', 'nyinyiaung@gmail.com', '$2y$12$.2ekN7fVQHKHdHF6a5sXLecdEvrZI2cQqKbISESU5LpymaUrFsBqG', 'Master Finishing Alchemist', '2026-11-20 08:48:22', '2026-11-24 10:54:26'),
(6, 'Min Khant Naung', 'minkhantnaung@gmail.com', '$2y$12$9AKEDGLeYN.g9EysOYJZsOaDRf2STgJm9hBCQTHflnFj50IwrWmQy', 'Showroom Concierge & Spatial Advisor', '2026-11-20 08:49:58', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `blogs`
--

CREATE TABLE `blogs` (
  `id` int NOT NULL,
  `title` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `author` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Atelier Editorial',
  `author_id` int DEFAULT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `content` longtext COLLATE utf8mb4_unicode_ci NOT NULL,
  `category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Philosophy',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `blogs`
--

INSERT INTO `blogs` (`id`, `title`, `author`, `author_id`, `image`, `content`, `category`, `created_at`) VALUES
(1, 'The Philosophy of Wabi-Sabi in Modern Interiors', 'Phone Myat Win', 1, '1795175089_blog1.jpg', 'In an era saturated by industrial high-gloss surfaces, clinical lines, and the constant digital flicker of notifications, our domestic environments have frequently sacrificed soul for sterile uniformity. Japanese philosophy offers an enduring antidote through the worldview of wabi-sabi: the appreciation of beauty that is imperfect, impermanent, and incomplete.\r\n\r\nWhen applied to the curation of the contemporary home, wabi-sabi does not signify austerity or neglected rusticity. Rather, it represents a deep reverence for authenticity. It encourages us to celebrate the natural swirl of teak grain, the gentle curvature of steam-bent walnut, and the tactile weave of undyed coarse linen that grows softer with every turn of the seasons.\r\n\r\nIntegrating this serene cadence into our living rooms begins not with acquiring more decorative accents, but with pruning away the superfluous: allow furniture pieces room to breathe, celebrate honest materials over synthetic imitations, and embrace subtle illumination that casts warm pools of indirect ambient light.', 'Philosophy', '2026-11-14 17:32:31'),
(2, 'Sustainable Forestry: Sourcing Reclaimed Teak & Oak', 'Thae Nay Nwe Soe', 2, '1795175223_blog2.jpg', 'Understanding the lifecycle of timber is central to ethical atelier furniture craft. We partner directly with certified forest stewardships to source responsibly felled walnut and salvaged historical teak.\r\n\r\nIn our Yangon workshop, timber undergoes a meticulous twelve-month moisture stabilization regimen. By allowing the wood fibers to adapt gradually to Southeast Asia\'s seasonal monsoon humidity cycles before milling, we ensure that mortise and tenon joints will remain tight and stable for generations without warping.\r\n\r\nEvery harvested trunk is tracked back to its specific community reserve. For every single specimen transformed into our furniture collection, our reforestation pact ensures that two native saplings are nurtured to maturity.', 'Craftsmanship', '2026-11-14 17:32:31'),
(3, 'Lighting Architecture: Sculpting Shadow and Warmth', 'Su Thinzar Htet', 3, '1795175258_blog3.jpg', 'Direct overhead downlights create clinical glare and sensory fatigue. In this spatial guide, we explore how low-profile floor lanterns, washi paper pendants, and indirect wall sconces establish restorative evening sanctuaries.\r\n\r\nLight should never be treated as a purely utilitarian tool to erase darkness; it is an architectural medium designed to sculpt warmth and define intimacy within living spaces. By positioning low-wattage warm illumination between 2200K and 2700K near the floor plane, our minds naturally transition toward restfulness and quiet contemplation.\r\n\r\nNatural parchment, woven hemp, and hand-spun paper shades filter harsh rays into soft, poetic gradients that reveal the subtle depths of solid timber furniture.', 'Spatial Design', '2026-11-14 17:32:31'),
(4, 'The Ritual of Morning Tea & Minimalist Dining', 'Myat Chal Oo', 4, '1795175295_blog4.jpg', 'Transforming the morning routine through uncluttered solid oak surfaces, tactile ceramic cups, and natural daylight.\r\n\r\nThe dining table serves as the spiritual heart of the home—a sanctuary where conversations linger and morning reflections unfold. When surfaces are stripped of clutter and synthetic finishes, the natural warmth of unvarnished timber invites the human palm, fostering grounded calm before the day demands our attention.\r\n\r\nPairing minimalist wooden benches with hand-thrown ceramic tableware creates a mindful dining ritual rooted in tactile presence and unhurried elegance.', 'Living Rituals', '2026-11-14 17:32:31'),
(5, 'Botanical Plant Waxes: Caring for Solid Wood', 'Nyi Nyi Aung', 5, '1795175324_blog5.jpg', 'Practical steps to protect unvarnished timber from dryness, humidity shifts, and everyday stains while preserving the velvet feel of the living grain.\r\n\r\nUnlike plastic polyurethane coatings that seal timber behind an impenetrable synthetic barrier, our proprietary blend of cold-pressed linseed oil, carnauba, and organic beeswax allows the wood to breathe. It responds naturally to indoor humidity changes while repelling spills.\r\n\r\nA seasonal application of botanical wax takes merely fifteen minutes and deepens the timber\'s golden honey patina over years of companionship.', 'Philosophy', '2026-11-14 17:32:31'),
(6, 'The Palette of Quietude: Earth Pigments in Living Spaces', 'Min Khant Naung', 6, '1795175370_blog6.jpg', 'Moving beyond sterile monochrome whites. How chalky lime-wash mineral paints, raw linen, and terracotta nuances bring organic depth to contemporary interior architecture.\r\n\r\nColor in the atelier home is never loud; it whispers. Drawing inspiration from river silt, dried palm thatch, toasted sesame, and damp clay, our palette anchors living spaces in the timeless tranquility of the natural landscape.\r\n\r\nWhen combined with natural timber furnishings, earth pigments reflect natural daylight with a soft velvety bloom that shifts subtly from morning dawn to evening twilight.', 'Interior Styling', '2026-11-14 17:32:31'),
(7, 'Tactile Bedrooms: Designing Restorative Sleep Sanctuaries', 'Phone Myat Win', 1, '1795175105_blog7.jpg', 'The modern bedroom should function as a sensory retreat—a quiet enclave shielded from the accelerated pace of the outside city.\r\n\r\nBy anchoring the room with a low-slung solid timber platform bed, breathable washed linen beddings, and natural woven rattan textures, we establish a grounded physical foundation for regenerative sleep. Removing visual clutter and artificial synthetics calms the nervous system and fosters deep tranquility.\r\n\r\nEvery tactile surface that meets the skin should offer gentle organic reassurance and thermal breathability.', 'Spatial Design', '2026-11-14 17:32:31'),
(8, 'Designing Quiet Havens in High-Density Cities', 'Thae Nay Nwe Soe', 2, '1795175232_blog8.jpg', 'How low-profile floor silhouettes, open spatial thresholds, and muted earth pigments buffer sensory fatigue in modern apartment dwellings.\r\n\r\nUrban living in fast-growing metropolitan centers like Yangon often places immense sensory demands upon our daily lives. Within our personal residences, we must intentionally cultivate spaces of decompression and silence.\r\n\r\nBy lowering the visual center of gravity through low-profile lounges and platform plinths, rooms feel dramatically taller and more expansive, granting residents a feeling of boundless horizon and internal peace.', 'Architecture', '2026-11-14 17:32:31');

-- --------------------------------------------------------

--
-- Table structure for table `contacts`
--

CREATE TABLE `contacts` (
  `id` int NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `number` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `message` text COLLATE utf8mb4_unicode_ci NOT NULL,
  `status` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci DEFAULT 'Pending Review',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `contacts`
--

INSERT INTO `contacts` (`id`, `name`, `number`, `email`, `message`, `status`, `created_at`) VALUES
(1, 'Ye Win', '095173969', 'yewin@gmail.com', 'Hello, I would like to know more about your modern sofa collection and delivery options in Yangon. We are currently finishing an architectural residence in Yankin and looking for 2 living room modular lounge chairs and an oak dining set.', 'Archived', '2026-11-13 16:10:46'),
(2, 'Thida Htun', '095173903', 'thidahtun@gmail.com', 'Inquiring about trade discounts for our interior architecture studio in Bahan. We have three upcoming residential projects requiring custom dining tables.', 'Followed Up', '2026-11-13 16:10:46'),
(3, 'Win Yu Naing', '09757049524', 'winyunaing@gmail.com', 'Do you offer private weekend showroom viewings for bespoke walnut platform beds?', 'Pending Review', '2026-11-15 09:15:51'),
(6, 'Win Phone Paing', '09757049524', 'winphonepaing@gmail.com', 'I want to know whether the shipping service is available? I\'m from Singapore.', 'Pending Review', '2026-12-01 07:44:33'),
(7, 'Kyaw Min Khant', '09791042810', 'kyawminkhant@gmail.com', 'Hello, I would like to book a private showroom visit at Yankin Atelier this Saturday afternoon to view your walnut dining tables.', 'Pending Review', '2026-12-04 10:11:39'),
(8, 'Aye Chan Myae', '09771056539', 'ayechanmyae@gmail.com', 'Do you offer custom dimensions for the Japandi Low Tatami Bed? Our master bedroom in Golden Valley needs a 200cm width.', 'Pending Review', '2026-12-04 10:11:39'),
(9, 'Zin Mar Htun', '09971070268', 'zinmarhtun@gmail.com', 'Inquiring about delivery lead time and white-glove installation to Bahan Township for the Bouclé Modular Sofa.', 'Followed Up', '2026-12-04 10:11:39'),
(10, 'Thiha Zaw', '09961083997', 'thihazaw@gmail.com', 'Could you share care guidelines and re-oiling service details for your solid Burmese teak dining sets?', 'Followed Up', '2026-12-04 10:11:39'),
(11, 'Hnin Yu Wai', '09421097726', 'hninyuwai@gmail.com', 'We are an interior design studio in Kamayut working on a residential project and would love to discuss trade pricing.', 'Archived', '2026-12-04 10:11:39'),
(12, 'Aung Myint Myat', '09451111455', 'aungmyintmyat@gmail.com', 'Is the Nordic Solid Wood Armchair currently available in stock for immediate Yangon delivery?', 'Pending Review', '2026-12-04 10:11:39'),
(13, 'Su Mon Latt', '09251125184', 'sumonlatt@gmail.com', 'I am interested in the Carrara Veined Marble Island Table—can your team advise on weight and floor placement?', 'Pending Review', '2026-12-04 10:11:39'),
(14, 'Hein Min Htet', '09261138913', 'heinminhtet@gmail.com', 'Do you ship smaller accent chairs or side tables to Mandalay, and what protective crating is included?', 'Followed Up', '2026-12-04 10:11:39'),
(15, 'May Thinzar Oo', '09691152642', 'maythinzaroo@gmail.com', 'Looking for two matching lounge chairs and a travertine side table for a quiet reading corner in Sanchaung.', 'Followed Up', '2026-12-04 10:11:39'),
(16, 'Ye Lin Aung', '09681166371', 'yelinaung@gmail.com', 'Can we request fabric swatches of the Belgian ivory bouclé and charcoal linen before placing an order?', 'Archived', '2026-12-04 10:11:39'),
(17, 'Khin Su Hlaing', '09791180100', 'khinsuhlaing@gmail.com', 'We would like to commission a bespoke solid walnut executive desk with concealed cable routing for a home study in Mayangone.', 'Pending Review', '2026-12-04 10:11:39'),
(18, 'Wai Yan Linn', '09771193829', 'waiyanlinn@gmail.com', 'Please let me know the warranty coverage on your mortise-and-tenon bed frames and upholstery.', 'Pending Review', '2026-12-04 10:11:39'),
(19, 'Nway Nway Aung', '09971207558', 'nwaynwayaung@gmail.com', 'Hello, I would like to book a private showroom visit at Yankin Atelier this Saturday afternoon to view your walnut dining tables.', 'Followed Up', '2026-12-04 10:11:39'),
(20, 'Pyae Phyo Kyaw', '09961221287', 'pyaephyokyaw@gmail.com', 'Do you offer custom dimensions for the Japandi Low Tatami Bed? Our master bedroom in Golden Valley needs a 200cm width.', 'Followed Up', '2026-12-04 10:11:39'),
(21, 'Ei Thandar Soe', '09421235016', 'eithandarsoe@gmail.com', 'Inquiring about delivery lead time and white-glove installation to Bahan Township for the Bouclé Modular Sofa.', 'Archived', '2026-12-04 10:11:39'),
(22, 'Min Htet Kyaw', '09451248745', 'minhtetkyaw@gmail.com', 'Could you share care guidelines and re-oiling service details for your solid Burmese teak dining sets?', 'Pending Review', '2026-12-04 10:11:39'),
(23, 'Phyu Phyu Thant', '09251262474', 'phyuphyuthant@gmail.com', 'We are an interior design studio in Kamayut working on a residential project and would love to discuss trade pricing.', 'Pending Review', '2026-12-04 10:11:39'),
(24, 'Kaung Set Naing', '09261276203', 'kaungsetnaing@gmail.com', 'Is the Nordic Solid Wood Armchair currently available in stock for immediate Yangon delivery?', 'Followed Up', '2026-12-04 10:11:39'),
(25, 'Yadanar Oo', '09691289932', 'yadanaroo@gmail.com', 'I am interested in the Carrara Veined Marble Island Table—can your team advise on weight and floor placement?', 'Followed Up', '2026-12-04 10:11:39'),
(26, 'Nay Myo Htet', '09681303661', 'naymyohtet@gmail.com', 'Do you ship smaller accent chairs or side tables to Mandalay, and what protective crating is included?', 'Archived', '2026-12-04 10:11:39'),
(27, 'Thu Zar Win', '09791317390', 'thuzarwin@gmail.com', 'Looking for two matching lounge chairs and a travertine side table for a quiet reading corner in Sanchaung.', 'Pending Review', '2026-12-04 10:11:39'),
(28, 'Arkar Phyo', '09771331119', 'arkarphyo@gmail.com', 'Can we request fabric swatches of the Belgian ivory bouclé and charcoal linen before placing an order?', 'Pending Review', '2026-12-04 10:11:39'),
(29, 'Htet Htet Hlaing', '09971344848', 'htethtethlaing@gmail.com', 'We would like to commission a bespoke solid walnut executive desk with concealed cable routing for a home study in Mayangone.', 'Followed Up', '2026-12-04 10:11:39'),
(30, 'Si Thu Maung', '09961358577', 'sithumaung@gmail.com', 'Please let me know the warranty coverage on your mortise-and-tenon bed frames and upholstery.', 'Followed Up', '2026-12-04 10:11:39'),
(31, 'Shwe Yi Win', '09421372306', 'shweyiwin@gmail.com', 'Hello, I would like to book a private showroom visit at Yankin Atelier this Saturday afternoon to view your walnut dining tables.', 'Archived', '2026-12-04 10:11:39'),
(32, 'Zaw Min Htet', '09451386035', 'zawminhtet@gmail.com', 'Do you offer custom dimensions for the Japandi Low Tatami Bed? Our master bedroom in Golden Valley needs a 200cm width.', 'Pending Review', '2026-12-04 10:11:39'),
(33, 'Mya Kay Khine', '09251399764', 'myakaykhine@gmail.com', 'Inquiring about delivery lead time and white-glove installation to Bahan Township for the Bouclé Modular Sofa.', 'Pending Review', '2026-12-04 10:11:39'),
(34, 'Bhone Pyae Sone', '09261413493', 'bhonepyaesone@gmail.com', 'Could you share care guidelines and re-oiling service details for your solid Burmese teak dining sets?', 'Followed Up', '2026-12-04 10:11:39'),
(35, 'Chit Su Wai', '09691427222', 'chitsuwai@gmail.com', 'We are an interior design studio in Kamayut working on a residential project and would love to discuss trade pricing.', 'Followed Up', '2026-12-04 10:11:39'),
(36, 'Kyaw Zin Oo', '09681440951', 'kyawzinoo@gmail.com', 'Is the Nordic Solid Wood Armchair currently available in stock for immediate Yangon delivery?', 'Archived', '2026-12-04 10:11:39'),
(37, 'Hsu Yee Mon', '09791454680', 'hsuyeemon@gmail.com', 'I am interested in the Carrara Veined Marble Island Table—can your team advise on weight and floor placement?', 'Pending Review', '2026-12-04 10:11:39'),
(38, 'Myo Thura Aung', '09771468409', 'myothuraaung@gmail.com', 'Do you ship smaller accent chairs or side tables to Mandalay, and what protective crating is included?', 'Pending Review', '2026-12-04 10:11:39'),
(39, 'Pan Nu Wai', '09971482138', 'pannuwai@gmail.com', 'Looking for two matching lounge chairs and a travertine side table for a quiet reading corner in Sanchaung.', 'Followed Up', '2026-12-04 10:11:39'),
(40, 'Aung Ko Ko', '09961495867', 'aungkoko@gmail.com', 'Can we request fabric swatches of the Belgian ivory bouclé and charcoal linen before placing an order?', 'Followed Up', '2026-12-04 10:11:39'),
(41, 'Lin Latt Htet', '09421509596', 'linlatthtet@gmail.com', 'We would like to commission a bespoke solid walnut executive desk with concealed cable routing for a home study in Mayangone.', 'Archived', '2026-12-04 10:11:39'),
(42, 'Nang Mo Kham', '09451523325', 'nangmokham@gmail.com', 'Please let me know the warranty coverage on your mortise-and-tenon bed frames and upholstery.', 'Pending Review', '2026-12-04 10:11:39'),
(43, 'Swan Yee Htet', '09251537054', 'swanyeehtet@gmail.com', 'Hello, I would like to book a private showroom visit at Yankin Atelier this Saturday afternoon to view your walnut dining tables.', 'Pending Review', '2026-12-04 10:11:39'),
(44, 'Kyi Thar Oo', '09261550783', 'kyitharoo@gmail.com', 'Do you offer custom dimensions for the Japandi Low Tatami Bed? Our master bedroom in Golden Valley needs a 200cm width.', 'Followed Up', '2026-12-04 10:11:39'),
(45, 'Yan Lin Htun', '09691564512', 'yanlinhtun@gmail.com', 'Inquiring about delivery lead time and white-glove installation to Bahan Township for the Bouclé Modular Sofa.', 'Followed Up', '2026-12-04 10:11:39'),
(46, 'Theint Thiri Oo', '09681578241', 'theintthirioo@gmail.com', 'Could you share care guidelines and re-oiling service details for your solid Burmese teak dining sets?', 'Archived', '2026-12-04 10:11:39'),
(47, 'Soe Thu Rein', '09791591970', 'soethurein@gmail.com', 'We are an interior design studio in Kamayut working on a residential project and would love to discuss trade pricing.', 'Pending Review', '2026-12-04 10:11:39'),
(48, 'Khant Min Thu', '09771605699', 'khantminthu@gmail.com', 'Is the Nordic Solid Wood Armchair currently available in stock for immediate Yangon delivery?', 'Pending Review', '2026-12-04 10:11:39'),
(49, 'Ei Po Po Aung', '09971619428', 'eipopoaung@gmail.com', 'I am interested in the Carrara Veined Marble Island Table—can your team advise on weight and floor placement?', 'Followed Up', '2026-12-04 10:11:39'),
(50, 'Naing Win Htun', '09961633157', 'naingwinhtun@gmail.com', 'Do you ship smaller accent chairs or side tables to Mandalay, and what protective crating is included?', 'Followed Up', '2026-12-04 10:11:39'),
(51, 'Yoon Me Me', '09421646886', 'yoonmeme@gmail.com', 'Looking for two matching lounge chairs and a travertine side table for a quiet reading corner in Sanchaung.', 'Archived', '2026-12-04 10:11:39'),
(52, 'Htet Aung Kyaw', '09451660615', 'htetaungkyaw@gmail.com', 'Can we request fabric swatches of the Belgian ivory bouclé and charcoal linen before placing an order?', 'Pending Review', '2026-12-04 10:11:39'),
(53, 'Zon Moe Thu', '09251674344', 'zonmoethu@gmail.com', 'We would like to commission a bespoke solid walnut executive desk with concealed cable routing for a home study in Mayangone.', 'Pending Review', '2026-12-04 10:11:39'),
(54, 'Thant Zin Win', '09261688073', 'thantzinwin@gmail.com', 'Please let me know the warranty coverage on your mortise-and-tenon bed frames and upholstery.', 'Followed Up', '2026-12-04 10:11:39'),
(55, 'May Oo Khin', '09691701802', 'mayookhin@gmail.com', 'Hello, I would like to book a private showroom visit at Yankin Atelier this Saturday afternoon to view your walnut dining tables.', 'Followed Up', '2026-12-04 10:11:39'),
(56, 'Ko Ko Htet', '09681715531', 'kokohtet@gmail.com', 'Do you offer custom dimensions for the Japandi Low Tatami Bed? Our master bedroom in Golden Valley needs a 200cm width.', 'Archived', '2026-12-04 10:11:39'),
(57, 'Wutt Hmone Oo', '09791729260', 'wutthmoneoo@gmail.com', 'Inquiring about delivery lead time and white-glove installation to Bahan Township for the Bouclé Modular Sofa.', 'Pending Review', '2026-12-04 10:11:39'),
(58, 'Phyo Min Khant', '09771742989', 'phyominkhant@gmail.com', 'Could you share care guidelines and re-oiling service details for your solid Burmese teak dining sets?', 'Pending Review', '2026-12-04 10:11:39'),
(59, 'Sandar Lin', '09971756718', 'sandarlin@gmail.com', 'We are an interior design studio in Kamayut working on a residential project and would love to discuss trade pricing.', 'Followed Up', '2026-12-04 10:11:39'),
(60, 'Tin Htut Aung', '09961770447', 'tinhtutaung@gmail.com', 'Is the Nordic Solid Wood Armchair currently available in stock for immediate Yangon delivery?', 'Followed Up', '2026-12-04 10:11:39'),
(61, 'Moe Set Hlaing', '09421784176', 'moesethlaing@gmail.com', 'I am interested in the Carrara Veined Marble Island Table—can your team advise on weight and floor placement?', 'Archived', '2026-12-04 10:11:39'),
(62, 'Thura Min Htet', '09783105420', 'thuraminhtet@gmail.com', 'Could I schedule a consultation at your Yankin showroom for a custom solid teak dining table for eight guests?', 'Pending Review', '2026-12-04 10:13:04'),
(63, 'Khin Thandar Aye', '09763123343', 'khinthandaraye@gmail.com', 'We are furnishing a new residence in Thingangyun and would like pricing on the Walnut Floating Low Bed.', 'Followed Up', '2026-12-04 10:13:04'),
(64, 'Zwe Min Khant', '09953141266', 'zweminkhant@gmail.com', 'Is white-glove delivery available to Thanlyin for the Bronze Accent Capsule Sofa?', 'Pending Review', '2026-12-04 10:13:04'),
(65, 'Aye Thinzar Kyaw', '09983159189', 'ayethinzarkyaw@gmail.com', 'Do you offer matching upholstered dining chairs with the Bleached Oak Architectural Dining Table?', 'Archived', '2026-12-04 10:13:04'),
(66, 'Myat Thu Aung', '09403177112', 'myatthuaung@gmail.com', 'Looking for advice on pairing a Nordic Heather Chaise Sectional with a low marble coffee table.', 'Followed Up', '2026-12-04 10:13:04'),
(67, 'Hnin Pwint Phyu', '09443195035', 'hninpwintphyu@gmail.com', 'Can your atelier craft a narrower version of the Minimalist Solid Wood Desk for a home study in Tamwe?', 'Pending Review', '2026-12-04 10:13:04'),
(68, 'Kyaw Zayar Htet', '09253212958', 'kyawzayarhtet@gmail.com', 'I would like to know the lead time for made-to-order pieces and warranty terms for solid oak frames.', 'Followed Up', '2026-12-04 10:13:04'),
(69, 'Nilar Myint Oo', '09263230881', 'nilarmyintoo@gmail.com', 'Are there any seasonal showroom appointments open this Tuesday morning in Yankin?', 'Pending Review', '2026-12-04 10:13:04'),
(70, 'Pyae Hein Aung', '09673248804', 'pyaeheinaung@gmail.com', 'Interested in purchasing four Scandi Minimalist Dining Chairs—do you offer set pricing?', 'Archived', '2026-12-04 10:13:04'),
(71, 'Ei Mon Thant', '09663266727', 'eimonthant@gmail.com', 'Please share wood finish samples and care oil instructions for reclaimed Burmese golden teak.', 'Followed Up', '2026-12-04 10:13:04'),
(72, 'Nay Chi Win', '09783284650', 'naychiwin@gmail.com', 'Could I schedule a consultation at your Yankin showroom for a custom solid teak dining table for eight guests?', 'Pending Review', '2026-12-04 10:13:04'),
(73, 'Win Ko Ko', '09763302573', 'winkoko@gmail.com', 'We are furnishing a new residence in Thingangyun and would like pricing on the Walnut Floating Low Bed.', 'Followed Up', '2026-12-04 10:13:04'),
(74, 'Thae Su Hlaing', '09953320496', 'thaesuhlaing@gmail.com', 'Is white-glove delivery available to Thanlyin for the Bronze Accent Capsule Sofa?', 'Pending Review', '2026-12-04 10:13:04'),
(75, 'Htet Lin Oo', '09983338419', 'htetlinoo@gmail.com', 'Do you offer matching upholstered dining chairs with the Bleached Oak Architectural Dining Table?', 'Archived', '2026-12-04 10:13:04'),
(76, 'Su Sandi Kyaw', '09403356342', 'susandikyaw@gmail.com', 'Looking for advice on pairing a Nordic Heather Chaise Sectional with a low marble coffee table.', 'Followed Up', '2026-12-04 10:13:04'),
(77, 'Min Khant Thu', '09443374265', 'minkhantthu@gmail.com', 'Can your atelier craft a narrower version of the Minimalist Solid Wood Desk for a home study in Tamwe?', 'Pending Review', '2026-12-04 10:13:04'),
(78, 'Yoon Thiri Htet', '09253392188', 'yoonthirihtet@gmail.com', 'I would like to know the lead time for made-to-order pieces and warranty terms for solid oak frames.', 'Followed Up', '2026-12-04 10:13:04'),
(79, 'Aung Zayar Linn', '09263410111', 'aungzayarlinn@gmail.com', 'Are there any seasonal showroom appointments open this Tuesday morning in Yankin?', 'Pending Review', '2026-12-04 10:13:04'),
(80, 'May Phoo Ngon', '09673428034', 'mayphoongon@gmail.com', 'Interested in purchasing four Scandi Minimalist Dining Chairs—do you offer set pricing?', 'Archived', '2026-12-04 10:13:04'),
(81, 'Soe Lin Htun', '09663445957', 'soelinhtun@gmail.com', 'Please share wood finish samples and care oil instructions for reclaimed Burmese golden teak.', 'Followed Up', '2026-12-04 10:13:04'),
(82, 'Khin Lay Nwe', '09783463880', 'khinlaynwe@gmail.com', 'Could I schedule a consultation at your Yankin showroom for a custom solid teak dining table for eight guests?', 'Pending Review', '2026-12-04 10:13:04'),
(83, 'Ye Bhone Htet', '09763481803', 'yebhonehtet@gmail.com', 'We are furnishing a new residence in Thingangyun and would like pricing on the Walnut Floating Low Bed.', 'Followed Up', '2026-12-04 10:13:04'),
(84, 'Chaw Ei Mon', '09953499726', 'chaweimon@gmail.com', 'Is white-glove delivery available to Thanlyin for the Bronze Accent Capsule Sofa?', 'Pending Review', '2026-12-04 10:13:04'),
(85, 'Thant Zin Htet', '09983517649', 'thantzinhtet@gmail.com', 'Do you offer matching upholstered dining chairs with the Bleached Oak Architectural Dining Table?', 'Archived', '2026-12-04 10:13:04'),
(86, 'Hlaing Hsu Myat', '09403535572', 'hlainghsumyat@gmail.com', 'Looking for advice on pairing a Nordic Heather Chaise Sectional with a low marble coffee table.', 'Followed Up', '2026-12-04 10:13:04'),
(87, 'Ko Ko Lwin', '09443553495', 'kokolwin@gmail.com', 'Can your atelier craft a narrower version of the Minimalist Solid Wood Desk for a home study in Tamwe?', 'Pending Review', '2026-12-04 10:13:04'),
(88, 'Mya Thiri Oo', '09253571418', 'myathirioo@gmail.com', 'I would like to know the lead time for made-to-order pieces and warranty terms for solid oak frames.', 'Followed Up', '2026-12-04 10:13:04'),
(89, 'Zin Wai Yan', '09263589341', 'zinwaiyan@gmail.com', 'Are there any seasonal showroom appointments open this Tuesday morning in Yankin?', 'Pending Review', '2026-12-04 10:13:04'),
(90, 'Pan Ei Mon', '09673607264', 'paneimon@gmail.com', 'Interested in purchasing four Scandi Minimalist Dining Chairs—do you offer set pricing?', 'Archived', '2026-12-04 10:13:04'),
(91, 'Kyaw Htut Aung', '09663625187', 'kyawhtutaung@gmail.com', 'Please share wood finish samples and care oil instructions for reclaimed Burmese golden teak.', 'Followed Up', '2026-12-04 10:13:04'),
(92, 'Shwe Zin Aye', '09783643110', 'shwezinaye@gmail.com', 'Could I schedule a consultation at your Yankin showroom for a custom solid teak dining table for eight guests?', 'Pending Review', '2026-12-04 10:13:04'),
(93, 'Phyo Thu Rein', '09763661033', 'phyothurein@gmail.com', 'We are furnishing a new residence in Thingangyun and would like pricing on the Walnut Floating Low Bed.', 'Followed Up', '2026-12-04 10:13:04'),
(94, 'Hnin Wai Oo', '09953678956', 'hninwaioo@gmail.com', 'Is white-glove delivery available to Thanlyin for the Bronze Accent Capsule Sofa?', 'Pending Review', '2026-12-04 10:13:04'),
(95, 'Naing Ko Ko', '09983696879', 'naingkoko@gmail.com', 'Do you offer matching upholstered dining chairs with the Bleached Oak Architectural Dining Table?', 'Archived', '2026-12-04 10:13:04'),
(96, 'Thinzar Moe', '09403714802', 'thinzarmoe@gmail.com', 'Looking for advice on pairing a Nordic Heather Chaise Sectional with a low marble coffee table.', 'Followed Up', '2026-12-04 10:13:04'),
(97, 'Aung Si Thu', '09443732725', 'aungsithu@gmail.com', 'Can your atelier craft a narrower version of the Minimalist Solid Wood Desk for a home study in Tamwe?', 'Pending Review', '2026-12-04 10:13:04'),
(98, 'Nang Lao Kham', '09253750648', 'nanglaokham@gmail.com', 'I would like to know the lead time for made-to-order pieces and warranty terms for solid oak frames.', 'Followed Up', '2026-12-04 10:13:04'),
(99, 'Hein Thura Aung', '09263768571', 'heinthuraaung@gmail.com', 'Are there any seasonal showroom appointments open this Tuesday morning in Yankin?', 'Pending Review', '2026-12-04 10:13:04'),
(100, 'Aye Myat Noe', '09673786494', 'ayemyatnoe@gmail.com', 'Interested in purchasing four Scandi Minimalist Dining Chairs—do you offer set pricing?', 'Archived', '2026-12-04 10:13:04'),
(101, 'Zaw Myo Htet', '09663804417', 'zawmyohtet@gmail.com', 'Please share wood finish samples and care oil instructions for reclaimed Burmese golden teak.', 'Followed Up', '2026-12-04 10:13:04'),
(102, 'Kay Thi Win', '09783822340', 'kaythiwin@gmail.com', 'Could I schedule a consultation at your Yankin showroom for a custom solid teak dining table for eight guests?', 'Pending Review', '2026-12-04 10:13:04'),
(103, 'Swan Htet Naing', '09763840263', 'swanhtetnaing@gmail.com', 'We are furnishing a new residence in Thingangyun and would like pricing on the Walnut Floating Low Bed.', 'Followed Up', '2026-12-04 10:13:04'),
(104, 'Phyu Thwe Oo', '09953858186', 'phyuthweoo@gmail.com', 'Is white-glove delivery available to Thanlyin for the Bronze Accent Capsule Sofa?', 'Pending Review', '2026-12-04 10:13:04'),
(105, 'Lin Htet Kyaw', '09983876109', 'linhtetkyaw@gmail.com', 'Do you offer matching upholstered dining chairs with the Bleached Oak Architectural Dining Table?', 'Archived', '2026-12-04 10:13:04'),
(106, 'Myat Noe Thu', '09403894032', 'myatnoethu@gmail.com', 'Looking for advice on pairing a Nordic Heather Chaise Sectional with a low marble coffee table.', 'Followed Up', '2026-12-04 10:13:04'),
(107, 'Yan Naing Htet', '09443911955', 'yannainghtet@gmail.com', 'Can your atelier craft a narrower version of the Minimalist Solid Wood Desk for a home study in Tamwe?', 'Pending Review', '2026-12-04 10:13:04'),
(108, 'Ei Phyu Sin', '09253929878', 'eiphyusin@gmail.com', 'I would like to know the lead time for made-to-order pieces and warranty terms for solid oak frames.', 'Followed Up', '2026-12-04 10:13:04'),
(109, 'Min Thu Rein', '09263947801', 'minthurein@gmail.com', 'Are there any seasonal showroom appointments open this Tuesday morning in Yankin?', 'Pending Review', '2026-12-04 10:13:04'),
(110, 'Thuzar Aung', '09673965724', 'thuzaraung@gmail.com', 'Interested in purchasing four Scandi Minimalist Dining Chairs—do you offer set pricing?', 'Archived', '2026-12-04 10:13:04'),
(111, 'Kaung Myat Kyaw', '09663983647', 'kaungmyatkyaw@gmail.com', 'Please share wood finish samples and care oil instructions for reclaimed Burmese golden teak.', 'Followed Up', '2026-12-04 10:13:04');

-- --------------------------------------------------------

--
-- Table structure for table `products`
--

CREATE TABLE `products` (
  `id` int NOT NULL,
  `name` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `price` int NOT NULL,
  `stock` int NOT NULL DEFAULT '0',
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `description` text COLLATE utf8mb4_unicode_ci,
  `category` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL DEFAULT 'Chairs',
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `products`
--

INSERT INTO `products` (`id`, `name`, `price`, `stock`, `image`, `description`, `category`, `created_at`) VALUES
(1, 'Nordic Solid Wood Armchair', 420000, 25, '1795085605_chair1.jpg', 'A sculptural meditation in Danish ergonomics and Japanese joint assembly. Shaped from certified American walnut, with curved continuous armrests hand-planed to invite the palm natural resting curvature.', 'chairs', '2026-11-13 16:10:10'),
(2, 'Curved Lounge Armchair', 580000, 50, '1795085619_chair2.jpg', 'Cocooning organic silhouette upholstered in heavyweight Belgian ivory bouclé wool. Resting upon an oiled oak plinth.', 'chairs', '2026-11-13 16:10:10'),
(3, 'Scandi Minimalist Dining Chair', 260000, 36, '1795085630_chair3.jpg', 'Crafted from reclaimed Burmese golden teak with mortise and tenon joinery. Lightweight yet extraordinarily durable.', 'chairs', '2026-11-13 16:10:10'),
(4, 'Rattan Occasional Lounge Chair', 490000, 14, '1795085688_chair4.jpg', 'Deep seating comfort with custom brass feet accents and natural hand-woven French cane weave backrest.', 'chairs', '2026-11-13 16:10:10'),
(5, 'Velvet Accent Atelier Chair', 520000, 6, '1795085700_chair5.jpg', 'Architectural spindle silhouette wrapped in custom emerald mohair velvet with linen cushions.', 'chairs', '2026-11-13 16:10:10'),
(6, 'Minimalist Turned Wooden Stool', 180000, 40, '1795085751_chair7.jpg', 'Solid turned hardwood stool and side plinth with satin wax finish.', 'chairs', '2026-11-13 16:10:10'),
(7, 'Bouclé Modular Sofa', 1250000, 8, '1795085777_couch1.jpg', 'Three-piece low-profile modular sofa offering fluid spatial arrangements and tactile softness.', 'sofas', '2026-11-13 16:10:10'),
(8, 'Curved Sculptural Lounge Sofa', 1480000, 12, '1795085795_couch2.jpg', 'Sweeping organic curvature upholstered in textured neutral bouclé, designed for open salon living spaces.', 'sofas', '2026-11-13 16:10:10'),
(9, 'Minimalist Linen Three-Seater', 1650000, 9, '1795085808_couch3.jpg', 'Generous proportions, deep feather-down cushioning, and unbleached Belgian linen removable slipcovers.', 'sofas', '2026-11-14 16:33:38'),
(10, 'Caramel Leather Chaise Longue', 2100000, 4, '1795085849_couch4.jpg', 'Vegetable-tanned full-grain aniline saddle leather over an architectural smoked oak base.', 'sofas', '2026-11-14 16:33:38'),
(11, 'Compact Nordic Loveseat', 890000, 15, '1795085870_couch5.jpg', 'Tailored two-seater ideal for intimate studies and apartments, featuring tapered solid ash legs.', 'sofas', '2026-11-14 16:33:38'),
(12, 'Solid Natural Oak Dining Table', 890000, 12, '1795086255_table1.jpg', 'Eight-seater architectural dining table crafted from sustainably sourced European white oak with chamfered edges.', 'tables', '2026-11-14 16:33:38'),
(13, 'Solid Walnut Executive Table', 1120000, 7, '1795086240_table2.jpg', 'Substantial book-matched American walnut top showcasing natural cathedral grain patterns.', 'tables', '2026-11-14 16:33:38'),
(14, 'Marble Low Coffee Table', 520000, 16, '1795086229_table3.jpg', 'Honed organic marble slab elevated on solid smoked oak plinth feet.', 'tables', '2026-11-14 16:33:38'),
(15, 'Travertine Architectural Side Table', 380000, 22, '1795086216_table4.jpg', 'Monolithic Roman travertine with unfilled porous texture and geometric cylindrical form.', 'tables', '2026-11-14 16:33:38'),
(16, 'Round Oak Bistro Dining Table', 640000, 18, '1795086204_table5.jpg', 'Centrally pedestal-mounted solid oak dining table creating unencumbered legroom.', 'tables', '2026-11-14 16:33:38'),
(17, 'Minimalist Solid Wood Desk', 750000, 11, '1795086189_table6.jpg', 'Integrated wire management channel, dual concealed shallow drawers, and solid timber construction.', 'tables', '2026-11-14 16:33:38'),
(18, 'Upholstered Platform Bed', 1480000, 10, '1795086159_bed1.jpg', 'Low-profile solid hardwood platform upholstered in textured wool bouclé with an integrated headboard ledge.', 'beds', '2026-11-14 16:33:38'),
(19, 'Japandi Low Tatami Bed', 1850000, 6, '1795086151_bed2.jpg', 'Wide low-slung frame in natural white oak inspired by traditional Japanese sleeping platforms.', 'beds', '2026-11-14 16:33:38'),
(20, 'Solid Oak Frame King Bed', 1720000, 8, '1795086140_bed3.jpg', 'Substantial architectural bedstead featuring mortise and tenon corner joints and rounded edge profiles.', 'beds', '2026-11-14 16:33:38'),
(21, 'Walnut Floating Low Bed', 1650000, 7, '1795086130_bed4.jpg', 'Recessed plinth base creating a serene weightless silhouette in master bedrooms.', 'beds', '2026-11-14 16:33:38'),
(22, 'Natural Linen Canopy Bed', 2250000, 4, '1795086120_bed5.jpg', 'Slender blackened steel and solid teak four-post framework dressed with sheer Belgian linen drapes.', 'beds', '2026-11-14 16:33:38'),
(23, 'Minimalist Queen Platform Bed', 1390000, 14, '1795086111_bed6.jpg', 'Clean horizontal lines with an angled ergonomic headboard for evening reading.', 'beds', '2026-11-14 16:33:38'),
(24, 'Nordic Timber Storage Bed', 1580000, 9, '1795086101_bed7.jpg', 'Concealed soft-close solid timber pull-out drawers integrated seamlessly beneath the mattress base.', 'beds', '2026-11-14 16:33:38'),
(25, 'Coastal Retreat Woven Bed', 1890000, 5, '1795086092_bed8.jpg', 'Intricately hand-woven Danish paper cord headboard framed in natural oil-treated white oak.', 'beds', '2026-11-14 16:33:38'),
(26, 'Woven Rattan Headboard Bed', 1620000, 8, '1795086065_bed9.jpg', 'Natural rattan weave paneling set into a curved steam-bent solid teak surround.', 'beds', '2026-11-14 16:33:38'),
(27, 'Modern Slate Upholstered Bed', 1790000, 6, '1795086058_bed10.jpg', 'Tailored Belgian linen upholstery in charcoal slate with brushed bronze recessed legs.', 'beds', '2026-11-14 16:33:38'),
(33, 'Heritage Carved Oak Dining Table', 1180000, 9, '1796378297_table7.jpg', 'Turned solid oak trestle dining table finished with warm hand-rubbed linseed oil, offering generous seating for six in contemporary dining rooms.', 'tables', '2026-12-04 09:54:32'),
(34, 'Waterfall Quartz & Walnut Island Table', 340000, 24, '1796378396_table8.jpg', 'Architectural waterfall island table pairing a honed white quartz surface with warm vertical walnut paneling, engineered for generous gathering and contemporary dining.', 'tables', '2026-12-04 09:54:32'),
(35, 'Bleached Oak Architectural Dining Table', 1350000, 7, '1796378406_table9.jpg', 'Architectural bleached white-oak dining table paired with tailored oatmeal linen seating proportions, crafted with clean chamfered edges.', 'tables', '2026-12-04 09:54:32'),
(36, 'Carrara Veined Marble Island Table', 390000, 18, '1796378414_table10.jpg', 'Expansive Carrara-veined waterfall marble island table featuring mitered stone sides and recessed cabinetry, crafted as a luminous centerpiece for open-plan dining.', 'tables', '2026-12-04 09:54:32'),
(37, 'Bronze Accent Capsule Sofa', 1950000, 6, '1796378721_couch6.jpg', 'Sculptural cream upholstered sofa framed by rounded burnished copper-bronze capsule armrests, bringing warm architectural elegance to contemporary living spaces.', 'sofas', '2026-12-04 10:05:21'),
(38, 'Nordic Heather Chaise Sectional', 1520000, 11, '1796378722_couch7.jpg', 'Tailored Scandinavian chaise sectional upholstered in durable heather-grey woven linen over slender brushed steel legs for relaxed everyday lounging.', 'sofas', '2026-12-04 10:05:21'),
(39, 'Sandstone Curved Barrel Sofa', 1740000, 7, '1796378723_couch8.jpg', 'Minimalist barrel-back sofa with sweeping continuous arms, plush sandstone upholstery, and subtle brushed brass legs designed for serene salon interiors.', 'sofas', '2026-12-04 10:05:21'),
(40, 'Saffron Organic Serpentine Sofa', 2350000, 4, '1796378724_couch9.jpg', 'Statement serpentine lounge sofa wrapped in rich saffron wool bouclé with a continuous cylindrical bolster backrest and asymmetric resting cushion.', 'sofas', '2026-12-04 10:05:21'),
(41, 'Slate Corner Lounge Sectional', 1890000, 8, '1796378725_couch10.jpg', 'Generously proportioned L-shaped corner sectional in tactile slate weave with deep feather-blend cushions and refined tapered steel legs.', 'sofas', '2026-12-04 10:05:21'),
(42, 'Walnut Frame Oatmeal Club Chair', 620000, 12, '1796378783_chair8.jpg', 'Deep-seated lounge armchair upholstered in textured oatmeal Belgian linen, cradled within an exposed solid American walnut timber frame.', 'chairs', '2026-12-04 10:06:23'),
(43, 'Natural Oak Spindle Lounge Chair', 540000, 15, '1796378784_chair9.jpg', 'Airy spindle-arm armchair handcrafted from natural oil-finished white oak, paired with generously lofty ivory linen cushions for quiet reading corners.', 'chairs', '2026-12-04 10:06:23'),
(44, 'Champagne Fluted Velvet Armchair', 480000, 10, '1796378785_chair10.jpg', 'Scalloped barrel-back accent chair featuring vertical channel-tufted champagne velvet upholstery over slender splayed brushed steel legs.', 'chairs', '2026-12-04 10:06:23'),
(45, 'Forest Wool Mid-Century Armchair', 560000, 9, '1796378786_chair11.jpg', 'Mid-century sculpted golden teak frame with fluidly contoured armrests and tailored deep forest-green wool upholstery.', 'chairs', '2026-12-04 10:06:23');

-- --------------------------------------------------------

--
-- Table structure for table `subscribers`
--

CREATE TABLE `subscribers` (
  `id` int NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `subscribers`
--

INSERT INTO `subscribers` (`id`, `email`, `created_at`) VALUES
(1, 'winthumon@gmail.com', '2026-11-13 16:10:46'),
(2, 'myatthinzarmaw@gmail.com', '2026-11-13 16:10:46'),
(3, 'kyawhtetaung@gmail.com', '2026-11-19 15:33:28'),
(6, 'thawhtetoo@gmail.com', '2026-12-01 07:36:17'),
(7, 'thihaaung@gmai.com', '2026-12-01 07:36:39'),
(8, 'moethiha@gmail.com', '2026-12-01 07:36:55'),
(9, 'kaungthantsin@gmail.com', '2026-12-01 07:37:07'),
(10, 'aungkyawmoe@gmail.com', '2026-12-04 10:10:23'),
(11, 'htetmyatlin@gmail.com', '2026-12-04 10:10:23'),
(12, 'zayarlinhtun@gmail.com', '2026-12-04 10:10:23'),
(13, 'thetnaingoo@gmail.com', '2026-12-04 10:10:23'),
(14, 'pyaephyoaung@gmail.com', '2026-12-04 10:10:23'),
(15, 'waiyanhtet@gmail.com', '2026-12-04 10:10:23'),
(16, 'yehtetkyaw@gmail.com', '2026-12-04 10:10:23'),
(17, 'swanhtetaung@gmail.com', '2026-12-04 10:10:23'),
(18, 'thantzinoo@gmail.com', '2026-12-04 10:10:23'),
(19, 'heinhtetaung@gmail.com', '2026-12-04 10:10:23'),
(20, 'myominhtet@gmail.com', '2026-12-04 10:10:23'),
(21, 'naylinhtun@gmail.com', '2026-12-04 10:10:23'),
(22, 'khantsithu@gmail.com', '2026-12-04 10:10:23'),
(23, 'zinkoko@gmail.com', '2026-12-04 10:10:23'),
(24, 'bhonemyatkyaw@gmail.com', '2026-12-04 10:10:23'),
(25, 'phyowaiyan@gmail.com', '2026-12-04 10:10:23'),
(26, 'nandakyawswar@gmail.com', '2026-12-04 10:10:23'),
(27, 'aungmyothant@gmail.com', '2026-12-04 10:10:23'),
(28, 'kyawzinhtet@gmail.com', '2026-12-04 10:10:23'),
(29, 'minthukyaw@gmail.com', '2026-12-04 10:10:23'),
(30, 'hantunzaw@gmail.com', '2026-12-04 10:10:23'),
(31, 'saiwannhlaing@gmail.com', '2026-12-04 10:10:23'),
(32, 'hlaingminkhant@gmail.com', '2026-12-04 10:10:23'),
(33, 'thureinsoe@gmail.com', '2026-12-04 10:10:23'),
(34, 'kokonaing@gmail.com', '2026-12-04 10:10:23'),
(35, 'yeyintaung@gmail.com', '2026-12-04 10:10:23'),
(36, 'kaungmyatthu@gmail.com', '2026-12-04 10:10:23'),
(37, 'sithuaung@gmail.com', '2026-12-04 10:10:23'),
(38, 'nainglinaung@gmail.com', '2026-12-04 10:10:23'),
(39, 'chitminko@gmail.com', '2026-12-04 10:10:23'),
(40, 'linhtetaung@gmail.com', '2026-12-04 10:10:23'),
(41, 'arkarminhtet@gmail.com', '2026-12-04 10:10:23'),
(42, 'yannaingsoe@gmail.com', '2026-12-04 10:10:23'),
(43, 'thuraaung@gmail.com', '2026-12-04 10:10:23'),
(44, 'htunlinkyaw@gmail.com', '2026-12-04 10:10:23'),
(45, 'pyaesoneoo@gmail.com', '2026-12-04 10:10:23'),
(46, 'kyawminoo@gmail.com', '2026-12-04 10:10:23'),
(47, 'myintmyatthu@gmail.com', '2026-12-04 10:10:23'),
(48, 'zwehtetnaing@gmail.com', '2026-12-04 10:10:23'),
(49, 'shwebonepyae@gmail.com', '2026-12-04 10:10:23'),
(50, 'soemoeaung@gmail.com', '2026-12-04 10:10:23'),
(51, 'aungkhantpaing@gmail.com', '2026-12-04 10:10:23'),
(52, 'minsettaung@gmail.com', '2026-12-04 10:10:23'),
(53, 'lwinmoeaung@gmail.com', '2026-12-04 10:10:23'),
(54, 'zawlinhtet@gmail.com', '2026-12-04 10:10:23'),
(55, 'tinmaungwin@gmail.com', '2026-12-04 10:10:23'),
(56, 'htetwaiyan@gmail.com', '2026-12-04 10:10:23'),
(57, 'oakkarmin@gmail.com', '2026-12-04 10:10:23'),
(58, 'thanhtutaung@gmail.com', '2026-12-04 10:10:23'),
(59, 'kyawswarlin@gmail.com', '2026-12-04 10:10:23'),
(60, 'hninwailwin@gmail.com', '2026-12-04 10:10:23'),
(61, 'sumyatnoe@gmail.com', '2026-12-04 10:10:23'),
(62, 'maythukyaw@gmail.com', '2026-12-04 10:10:23'),
(63, 'khinyadanaoo@gmail.com', '2026-12-04 10:10:23'),
(64, 'eimonkyaw@gmail.com', '2026-12-04 10:10:23'),
(65, 'ayechanmoe@gmail.com', '2026-12-04 10:10:23'),
(66, 'nweniwin@gmail.com', '2026-12-04 10:10:23'),
(67, 'phyusinthant@gmail.com', '2026-12-04 10:10:23'),
(68, 'thandarhlaing@gmail.com', '2026-12-04 10:10:23'),
(69, 'htethtetaung@gmail.com', '2026-12-04 10:10:23'),
(70, 'zinmarlwin@gmail.com', '2026-12-04 10:10:23'),
(71, 'yoonwadihtet@gmail.com', '2026-12-04 10:10:23'),
(72, 'chawsuhlaing@gmail.com', '2026-12-04 10:10:23'),
(73, 'maymyatmon@gmail.com', '2026-12-04 10:10:23'),
(74, 'nangkhamhtwe@gmail.com', '2026-12-04 10:10:23'),
(75, 'poeeisan@gmail.com', '2026-12-04 10:10:23'),
(76, 'shwesinoo@gmail.com', '2026-12-04 10:10:23'),
(77, 'kyiphyukhin@gmail.com', '2026-12-04 10:10:23'),
(78, 'hlayaminoo@gmail.com', '2026-12-04 10:10:23'),
(79, 'thirishwesin@gmail.com', '2026-12-04 10:10:23'),
(80, 'myathandaroo@gmail.com', '2026-12-04 10:10:23'),
(81, 'linlattkyaw@gmail.com', '2026-12-04 10:10:23'),
(82, 'wuttyeehtun@gmail.com', '2026-12-04 10:10:23'),
(83, 'nilarwin@gmail.com', '2026-12-04 10:10:23'),
(84, 'sandaraung@gmail.com', '2026-12-04 10:10:23'),
(85, 'hsumyathtet@gmail.com', '2026-12-04 10:10:23'),
(86, 'kaythweoo@gmail.com', '2026-12-04 10:10:23'),
(87, 'mimikhaing@gmail.com', '2026-12-04 10:10:23'),
(88, 'thaesuwai@gmail.com', '2026-12-04 10:10:23'),
(89, 'nanmyatnoe@gmail.com', '2026-12-04 10:10:23'),
(90, 'moehayko@gmail.com', '2026-12-04 10:10:23'),
(91, 'khinezinthant@gmail.com', '2026-12-04 10:10:23'),
(92, 'pyaewadihtun@gmail.com', '2026-12-04 10:10:23'),
(93, 'yaminphyu@gmail.com', '2026-12-04 10:10:23'),
(94, 'eishwesin@gmail.com', '2026-12-04 10:10:23'),
(95, 'lwinmaroo@gmail.com', '2026-12-04 10:10:23'),
(96, 'chomarwin@gmail.com', '2026-12-04 10:10:23'),
(97, 'yuyanaing@gmail.com', '2026-12-04 10:10:23'),
(98, 'zonpwintphyu@gmail.com', '2026-12-04 10:10:23'),
(99, 'paneiphyu@gmail.com', '2026-12-04 10:10:23'),
(100, 'hnineihlaing@gmail.com', '2026-12-04 10:10:23'),
(101, 'swezinhtet@gmail.com', '2026-12-04 10:10:23'),
(102, 'theintnadioo@gmail.com', '2026-12-04 10:10:23'),
(103, 'thuzarnwe@gmail.com', '2026-12-04 10:10:23'),
(104, 'ayemyatthu@gmail.com', '2026-12-04 10:10:23'),
(105, 'htetyamonoo@gmail.com', '2026-12-04 10:10:23'),
(106, 'khinmyochit@gmail.com', '2026-12-04 10:10:23'),
(107, 'maythazinoo@gmail.com', '2026-12-04 10:10:23'),
(108, 'phyothiriaung@gmail.com', '2026-12-04 10:10:23'),
(109, 'supyaesone@gmail.com', '2026-12-04 10:10:23');

-- --------------------------------------------------------

--
-- Table structure for table `team`
--

CREATE TABLE `team` (
  `id` int NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `position` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `image` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `team`
--

INSERT INTO `team` (`id`, `name`, `position`, `image`, `created_at`) VALUES
(1, 'Phone Myat Win', 'Founder & Principal Architect', '1795110410_phonemyatwin.jpg', '2026-11-13 16:10:10'),
(2, 'Thae Nay Nwe Soe', 'Master Joinery Lead & Cabinetmaker', '1795110392_thaenaynwesoe.jpg', '2026-11-13 16:10:10'),
(3, 'Su Thinzar Htet', 'Head of Timber Procurement & Forestry', '1795110382_suthinzarhtet.jpg', '2026-11-13 16:10:10'),
(4, 'Myat Chal Oo', 'Lead Spatial & Interior Architect', '1795110374_myatchaloo.jpg', '2026-11-13 16:10:10'),
(5, 'Nyi Nyi Aung', 'Textile Conservator & Finishing Artisan', '1795110340_nyinyiaung.jpg', '2026-11-13 16:10:10'),
(6, 'Min Khant Naung', 'Showroom Director & Client Concierge', '1795110469_minkhantnaung.jpg', '2026-11-19 17:47:49');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `name` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `email` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `phone` varchar(30) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci NOT NULL,
  `created_at` timestamp NOT NULL DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `name`, `email`, `phone`, `password`, `created_at`) VALUES
(1, 'Phone Myat Win', 'phonemyatwin@gmail.com', '09973383719', '$2y$12$z13C13TW3SdD5Uph65rrNuaxmEnjHITe0.DMqpus51MT/C5rsEYCC', '2026-11-20 08:58:10'),
(2, 'Thae Nay Nwe Soe', 'thaenaynwesoe@gmail.com', '09775031721', '$2y$12$D30LnzOH2GwFJkYMikeTiO6m3J4Hcp6uIYbaTbAbjrqGPdt5XuvTK', '2026-11-21 12:51:39'),
(3, 'Su Thinzar Htet', 'suthinzarhtet@gmail.com', '09975051102', '$2y$12$7AGLZJtPMdpmv3/PF.6Jp.UjDUJw4dp5hSiRrUW3dPtWpuRlsbY/6', '2026-11-21 12:52:25'),
(4, 'Myat Chal Oo', 'myatchaloo@gmail.com', '09965070483', '$2y$12$a628D6W69PZWXHSqVy4WQ.dRKfQ4ttBbMbVZ5WP.04.A1vPmffwIW', '2026-11-21 12:52:41'),
(5, 'Nyi Nyi Aung', 'nyinyiaung@gmail.com', '09763031981', '$2y$12$l7R0bBbSrytZ.C3UnhVfSuwBhEtrf9lZXOA1BIx8foVJ0I5bu/nL.', '2026-11-21 12:53:04'),
(6, 'Min Khant Naung', 'minkhantnaung@gmail.com', '09940601020', '$2y$12$cJiVeEWHS9pSsu1NrKOA5uyFs2J8GIqvZsGFnrgOqnkq3azOKLMVO', '2026-11-21 12:53:28'),
(10, 'Nyan Swan Aung', 'nyanswanaung@gmail.com', '09255128626', '$2y$12$1c4heU6.4oUT.tiT6ZCHL.LganAtLCOYCwIpvOQ7py1TqMv0RmBpm', '2026-12-01 07:46:02'),
(11, 'Aung Myat Min', 'aungmyatmin@gmail.com', '09265148007', '$2y$12$nJ0BSMghJNAuIsth7LgEfuYnMgFDUSmz03JsFTerqfWyf0lQXF3Y2', '2026-12-04 10:17:03'),
(12, 'Htet Linn Aung', 'htetlinnaung@gmail.com', '09695167388', '$2y$12$XAHwmKVEMx0sUJPHK2/a/eBcgSWCk5at/M9m3TNw.gxbBTVa/K82S', '2026-12-04 10:17:03'),
(13, 'Zayar Phyo Kyaw', 'zayarphyokyaw@gmail.com', '09685186769', '$2y$12$CGLHl/OfbCO5p0zC4MPi5umnfw.ott8azVPCrsnOvuZDVWPpQHe5m', '2026-12-04 10:17:03'),
(14, 'Thet Paing Soe', 'thetpaingsoe@gmail.com', '09795206150', '$2y$12$Dti77NmP6Cfpn4y3agdef.3lj0ySq8Vve3MPjljCQQK.ePjlBsCIG', '2026-12-04 10:17:03'),
(15, 'Pyae Sone Htet', 'pyaesonehtet@gmail.com', '09775225531', '$2y$12$HMmycIuglTmHWjrUpNt28uukrpL0bxcSMp5U4HHcxLRGOVe1nJc5O', '2026-12-04 10:17:03'),
(16, 'Wai Yan Kyaw', 'waiyankyaw@gmail.com', '09975244912', '$2y$12$7ikTMIDpWmNSPZUW7Ols1eLtfic0Aqyh7N/SSj6MlGra9rO5Bu7F2', '2026-12-04 10:17:03'),
(17, 'Ye Htet Aung', 'yehtetaung@gmail.com', '09965264293', '$2y$12$7O/v0UnroiWn71gQ8sKBkeLzZi0fDb1vD8.t9mnJeysQ5eFQc/IU6', '2026-12-04 10:17:03'),
(18, 'Swan Htet Linn', 'swanhtetlinn@gmail.com', '09425283674', '$2y$12$RvOlKdrBN.QuaCoGv6YYW.vk25UtIRfGg50jZlVSCo9jHGU4UUDdy', '2026-12-04 10:17:03'),
(19, 'Thant Zin Kyaw', 'thantzinkyaw@gmail.com', '09455303055', '$2y$12$QDp4ucWm4NIByh7pDvoToeieYBeMKFzgOfQ/igW9q1ey3VCe.qvuy', '2026-12-04 10:17:03'),
(20, 'Hein Htet Linn', 'heinhtetlinn@gmail.com', '09255322436', '$2y$12$L9hJrbDYRYteTlx5Jd5k3.WqGsswlkJ77JTZPHqtouHg/Qqxi.0Ay', '2026-12-04 10:17:03'),
(21, 'Myo Min Aung', 'myominaung@gmail.com', '09265341817', '$2y$12$OwmVJgHk63/t8Bz6qRQapuvIRhtdXc3fiCEFSi63gxymnNkhPHFcS', '2026-12-04 10:17:03'),
(22, 'Nay Lin Aung', 'naylinaung@gmail.com', '09695361198', '$2y$12$AynIRfgOR5YITEkgRhpBuuO33fAqWy3is0sHrv1jZ2h.Y/6bxlWyi', '2026-12-04 10:17:03'),
(23, 'Khant Si Thu Aung', 'khantsithuaung@gmail.com', '09685380579', '$2y$12$jVURKfPTIfX0ftepj5Nrdu5V5liUOoP0n95TFk1g4j3/wYE7sVGV2', '2026-12-04 10:17:03'),
(24, 'Zin Ko Htet', 'zinkohtet@gmail.com', '09795399960', '$2y$12$x4lNevMsElm5IVXzVS8ybuWGwgEvU9xQmsESs.K987qQGMwu32/MG', '2026-12-04 10:17:03'),
(25, 'Bhone Myat Aung', 'bhonemyataung@gmail.com', '09775419341', '$2y$12$VqyE.UnSmB1Z3JKv.qeSruHMv/8vJ4bhBlH3AxNoj5M2QotdtM2T6', '2026-12-04 10:17:03'),
(26, 'Phyo Wai Kyaw', 'phyowaikyaw@gmail.com', '09975438722', '$2y$12$csiPC7KboSIRgj1E2KWMS.s2xGOQ8Ffq.3/c3d4kAQr8i.wQXumfa', '2026-12-04 10:17:03'),
(27, 'Nanda Kyaw Zin', 'nandakyawzin@gmail.com', '09965458103', '$2y$12$q6kGNL/ESrU.T5FuBVQ/q.J1JDetLW1P7hQe6e3AaUeQNG1YODC3.', '2026-12-04 10:17:03'),
(28, 'Aung Myo Htet', 'aungmyohtet@gmail.com', '09425477484', '$2y$12$cUb9XOvCieFDNL73LcwvT.No2aASK/QolJS6cp8SkUQU3w8w/v2Qy', '2026-12-04 10:17:03'),
(29, 'Kyaw Zin Aung', 'kyawzinaung@gmail.com', '09455496865', '$2y$12$yxWSFBkgI57lzmCBd.sBVeyB9mS4ewoKE0EfDH/D.7HYakWruY5wC', '2026-12-04 10:17:03'),
(30, 'Min Thu Htet', 'minthuhtet@gmail.com', '09255516246', '$2y$12$kuBEQkPhLMpeKrdlBqpJEuL4lq7M2Aa9yibosg7PRNrF.pDF2KeV2', '2026-12-04 10:17:03'),
(31, 'Han Tun Aung', 'hantunaung@gmail.com', '09265535627', '$2y$12$x5HNyU/s5qH1Qi2MRitbCesWhYYthJ.W7tZEcTMIas3yeVWQ8dMF2', '2026-12-04 10:17:03'),
(32, 'Sai Wann Kyaw', 'saiwannkyaw@gmail.com', '09695555008', '$2y$12$Ied4btdfj/xwpdjf4JaK2e00QzxMc.WNch8m6ltkgtlfritgGrgT6', '2026-12-04 10:17:03'),
(33, 'Hlaing Min Aung', 'hlaingminaung@gmail.com', '09685574389', '$2y$12$04QtyKR5cGVNbylXYojws.qwAgdAzL/vHXCH0Hkxlw2jnFcfZuOFa', '2026-12-04 10:17:03'),
(34, 'Thu Rein Htet', 'thureinhtet@gmail.com', '09795593770', '$2y$12$vB8bfU8ickBSu62kPqhmSu9XHCS/n3rF5.jWxi/KgaE7Ss1K.YINa', '2026-12-04 10:17:03'),
(35, 'Ko Ko Hlaing', 'kokohlaing@gmail.com', '09775613151', '$2y$12$vv0MYvBhBGHG17zhRYeSWeCyyxt3lM88Ov7Y3dcYZmxDHVSgUnPj.', '2026-12-04 10:17:03'),
(36, 'Ye Yint Kyaw', 'yeyintkyaw@gmail.com', '09975632532', '$2y$12$e.acU4cltp0oly4On.HtDORVeh/1sX8tKEVGXlVcTsU2m9A8xBE3m', '2026-12-04 10:17:03'),
(37, 'Kaung Myat Linn', 'kaungmyatlinn@gmail.com', '09965651913', '$2y$12$rzjqvGuOBBfbr.hwsGX/3e9nMuqL6o.CkKYuHmfS2MO/V.lgFiSQa', '2026-12-04 10:17:03'),
(38, 'Si Thu Kyaw', 'sithukyaw@gmail.com', '09425671294', '$2y$12$0ylsn8NSmWOy0lOAMKaxleRaHOJw0B0scLDEhtiIWupr3VtqOEzm6', '2026-12-04 10:17:03'),
(39, 'Naing Lin Htet', 'nainglinhtet@gmail.com', '09455690675', '$2y$12$1xUQRFhMQGCjzASMW7UPr.VFwh6s29xcTXFRIdOMQpsIKJye9Dzfm', '2026-12-04 10:17:03'),
(40, 'Chit Min Htet', 'chitminhtet@gmail.com', '09255710056', '$2y$12$NfF/hdu/SqU1QndP4HQoOeLnlQUVJ/B5F.Q1xLedInyZ4CK31DTXy', '2026-12-04 10:17:03'),
(41, 'Lin Htet Kyaw', 'linhtetkyaw@gmail.com', '09265729437', '$2y$12$n/RaZ0SHzg2n.yVvZOllEe7h0XtI4uNQDuVv/QDcLLQAdQ9ZeWKCK', '2026-12-04 10:17:03'),
(42, 'Arkar Min Aung', 'arkarminaung@gmail.com', '09695748818', '$2y$12$Tw/x3ka6tMLmZV47owPfceGb22S0NTtdb1QhThbpyyYUW2gJ5veHS', '2026-12-04 10:17:03'),
(43, 'Yan Naing Kyaw', 'yannaingkyaw@gmail.com', '09685768199', '$2y$12$Ybly6eKfW5trHEceD22/F.YR6r6PI4UfymRk6aHMllxjCrp8sz6Ku', '2026-12-04 10:17:03'),
(44, 'Thura Min Aung', 'thuraminaung@gmail.com', '09795787580', '$2y$12$LfvERyQdg4dlJfQDqQaire.7Sl88qV8CaBEROBFoI8I0D3IsxK1qe', '2026-12-04 10:17:03'),
(45, 'Htun Lin Aung', 'htunlinaung@gmail.com', '09775806961', '$2y$12$snlM41eLoyhKT7whk71zPeOo2ITgfwntR.9y6kPKkXs9XcGJ9qcOG', '2026-12-04 10:17:03'),
(46, 'Hnin Wai Aung', 'hninwaiaung@gmail.com', '09975826342', '$2y$12$IHXSl86KQLPTFBIxz0XMqOMCe9kOc2CtfWi7l6PlkZqaaMCQknJ/y', '2026-12-04 10:17:03'),
(47, 'Su Myat Hlaing', 'sumyathlaing@gmail.com', '09965845723', '$2y$12$rhfjFjR6sWRiW3GXGYlBf.ToVbZZP6HmfjUdOcC2iZQmWev0p1zmC', '2026-12-04 10:17:03'),
(48, 'May Thu Aung', 'maythuaung@gmail.com', '09425865104', '$2y$12$iNqMn7ghwfuKr/EUw.v.EeV1.tdxs8bELrdMgmd957bnNt1w4IWv.', '2026-12-04 10:17:03'),
(49, 'Khin Yadana Win', 'khinyadanawin@gmail.com', '09455884485', '$2y$12$lj6Z6HrGxPWb2g755Tn3v.HPrRxU0Gw3fVFuLN7eP3h5hDN0OcCP2', '2026-12-04 10:17:03'),
(50, 'Ei Mon Hlaing', 'eimonhlaing@gmail.com', '09255903866', '$2y$12$5oM2MYOP5pahLXoc6zINyOB2un6psTyy7/x3N4jJJdEhPtYrp0wxu', '2026-12-04 10:17:03'),
(51, 'Aye Chan Aung', 'ayechanaung@gmail.com', '09265923247', '$2y$12$OViN1nK0JVeMwtmhONmDB.NDbQySBkQo4pQfu.6aXZzbvLwnelY1u', '2026-12-04 10:17:03'),
(52, 'Nwe Ni Hlaing', 'nwenihlaing@gmail.com', '09695942628', '$2y$12$wzmCuH8uPfHFd1X/4rvcOeRuvjjC6eTQTDoBdUCuUF3ruqkd0yndu', '2026-12-04 10:17:03'),
(53, 'Phyu Sin Kyaw', 'phyusinkyaw@gmail.com', '09685962009', '$2y$12$Qzr5qMpN7/6RcDvko.K83.pkKViosgdDTw3HFvuQWHahyIkESxHB.', '2026-12-04 10:17:03'),
(54, 'Thandar Aung', 'thandaraung@gmail.com', '09795981390', '$2y$12$XTDPsNO9FjP8r10Gphs3huOIPrGg.FBTuf/dduzKFLuEAiY/uvl6q', '2026-12-04 10:17:03'),
(55, 'Htet Htet Linn', 'htethtetlinn@gmail.com', '09776000771', '$2y$12$CA0aP6POcE2quRmyBDPIC.MS3vYj/U08sh.CJKKy89ER.Ct4x9YOO', '2026-12-04 10:17:03'),
(56, 'Zin Mar Aung', 'zinmaraung@gmail.com', '09976020152', '$2y$12$Lt0txmgFtZRNRJozlEm2Qe9XYQ7tc4yhFgGAL.V1Ql72yN4GqESlm', '2026-12-04 10:17:03'),
(57, 'Yoon Wadi Aung', 'yoonwadiaung@gmail.com', '09966039533', '$2y$12$N0ZBoAwGGTjPL8z95xlf2OgGNFXkpoXa9YiwDzsHyf0KTQwdqDTmW', '2026-12-04 10:17:03'),
(58, 'Chaw Su Aung', 'chawsuaung@gmail.com', '09426058914', '$2y$12$H7msjACP9sdRGy3vlLTYCuTJpErN.P52Vc8tlHxFsxh2fdRqrlxq2', '2026-12-04 10:17:03'),
(59, 'May Myat Noe', 'maymyatnoe@gmail.com', '09456078295', '$2y$12$s4IlDQXPSXH3Njuiax0YYeSyBUT9UYO404YOju0sA9Ec50R2FNgvG', '2026-12-04 10:17:03'),
(60, 'Nang Kham Hlaing', 'nangkhamhlaing@gmail.com', '09256097676', '$2y$12$FTig6egzzqjyLMpncW6Us.KeHA7qaYJqh5PUytEIW0Ii2mR/1SdwW', '2026-12-04 10:17:03'),
(61, 'Poe Ei Hlaing', 'poeeihlaing@gmail.com', '09266117057', '$2y$12$dihBTE.GVhwCafGbwwkcMO5164v88Df.i4UuDO/lPsBJ5RpGxLV3S', '2026-12-04 10:17:03'),
(62, 'Shwe Sin Aung', 'shwesinaung@gmail.com', '09696136438', '$2y$12$m0pfBxYBBRWhnRXrtdtbhOcLvKOC0CS.0GIiuI6GZajS7EgB/8Qpq', '2026-12-04 10:17:03'),
(63, 'Kyi Phyu Aung', 'kyiphyuaung@gmail.com', '09686155819', '$2y$12$LyN4X1SeTXiEtxatpfTdQ.N9G5CO98cX28DwPHvwj9y33qUnWvrYa', '2026-12-04 10:17:03'),
(64, 'Hla Yamin Aung', 'hlayaminaung@gmail.com', '09796175200', '$2y$12$uLUrOP5JYw0ZAv13bnLmzOJ9rdZKh/3qycM2IaEMZ.RJytKBLJE/m', '2026-12-04 10:17:03'),
(65, 'Thiri Shwe Yee', 'thirishweyee@gmail.com', '09776194581', '$2y$12$UKzvRAe6q68qsH9bxt3l/OvWaBujz5wapvpagpD5NXpLjywR3eXWW', '2026-12-04 10:17:03');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `admins`
--
ALTER TABLE `admins`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `blogs`
--
ALTER TABLE `blogs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `fk_blogs_admin` (`author_id`);

--
-- Indexes for table `contacts`
--
ALTER TABLE `contacts`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `products`
--
ALTER TABLE `products`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `subscribers`
--
ALTER TABLE `subscribers`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `email` (`email`);

--
-- Indexes for table `team`
--
ALTER TABLE `team`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`name`),
  ADD UNIQUE KEY `email` (`email`),
  ADD UNIQUE KEY `phone` (`phone`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `admins`
--
ALTER TABLE `admins`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT for table `blogs`
--
ALTER TABLE `blogs`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `contacts`
--
ALTER TABLE `contacts`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=112;

--
-- AUTO_INCREMENT for table `products`
--
ALTER TABLE `products`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=46;

--
-- AUTO_INCREMENT for table `subscribers`
--
ALTER TABLE `subscribers`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=110;

--
-- AUTO_INCREMENT for table `team`
--
ALTER TABLE `team`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=68;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `blogs`
--
ALTER TABLE `blogs`
  ADD CONSTRAINT `fk_blogs_admin` FOREIGN KEY (`author_id`) REFERENCES `admins` (`id`) ON DELETE SET NULL;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
