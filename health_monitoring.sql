-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Mar 26, 2026 at 03:59 AM
-- Server version: 10.4.32-MariaDB
-- PHP Version: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `health_monitoring`
--

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `id` int(11) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(100) DEFAULT NULL,
  `entity_type` varchar(100) DEFAULT NULL,
  `entity_id` int(11) DEFAULT NULL,
  `old_value` text DEFAULT NULL,
  `new_value` text DEFAULT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--


-- --------------------------------------------------------

--
-- Table structure for table `building_blocks`
--

CREATE TABLE `building_blocks` (
  `id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `name` varchar(255) NOT NULL,
  `weight_percentage` decimal(5,2) DEFAULT NULL,
  `description` text DEFAULT NULL,
  `sort_order` int(11) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `building_blocks`
--

INSERT INTO `building_blocks` (`id`, `code`, `name`, `weight_percentage`, `description`, `sort_order`, `is_active`, `created_at`) VALUES
(1, 'BB_I', 'Leadership and Governance', 15.00, 'Administrative structure and organizational leadership', 1, 1, '2026-02-18 01:10:48'),
(2, 'BB_II', 'Regulation', 15.00, 'Quality of health services provided', 2, 1, '2026-02-18 01:10:48'),
(3, 'BB_III', 'Health Financing', 15.00, 'Financial management and resource allocation', 3, 1, '2026-02-18 01:10:48'),
(4, 'BB_IV', 'Human Resource for Health', 15.00, 'Personnel and workforce management', 4, 1, '2026-02-18 01:10:48'),
(5, 'BB_V', 'Health Service Delivery', 15.00, 'a\r\n', 5, 1, '2026-02-24 06:37:25'),
(6, 'BB_VI', 'Information Communication and Technology', 25.00, 'Information systems and technology infrastructure', 6, 1, '2026-02-18 01:10:48'),
(7, 'BB_VII', 'Special Indicator', 0.00, 'Additional performance indicators', 7, 1, '2026-02-18 01:10:48');

-- --------------------------------------------------------

--
-- Table structure for table `evaluations`
--

CREATE TABLE `evaluations` (
  `id` int(11) NOT NULL,
  `facility_id` int(11) NOT NULL,
  `evaluation_date` date NOT NULL,
  `evaluation_period` varchar(50) DEFAULT NULL,
  `status` enum('draft','in_progress','completed','approved') DEFAULT 'draft',
  `created_by` int(11) NOT NULL,
  `updated_by` int(11) DEFAULT NULL,
  `assessed_by` varchar(255) DEFAULT NULL,
  `assessed_signature` text DEFAULT NULL,
  `assessed_date` date DEFAULT NULL,
  `verified_by` varchar(255) DEFAULT NULL,
  `verified_signature` text DEFAULT NULL,
  `verified_date` date DEFAULT NULL,
  `approved_by` varchar(255) DEFAULT NULL,
  `approved_signature` text DEFAULT NULL,
  `approved_date` date DEFAULT NULL,
  `noted_by` varchar(255) DEFAULT NULL,
  `noted_signature` text DEFAULT NULL,
  `noted_date` date DEFAULT NULL,
  `conformed_by` varchar(255) DEFAULT NULL,
  `conformed_signature` text DEFAULT NULL,
  `conformed_date` date DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `assessed_esignature` blob DEFAULT NULL,
  `verified_esignature` blob DEFAULT NULL,
  `approved_esignature` blob DEFAULT NULL,
  `noted_esignature` blob DEFAULT NULL,
  `conformed_esignature` blob DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `evaluations`
--

INSERT INTO `evaluations` (`id`, `facility_id`, `evaluation_date`, `evaluation_period`, `status`, `created_by`, `updated_by`, `assessed_by`, `assessed_signature`, `assessed_date`, `verified_by`, `verified_signature`, `verified_date`, `approved_by`, `approved_signature`, `approved_date`, `noted_by`, `noted_signature`, `noted_date`, `conformed_by`, `conformed_signature`, `conformed_date`, `remarks`, `created_at`, `updated_at`, `assessed_esignature`, `verified_esignature`, `approved_esignature`, `noted_esignature`, `conformed_esignature`) VALUES
(18, 2, '2026-03-23', '2026-03', 'draft', 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-03-23 03:28:14', '2026-03-23 03:37:33', NULL, NULL, NULL, NULL, NULL),
(19, 1, '2026-03-23', '2026-03', 'draft', 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-03-23 03:32:29', '2026-03-23 03:32:29', NULL, NULL, NULL, NULL, NULL),
(20, 3, '2026-03-23', '2026-03', 'draft', 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-03-23 03:32:42', '2026-03-23 03:32:42', NULL, NULL, NULL, NULL, NULL),
(21, 2, '2026-03-23', '2026-03', 'draft', 1, 1, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2026-03-23 03:38:21', '2026-03-23 08:46:23', NULL, NULL, NULL, NULL, NULL),
(22, 2, '2026-03-23', '2026-03', 'draft', 1, 1, 'abc', '', NULL, NULL, '', NULL, NULL, '', NULL, NULL, '', NULL, NULL, '', NULL, NULL, '2026-03-23 04:00:42', '2026-03-24 01:14:02', 0x89504e470d0a1a0a0000000d4948445200000190000000640806000000a8cb66770000075e494441547801ecdb896edc36140550a7ffffcfad5f10ba84a2754489db29c24a23ee87866ec741fff9f20f0102040810f84040807c80a60b010204087c7d09103f05046a09989740e70202a4f303b47c020408d4121020b5e4cd4b800081ce053a0e90cee52d9f0001029d0b0890ce0fd0f2091020504b4080d492372f818e052c9d40080890505008102040e0b28000b94ca603010204088480000985b78bf90810203080800019e0106d81000102350404480d75731220504bc0bc05050448414c431120406026010132d369db2b0102040a0a08908298330c658f0408104802022449b812204080c025010172894b63020408d412686f5e01d2de995811010204ba1010205d1c9345122040a03d0101d2de9958d13302462540a0b08000290c6a38020408cc222040663969fb244080406181d30152785ec31120408040e70202a4f303b47c020408d4121020b5e4cd4be0b4808604da1410206d9e8b55112040a0790101d2fc115920010204da14982140da94b72a02f505fefd5ec25af97eec0f81630101726ca40581ab02f152bedae7cdf6b1be285b73eed56df5f17c42010132e1a1dbf2a302e9e59bae8f4e7671f0585394a36ebf8e1a9caed77068010132f4f1da1c811f81657044486c959f4e6e08ec0908903d1d7504c610580b8f317666175505044855fea3c9d513b82d203c6e131a604b40806cc9784ea0ac40bcc853293bf2f668315f5e1bbfb2ca3fbb27704b4080dce2d3f9438178b12dcb874375d12df69a2f74f939af2b711fe347c9c7121eb9c6897b4d8e0504c8b19116ef082c5f78efccfafc2c6fed2be64925df55044794fc997b02450404481146837c28e0c5f6215cd66d2d34a23a6ca3c4bd42e0110101f208ab41bf103c2d20389e1636fea180003924d280c0c702f1924f9d4b7e1bc8c78df163ec54e2b342e0150101f20ab34908fc25b00c81bf1a6c3cc8fb098d0da4c91fbfb67d01f21ab58908dc165886c7ed010d40e08e8000b9a3a72f81f70484c77bd6663a2920404e4269368f40833b151e0d1e8a257d7d09103f053505f217e3d13aa2edd97234d6567d1a7fabbec6f358539af757ba7125d082800069e114aca1b440bc74a37c3a6ef48d72d4ff4c9b1823bdf8d3359e1d95183b4a6a77a56feae34ae05181f201f2e8720d3ea840bc1ca39cd95eb4db2acbfef90b785977e6f35eff5417d754d6c68cb5e6cf979ff3bab85f1beba84ff45308bc2e20405e279f7ec278415e45f8a4cf9939f271f3fb337dd7dadc1923fa46c9c78de088923f734fa0190101d2cc5134b99078a1952ecb8d3efd82dc5b7fac25d5c77d94e57a527dba469b2b25f5cbafa9ffdab354f7c9551f02af0a089057b94db622102fd195c73f8ff2fae5cbfda7d19f9ba3fa3fcd5c0810282120404a288e3b46e917728c1765299687c4b2eeeae718ff4c591b37faad3dcf9fc55aa3e4cff6fa45dd5e598e93b7cdebdc13684e40806447e2765520bdd0562b2f3c8c71f69ac74b3995bd76a5ea623dcb92c6de7a9eeaaf5cd39eb6ae69ac9833ddbb12e842408074714c4d2c325e70774a139b787011b9cdd569a2efd53eda13a82e2040aa1f8105ac08e4ffb5be52ddfca308842ba5f90d3dbf4033f42820407a3c356b6e41200222d691ae71af10984a40804c75dccd6c365ebacb922f6e59973ee76d6adec77a62fe748d7b85c0740202648c23b70b020408bc2e20405e273761e702be75747e80965f4e408094b334120102330a4cbc670132f1e1db3a010204ee0808903b7afa1220406062010132f1e1b7b1f5dfab88ffefe3f7cdf7bffc1dc337823f047a1010203d9c9235122040a0410101d2e0a14cb624df3e263b70db6d47e0ee4a04c85d41fd09102030a9800099f4e01bd9b66f1f8d1c846510f84440807ca2a64f09819ec223fe623f95fff7ee8ec0e4020264f21f800adb8fe08892a68e1773ba772540a0230101d2d1610db0d43c38623bc2231414029d0a540c904ec52cbb9480f02825691c029504044825f8c9a7151e93ff00d8fe180202648c73ec6117cb5f5ff5b0e661d76863044a080890128ac6204080c084020264c243afb0e5fcdb875f5f5538005312784240807ca2aacf1501e171454b5b021d0908908e0eabc3a50a8f0e0fcd92099c15102067a5b4bb2a203cae8a697f46409b86040448438731e852fc9dc7a0076b5b0404889f812704f26f1f4f8c6f4c02041a1010200d1cc29b4b78612ee1f102b22908b42020405a3885fed61021b155f2ddf8f555aee19ec060020264b0037d613b111c47d3447044396aa79ec04402e36d55808c77a64fefe828188eea9f5e9ff1091078494080bc043dd83411125b65b0adda0e01025b0202644bc6f3d604ac870081c604044863076239040810e8454080f47252d6498000815a021bf30a900d188f09102040605f4080ecfba825408000810d0101b201e331817202462230a6800019f35ced8a0001028f0b0890c7894d4080008131057a089031e5ed8a0001029d0b0890ce0fd0f2091020504b4080d492372f811e04ac91c08e8000d9c1514580000102db020264db460d01020408ec0808901d9cfb5546204080c0b8020264dcb3b5330204083c2a20401ee535380102b504ccfbbcc07f000000ffffae3ebbd2000000064944415403007dfaa6c98d8184520000000049454e44ae426082, NULL, NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `facilities`
--

CREATE TABLE `facilities` (
  `id` int(11) NOT NULL,
  `name` varchar(255) NOT NULL,
  `facility_type` varchar(100) DEFAULT NULL,
  `province` varchar(100) DEFAULT NULL,
  `municipality` varchar(100) DEFAULT NULL,
  `address` text DEFAULT NULL,
  `contact_person` varchar(255) DEFAULT NULL,
  `contact_email` varchar(255) DEFAULT NULL,
  `contact_phone` varchar(20) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `creator` int(11) DEFAULT NULL,
  `editor` int(11) DEFAULT NULL,
  `color_legend` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `facilities`
--

INSERT INTO `facilities` (`id`, `name`, `facility_type`, `province`, `municipality`, `address`, `contact_person`, `contact_email`, `contact_phone`, `is_active`, `created_at`, `updated_at`, `creator`, `editor`, `color_legend`) VALUES
(1, 'Leyte Provincial Hospital', 'Provincial Hospital', 'Leyte', 'Tacloban', 'Magnolia St, Tacloban City', 'Dr. Pedro Lopez', 'info@leyte-provincial.local', '(053) 321-1234', 1, '2026-02-18 02:22:15', '2026-03-23 02:14:07', 1, 1, '#004cff'),
(2, 'Ormoc City Health Center', 'City Health Center', 'Leyte', 'Ormoc', 'Health St, Ormoc City', 'Dr. Rosa Martinez', 'info@ormoc-health.local', '(053) 231-5678', 1, '2026-02-18 02:22:15', '2026-03-23 02:14:23', 1, 1, '#ff0000'),
(3, 'Baybay Communal Health Center', 'Communal Health Center', 'Leyte', 'Baybay', 'Main St, Baybay', 'Nurse Maria Reyes', 'health@baybay-chc.local', '(053) 451-9876', 1, '2026-02-18 02:22:15', '2026-03-26 02:50:23', 1, 1, '#71fe78'),
(15, 'hospital', 'Provincial Hospital', 'Leyte', 'Tacloban City/Palo', 'Pawing, Palo, Leyte', 'info@leyte-provincial.locall', 'info@leyte-provincial.locall', NULL, 1, '2026-03-26 02:58:57', '2026-03-26 02:58:57', 1, NULL, '#fff700');

-- --------------------------------------------------------

--
-- Table structure for table `key_performance_indicators`
--

CREATE TABLE `key_performance_indicators` (
  `id` int(11) NOT NULL,
  `strategic_objective_id` int(11) NOT NULL,
  `code` varchar(100) NOT NULL,
  `indicator_name` varchar(500) NOT NULL,
  `description` text DEFAULT NULL,
  `data_type` enum('numeric','percentage','text') DEFAULT 'numeric',
  `target_value` varchar(100) DEFAULT NULL,
  `means_of_verification` varchar(500) DEFAULT NULL,
  `sort_order` int(11) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `key_performance_indicators`
--

INSERT INTO `key_performance_indicators` (`id`, `strategic_objective_id`, `code`, `indicator_name`, `description`, `data_type`, `target_value`, `means_of_verification`, `sort_order`, `is_active`, `created_at`) VALUES
(11, 17, 'KPI_I_1_1', 'The presence and Functionality of the Facility Organizational Structure', 'The presence and Functionality of the Facility Organizational Structure', 'text', '1. Appropriate display of a standard Organizational chart.', 'Appropriate display of a standard Organizational chart of the office; Display of per section/deparment organizational charts.', 1, 1, '2026-02-27 04:59:14'),
(12, 17, 'KPI_I_1_2', 'The presence and Functionality of the Facility Organizational Structure', 'The presence and Functionality of the Facility Organizational Structure', 'text', '2. Appropriate display of the vision, mission and core values of the office', 'Mission and Vision with core values displayed appropriately.', 2, 1, '2026-02-27 04:59:14'),
(13, 17, 'KPI_I_1_3', 'The presence and Functionality of the Facility Organizational Structure', 'The presence and Functionality of the Facility Organizational Structure', 'text', '3.Outline and/or policy on how roles and activities are directed within the organization in achievin', 'Policy Guidelines, Office memos, Office orders, that outlines policies on how activities are directed in achieving the goals of the organizations', 3, 1, '2026-02-27 04:59:14'),
(14, 18, 'KPI_I_2_1', 'An active and operational Management Committee', 'An active and operational Management Committee', 'text', 'Regular meetings are conducted at least once a week or as necessary.', 'Office Order Memo on the creation and composition of the Facility MANCOM by the City/Municipal Health Officer.', 1, 1, '2026-02-27 04:59:14'),
(15, 18, 'KPI_I_2_2', 'An active and operational Management Committee', 'An active and operational Management Committee', 'text', 'Regular meetings are conducted at least once a week or as necessary.', 'Updated Record Logbooks of the Minutes and attendance of the meeting.', 2, 1, '2026-02-27 04:59:14'),
(16, 18, 'KPI_I_2_3', 'An active and operational Management Committee', 'An active and operational Management Committee', 'text', 'Regular meetings are conducted at least once a week or as necessary.', 'Complied Copies of resolutions or reports if any, duly approved by the committee with the timely submission of the same when required.', 3, 1, '2026-02-27 04:59:14'),
(17, 18, 'KPI_I_2_4', 'An effective and operational Office Management Sub-committee – Grievance Committee', 'An effective and operational Office Management Sub-committee – Grievance Committee', 'text', 'Regular meetings are conducted according to request.', 'a. Office orders issued by the C/MHO on the creation of various sub-committee and the composition of its members and its functions.', 4, 1, '2026-02-27 04:59:14'),
(18, 18, 'KPI_I_2_5', 'An effective and operational Office Management Sub-committee – Grievance Committee', 'An effective and operational Office Management Sub-committee – Grievance Committee', 'text', 'Regular meetings are conducted according to request.', 'b. Updated Record Logbooks of the minutes and attendance of the meetings.', 5, 1, '2026-02-27 04:59:14'),
(19, 18, 'KPI_I_2_6', 'An effective and operational Office Management Sub-committee – Grievance Committee', 'An effective and operational Office Management Sub-committee – Grievance Committee', 'text', 'Regular meetings are conducted according to request.', 'c. Complied copies of resolutions or reports and the timely submissions of the same when required.', 6, 1, '2026-02-27 04:59:14'),
(20, 19, 'KPI_I_3_1', 'Online submission of LIPH/AOP 2026-2028 as specified', 'Online submission of LIPH/AOP 2026-2028 as specified', 'text', 'LIPH/AOP 2026-2028 is crafted, completed, and submitted as required.', 'LIPH/AOP 2026-2028 is crafted per stage of planning and development as specified by PHO, CHD and the timely submission of the same as required.', 1, 1, '2026-02-27 04:59:14'),
(21, 36, 'KPI_I_6_1', 'Special Health Fund (SHF)', 'Special Health Fund (SHF)', 'text', '', 'Subsidiary ledger for SHF in their Trust Fund as Certified by the LGU Accountant.', 2, 1, '2026-02-27 04:59:14'),
(22, 34, 'KPI_I_4_1', 'Health Facility Development Plan', 'Health Facility Development Plan', 'text', '', 'LHB Resolution And Endorsing to the SB for Adoption of the Health Facility Developments', 1, 1, '2026-02-27 04:59:14'),
(23, 35, 'KPI_I_5_1', 'Local Health Board', 'Local Health Board', 'text', 'All LGUs have 3/3 LHB Components', 'With presence of 3/3 LHB Components. (1) EO on LHB Organization. (2) Received copy of LHB resolution to the Sanggunian or the Local Development Council proposing the annual health budget. (3) Received copy of at least 4 LHB resolutions per year to the Sanggunian on matters pertaining to health. (4) Minutes of the meeting.', 1, 1, '2026-02-27 04:59:14'),
(24, 35, 'KPI_I_5_2', 'Functional Local AIDS Council', 'Functional Local AIDS Council', 'text', 'All LGUs have complied with the 3/3 components', 'Complied with 3/3 components: (1) For creation of Council – Local Policy (Executive Order/Ordinance) issued by LGU on creation of LACs with multi-sectoral composition and corresponding functions, as harmonized with RA 11186. (2) For Budget – Local Investment Plan for Health (LIPH)/Annual Investment Plan (AOP). (3) For HIV-related programs/activities and projects implementation – LGU Annual Activity Report through DILG submitted to PNAC Secretariat (pursuant to Section 5.1 of IRR of RA 11186).', 2, 1, '2026-02-27 04:59:14'),
(25, 35, 'KPI_I_5_3', 'Local Government Units with institutionalized Disaster Risk Reduction and Management in Health (DRRM-H) System', 'Local Government Units with institutionalized Disaster Risk Reduction and Management in Health (DRRM-H) System', 'text', 'All LGUs have 4/4 DRRM-H Components', 'With presence of 4 DRRM-H Components: (1) Approved, updated, disseminated and tested Disaster Risk Reduction and Management in Health (DRRM-H) Plan. (2) Organized and trained Health Emergency Response Team on minimum required trainings: Basic Life Support (BLS), Standard First Aid (SFA). (3) Available and accessible within 24 hours post impact of emergency or disaster essential health emergency commodities e.g. medicines such as anti-infectives, analgesics, antipyretics, fluids/electrolytes, res', 3, 1, '2026-02-27 04:59:14'),
(26, 35, 'KPI_I_5_4', 'Organized Epidemiology and Surveillance Unit (ESU)', 'Organized Epidemiology and Surveillance Unit (ESU)', 'text', 'All LGUs have 11/11 components', '(1) Narrative Report with Baseline or Situational Analysis. (2) EO/Ordinance for the Creation of ESU. (3) EO or Office Order for DSO Designation. (4) Organizational Chart. (5) List of ESU Staff and Training Certificates. (6) Signed Health Board Resolution. (7) Photos of the ESU designated tables and chairs. (8) List of ESU Equipment and Supplies. (9) Ordinance/WFP/LIPH/AOP with Budget for Surveillance. (10) FHSIS Reports. (11) Weekly Notifiable Disease Report forms, CIFS, ESR, IMRAD.', 4, 1, '2026-02-27 04:59:14'),
(27, 35, 'KPI_I_5_5', 'Health promotion policies and programs implemented', 'Health promotion policies and programs implemented', 'text', 'Identified health promotion policies and programs implemented 9/9', '(1) Maternal and Child Nutrition. (2) Community nutrition (Barangay/Local Nutrition Prog). (3) Mandatory Infant and Children Health Immunization. (4) Tobacco and vape use prevention. (5) Restricted access of minors to alcoholic beverages. (6) Hygiene and sanitation. (7) Mental health. (8) Violence and Injury prevention (prevention interpersonal violence, prevention of fireworks-related injuries, and road-safety promotions). (9) Empowerment mechanisms for Barangay Health Workers.', 5, 1, '2026-02-27 04:59:14'),
(28, 35, 'KPI_I_5_6', 'Localized Mental Health Program', 'Localized Mental Health Program', 'text', 'Complied with 9/9 components', '(1) Presence of Local Ordinance/EO or similar regulation. (2) A coordinated body (e.g., through Local Health Boards or Regional Council or a Mental Health Working Group as applicable). (3) Complementary personnel – composed of one (1) MHO and (1) nurse or allied health professional preferably a plantilla position. (4) Complementary personnel serving as MH service providers trained on MHGap, MHPSS, SBIRT, CBDR among other DOH-prescribed MH training. (5) Promotion and awareness campaign plans usin', 1, 1, '2026-02-27 04:59:14'),
(29, 20, 'KPI_II_1_1', 'Primary care Facility License to Operate', NULL, 'text', 'Certified PCF Accredited', 'Certificate License to Operate by DOH', 1, 1, '2026-02-27 05:52:16'),
(30, 20, 'KPI_II_1_2', 'Birthing Clinic', NULL, 'text', NULL, 'License to Operate Issued by DOH', 2, 1, '2026-02-27 05:52:16'),
(31, 20, 'KPI_II_1_3', 'Ambulance DoH Licensed', NULL, 'text', 'DOH Certified', 'Certificate of Registration', 3, 1, '2026-02-27 05:52:16'),
(32, 20, 'KPI_II_1_4', 'PhilHealth Yakap/Konsulta Accreditation', NULL, 'text', 'PhilHealth Accredited', 'PhilHealth Certificate of accreditation', 4, 1, '2026-02-27 05:52:16'),
(33, 21, 'KPI_II_2_1', 'percent of health facilities with paperless record and regularly summit data', NULL, 'text', 'DOH Certified', 'DOH Accredited EMR', 1, 1, '2026-02-27 05:52:16'),
(34, 22, 'KPI_II_3_1', 'eLMIS Functionality', NULL, 'text', '', 'Generated eLMIS Report (timely and complete)', 1, 1, '2026-02-27 05:52:16'),
(35, 22, 'KPI_II_3_2', 'TB-DOTS', NULL, 'text', '', 'TB DOTS Certificate', 2, 1, '2026-02-27 05:52:16'),
(36, 22, 'KPI_II_3_3', 'Animal Bite Treatment Clinic', NULL, 'text', 'ABTC Certificated', 'Registered or Certificate of Animal Bite Treatment Clinic', 3, 1, '2026-02-27 05:52:16'),
(37, 22, 'KPI_II_3_4', 'CPG Guidelines', NULL, 'text', '(N/A)', 'LHB Resolution For Application', 4, 1, '2026-02-27 05:52:16'),
(38, 23, 'KPI_II_4_1', 'Telemedicine', NULL, 'text', 'Baseline', 'Logbook, Screenshots of prescription using digital app or mobile phone', 1, 1, '2026-02-27 05:52:16'),
(95, 24, 'KPI_III_1_1', 'PhilHealth Yakap/Konsulta Accreditation', NULL, 'text', '100% PhilHealth Reimbursement', 'PhilHealth Reimbursement (1) vouchers of successful claims as to how many enrolled, per quarterly report (2) issue of SAP 1 (3) list of registered to YAKAP and Konsulta', 1, 1, '2026-02-27 06:18:23'),
(96, 25, 'KPI_III_2_1', 'MAIFIP', NULL, 'text', '100% Utilized', 'Fund Utilization', 1, 1, '2026-02-27 06:18:57'),
(97, 26, 'KPI_III_3_1', 'Percent of Filipinos registered to a Primary Care Provider', NULL, 'text', '90% of the total population', 'PhilHealth Yakap/Konsulta Provider enrolled', 1, 1, '2026-02-27 06:19:29'),
(109, 26, 'KPI_III_3_3', 'Maternal and Child Care Package', NULL, 'text', '100%', 'PhilHealth Reimbursement (1) vouchers of successful claims as to how many enrolled, per quarterly report (2) issue of SAP 1', 3, 1, '2026-02-27 06:20:49'),
(110, 26, 'KPI_III_3_4', 'Animal Bite Treatment', NULL, 'text', '100%', 'PhilHealth Reimbursement (1) vouchers of successful claims as to how many enrolled, per quarterly report (2) issue of SAP 1', 4, 1, '2026-02-27 06:20:49'),
(111, 26, 'KPI_III_3_5', 'Gamot', NULL, 'text', '100%', 'PhilHealth Reimbursement (1) vouchers of successful claims as to how many enrolled, per quarterly report (2) issue of SAP 1', 5, 1, '2026-02-27 06:20:49'),
(112, 26, 'KPI_III_3_6', 'TB-DOTS', NULL, 'text', '100%', 'PhilHealth Reimbursement (1) vouchers of successful claims as to how many enrolled, per quarterly report (2) issue of SAP 1', 6, 1, '2026-02-27 06:21:04'),
(113, 26, 'KPI_III_3_7', 'Family Planning Claim', NULL, 'text', '100%', 'PhilHealth Reimbursement (1) vouchers of successful claims as to how many enrolled, per quarterly report (2) issue of SAP 1', 7, 1, '2026-02-27 06:21:04'),
(114, 26, 'KPI_III_3_8', 'Mental Health', NULL, 'text', '100%', 'PhilHealth Reimbursement (1) vouchers of successful claims as to how many enrolled, per quarterly report (2) issue of SAP 1', 8, 1, '2026-02-27 06:21:04'),
(115, 26, 'KPI_III_3_9', 'Nutrition', NULL, 'text', '100%', 'PhilHealth Reimbursement (1) vouchers of successful claims as to how many enrolled, per quarterly report (2) issue of SAP 1', 9, 1, '2026-02-27 06:21:24'),
(116, 26, 'KPI_III_3_10', 'Oral Health Care Package', NULL, 'text', '100%', 'PhilHealth Reimbursement (1) vouchers of successful claims as to how many enrolled, per quarterly report (2) issue of SAP 1', 10, 1, '2026-02-27 06:21:24'),
(117, 26, 'KPI_III_3_11', 'Eye care Package', NULL, 'text', 'Baseline', 'PhilHealth Reimbursement (1) vouchers of successful claims as to how many enrolled, per quarterly report (2) issue of SAP 1', 11, 1, '2026-02-27 06:21:24'),
(120, 26, 'KPI_III_3_12', 'HIV Package', NULL, 'text', 'Baseline', 'PhilHealth Reimbursement (1) vouchers of successful claims as to how many enrolled, per quarterly report (2) issue of SAP 1', 12, 1, '2026-02-27 06:22:27'),
(121, 26, 'KPI_III_3_13', 'Emergency Care Package', NULL, 'text', 'Baseline', 'PhilHealth Reimbursement (1) vouchers of successful claims as to how many enrolled, per quarterly report (2) issue of SAP 1', 13, 1, '2026-02-27 06:22:27'),
(122, 29, 'KPI_IV_1_1', 'Provision of FULL hazard pay, subsistence, and laundry allowances to permanent public health workers (Physician, Public Health Nurse & Midwife) in accordance with RA 7305 (Magna Carta of Public Health Workers).', NULL, 'text', 'An LGU must have provided all the three incentives (hazard pay, subsistence, and laundry allowance) ', 'The salary of the Physician, Public Health Nurse & Midwife complied with the Salary Standardization Law, and benefits are fully given to ALL the permanent LGU-hired health workers: 1. Hazard Allowance 2. Laundry Allowance 3. Subsistence Allowance.', 1, 1, '2026-02-27 06:44:37'),
(123, 29, 'KPI_IV_1_2', 'National Health Work Registry (NWHR) Report.', NULL, 'text', '100%', 'Generated from the NWHR and Signed NHWR', 2, 1, '2026-02-27 06:44:37'),
(124, 29, 'KPI_IV_1_3', 'List of DOH-PRC Certified primary care health workers in public primary care facilities.', NULL, 'text', '100%', 'List of DOH-PRC Certified primary care health workers in public primary care facilities.', 3, 1, '2026-02-27 06:44:37'),
(125, 30, 'KPI_IV_2_1', 'as to the National Objective for Health 2026-2028.', NULL, 'text', 'MD = 1:20,000', 'LGU Hired and DOH Hired.', 1, 1, '2026-02-27 06:44:37'),
(126, 37, 'KPI_V_1_1', 'Demand Satisfied with Modern Family Planning (mFP) Methods.', NULL, 'text', '62%', 'FHSIS Report ( TCL and Q1 Reports)', 1, 1, '2026-02-27 07:24:45'),
(127, 37, 'KPI_V_1_2', 'Women who delivered and provided with at least 8 or more prenatal check-ups', '', 'text', '95%', 'FHSIS Report ( TCL and Q1 Reports)', 2, 1, '2026-02-27 07:24:45'),
(128, 37, 'KPI_V_1_3', 'Postpartum women together with their newborn who completed at least 4 postnatal care', '', 'text', '95%', 'FHSIS Report ( TCL and Q1 Reports)', 3, 1, '2026-02-27 07:24:45'),
(129, 37, 'KPI_V_1_4', 'Fully Immunized Child (FIC)', '', 'text', '95%', 'FHSIS Report ( TCL, M1 and Q1 Reports)', 4, 1, '2026-02-27 07:24:45'),
(130, 37, 'KPI_V_1_5', 'Prevalence of stunting among children under five years of age', '', 'text', '13.5%', 'OPT Plus Report (MNAO)', 5, 1, '2026-02-27 07:24:45'),
(131, 37, 'KPI_V_1_7', 'Elderlies who are risk-assessed using the Philippine Package of Essential NCD Interventions (PHILPEN) Protocol', '', 'text', '40%', 'FHSIS Report ( TCL, M1 and Q1 Reports)', 7, 1, '2026-02-27 07:24:45'),
(132, 37, 'KPI_V_1_9', 'Mass Drug Administration for the Schistosomiasis Control and Prevention Program', '', 'text', '85%', 'FHSIS Report ( TCL and Q1 Reports)', 9, 1, '2026-02-27 07:24:45'),
(133, 37, 'KPI_V_1_10', 'TB case Notification Rate all forms', '', 'text', '>10% from the previous year accomplished or has achieved the national target', 'Integrated Tuberculosis Information System (ITIS)', 10, 1, '2026-02-27 07:24:45'),
(134, 37, 'KPI_V_1_11', 'TB Treatment Success Rate - all forms', '', 'text', 'equal or greater than 90%', 'Integrated Tuberculosis Information System (ITIS)', 11, 1, '2026-02-27 07:24:45'),
(135, 37, 'KPI_V_1_13', 'Households using Safely Managed Drinking-Water Services', '', 'text', '82.41%', 'FHSIS Report - Rural Sanitation Inspector Verified and Signed', 13, 1, '2026-02-27 07:24:45'),
(136, 37, 'KPI_V_1_14', 'Households using Safely Managed Sanitation Services', '', 'text', '83.05%', 'FHSIS Report - Rural Sanitation Inspector Verified and Signed', 14, 1, '2026-02-27 07:24:45'),
(137, 37, 'KPI_V_1_15', 'National Voluntary Blood Services Program (NVBSP)', '', 'text', '1%', 'NVBSP Accomplishment Report Singed and Submitted to PHO', 15, 1, '2026-02-27 07:24:45'),
(138, 37, 'KPI_V_1_16', 'Rabies Control and Prevention Program', '', 'text', '100%', 'FHSIS Report (Registry or Morbidity and Q1 Reports)', 16, 1, '2026-02-27 07:24:45'),
(139, 37, 'KPI_V_1_17', 'Newborn Screening Services Program', '', 'text', '100%', 'NBS Quarterly Report Signed and Submitted to PHO', 17, 1, '2026-02-27 07:24:45'),
(140, 38, 'KPI_V_2_1', 'Referral System', NULL, 'text', '100%', 'Health Facility referral logbook Monthly Reports', 1, 1, '2026-02-27 07:25:59'),
(141, 38, 'KPI_V_2_2', 'Field Health Services Information System', NULL, 'text', '100%', 'Submitted Reports to PHO via Email or Hard Copy on the 5th Day of the following month (Accurate, Completeness and Timeliness)', 2, 1, '2026-02-27 07:25:59'),
(142, 39, 'KPI_VI_1_1', 'QMeR system installed and operational', NULL, 'text', 'System installed and accessible in RHU', 'System demonstration, workstation inspection', 1, 1, '2026-02-27 07:31:15'),
(143, 40, 'KPI_VI_2_1', 'Patient consultations encoded in QMeR', NULL, 'text', 'Minimum 50 consultations encoded per month (or PHO standard)', 'System dashboard report, consultation records', 1, 1, '2026-02-27 07:31:15'),
(144, 8, 'KPI_VII_1_1', 'Private and Public Birthing Clinic Supportive Supervision and Visit (SSV)', NULL, 'text', '100% ILHZ Coverage (for baseline)', 'SSV conducted by the BeMONC Team and with Quarterly Reports of Deliveries (See Monitoring Tool)', 1, 1, '2026-02-27 07:32:13'),
(145, 26, 'KPI_III_3_2', 'Percent of Filipinos registered to a Primary Care Provider first patient encounter', NULL, 'text', '10% of the total projected population', 'PhilHealth Yakap/Konsulta Provider enrolled ', 2, 1, '2026-03-13 05:08:24'),
(146, 30, 'KPI_IV_2_2', 'as to the National Objective for Health 2026-2028.', NULL, 'text', 'Nurse = 1:10,000 ', 'LGU Hired and DOH Hired.', 2, 1, '2026-02-27 06:44:37'),
(147, 30, 'KPI_IV_2_3', 'as to the National Objective for Health 2026-2028.', NULL, 'text', 'Med Tech = 1:50,000 ', 'LGU Hired and DOH Hired.', 3, 1, '2026-02-27 06:44:37'),
(148, 30, 'KPI_IV_2_4', 'as to the National Objective for Health 2026-2028.', NULL, 'text', 'Midwife = 1: 5,000 ', 'LGU Hired and DOH Hired.', 4, 1, '2026-02-27 06:44:37'),
(149, 30, 'KPI_IV_2_5', 'as to the National Objective for Health 2026-2028.', NULL, 'text', 'Dentist = 1:50,000', 'LGU Hired and DOH Hired.', 5, 1, '2026-02-27 06:44:37'),
(150, 30, 'KPI_IV_2_6', 'as to the National Objective for Health 2026-2028.', NULL, 'text', 'RSI = 1:20,000', 'LGU Hired and DOH Hired.', 6, 1, '2026-02-27 06:44:37'),
(151, 30, 'KPI_IV_2_7', 'as to the National Objective for Health 2026-2028.', NULL, 'text', 'BHW = 1:20 HH', 'LGU Hired and DOH Hired.', 7, 1, '2026-02-27 06:44:37'),
(152, 37, 'KPI_V_1_12', 'Tuberculosis Preventive Treatment', NULL, 'text', '>75% of TB contacts eligible for TPT', 'Integrated Tubeculosis Information System (ITIS)', 12, 1, '2026-03-13 05:37:12'),
(153, 37, 'KPI_V_1_6', 'Adults who are risk-assessed using the Philippine Package of Essential NCD Interventions (PHILPEN) Protocol', '', 'text', '40%', 'FHSIS Report ( TCL, M1 and Q1 Reports)', 6, 1, '2026-02-27 07:24:45'),
(154, 37, 'KPI_V_1_8', 'Individuals Screened for eye ailment/s', '', 'text', 'Baseline', 'Target Client List for Eye Ailment/Screening ; Q1 Report signed', 8, 1, '2026-02-27 07:24:45'),
(155, 41, 'KPI_VI_3_1', 'QRef system utilized for referrals', NULL, 'text', 'Minimum 5 referrals encoded within evaluation period', 'QRef system report, referral records', 1, 1, '2026-02-27 07:31:15'),
(156, 42, 'KPI_VI_4_1', 'RHU personnel trained in QMeR system', NULL, 'text', 'At least 1 to 3 trained staff', 'Certificate of Training, training attendance sheet', 1, 1, '2026-02-27 07:31:15'),
(157, 43, 'KPI_VI_5_1', 'RHU personnel trained in QRef system', NULL, 'text', 'At least 1 to 3 trained staff', 'Certificate of Training, training documentation', 1, 1, '2026-02-27 07:31:15'),
(158, 44, 'KPI_VI_6_1', 'QMeR used during patient consultation', NULL, 'text', 'Majority of consultations encoded', 'Observation during visit, system logs', 1, 1, '2026-02-27 07:31:15'),
(159, 45, 'KPI_VI_7_1', 'Patient records contain complete basic information', NULL, 'text', '100% completeness of patient records', 'Random patient record validation (Patient chart sample)', 1, 1, '2026-02-27 07:31:15'),
(160, 46, 'KPI_VI_8_1', 'RHU has functional computer for QMeR', NULL, 'text', 'At least 1 dedicated workstation', 'Physical inspection (reports and inventory)', 1, 1, '2026-02-27 07:31:15'),
(161, 47, 'KPI_VI_9_1', 'Internet connection available for Quick Referral system use ', NULL, 'text', 'Stable internet connection', 'Connection test / observation (proof of connection)', 1, 1, '2026-02-27 07:31:15'),
(162, 48, 'KPI_VI_10_1', 'RHU recognized as active user of system', NULL, 'text', 'Facility certified by PGO_SPS and PHO', 'Certificate of System Utilization', 1, 1, '2026-02-27 07:31:15');

-- --------------------------------------------------------

--
-- Table structure for table `scores`
--

CREATE TABLE `scores` (
  `id` int(11) NOT NULL,
  `evaluation_id` int(11) NOT NULL,
  `key_performance_indicator_id` int(11) NOT NULL,
  `score_value` decimal(10,2) DEFAULT NULL,
  `percentage_value` decimal(5,2) DEFAULT NULL,
  `remarks` varchar(500) DEFAULT NULL,
  `last_edited_by` int(11) DEFAULT NULL,
  `last_edited_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;


CREATE TABLE `sessions` (
  `id` int(11) NOT NULL,
  `user_id` int(11) NOT NULL,
  `session_token` varchar(255) NOT NULL,
  `ip_address` varchar(45) DEFAULT NULL,
  `user_agent` text DEFAULT NULL,
  `expires_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp(),
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Table structure for table `strategic_objectives`
--

CREATE TABLE `strategic_objectives` (
  `id` int(11) NOT NULL,
  `building_block_id` int(11) NOT NULL,
  `code` varchar(50) NOT NULL,
  `name` text NOT NULL,
  `description` text DEFAULT NULL,
  `sort_order` int(11) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `strategic_objectives`
--

INSERT INTO `strategic_objectives` (`id`, `building_block_id`, `code`, `name`, `description`, `sort_order`, `is_active`, `created_at`) VALUES
(8, 7, 'SO_VII_1', '', '', 1, 1, '2026-02-18 01:10:48'),
(17, 1, 'SO_I_1', 'Organizational Structure of the Facility', 'Ensure functional management structure', 1, 1, '2026-02-27 04:59:14'),
(18, 1, 'SO_I_2', 'A Functional Management Committee', 'Active and operational management committee', 2, 1, '2026-02-27 04:59:14'),
(19, 1, 'SO_I_3', 'Compliance to the submission of LIPH/AOP 2025-2028', 'Governance requirements and related compliance items', 3, 1, '2026-02-27 04:59:14'),
(20, 2, 'SO_II_1', '', NULL, 1, 1, '2026-02-27 05:44:39'),
(21, 2, 'SO_II_2', 'Leverage digital health and technology for efficient service delivery', NULL, 2, 1, '2026-02-27 05:44:39'),
(22, 2, 'SO_II_3', '', NULL, 3, 1, '2026-02-27 05:44:39'),
(23, 2, 'SO_II_4', 'Percent of Filipinos registered to a Primary Care Provider', NULL, 4, 1, '2026-02-27 05:44:39'),
(24, 3, 'SO_III_1', 'Percent of Filipinos registered to a Primary Care Provider', NULL, 1, 1, '2026-02-27 05:59:34'),
(25, 3, 'SO_III_2', '', NULL, 2, 1, '2026-02-27 05:59:34'),
(26, 3, 'SO_III_3', 'Mainstream and Strengthen the primary health care approach. Ensuring that every Filipino has access to comprehensive health experiencing Financial hardship', NULL, 3, 1, '2026-02-27 05:59:34'),
(27, 3, 'SO_III_4', '', NULL, 4, 1, '2026-02-27 05:59:34'),
(29, 4, 'SO_IV_1', 'Ensure an adequate, competent, and committed health workforce by providing fair compensation, decent work conditions, and opportunities for career development.', NULL, 1, 1, '2026-02-27 06:38:29'),
(30, 4, 'SO_IV_2', 'Human Resource for Health Ratio', NULL, 2, 1, '2026-02-27 06:38:29'),
(34, 1, 'SO_I_4', '', NULL, 4, 1, '2026-02-27 07:06:34'),
(35, 1, 'SO_I_5', 'The presence of institutionalized and functional Units.', NULL, 5, 1, '2026-02-27 07:06:34'),
(36, 1, 'SO_I_6', '', NULL, 6, 1, '2026-02-27 07:06:34'),
(37, 5, 'SO_V_1', 'Ensure the provision of high-quality, safe, and people-centered services, which include access to affordable medicines, across the lifestages.', NULL, 1, 1, '2026-02-27 07:14:49'),
(38, 5, 'SO_V_2', 'Leverage digital health and technology for efficient and accessible health service delivery.', NULL, 2, 1, '2026-02-27 07:14:49'),
(39, 6, 'SO_VI_1', 'Ensure availability of digital health systems in RHU', NULL, 1, 1, '2026-02-27 07:30:06'),
(40, 6, 'SO_VI_2', 'Strengthen electronic patient record utilization', NULL, 2, 1, '2026-02-27 07:30:06'),
(41, 6, 'SO_VI_3', 'Improve patient referral coordination', NULL, 3, 1, '2026-02-27 07:30:06'),
(42, 6, 'SO_VI_4', 'Strengthen digital health capability of RHU staff', NULL, 4, 1, '2026-02-27 07:30:06'),
(43, 6, 'SO_VI_5', 'Strengthen referral system capability', NULL, 5, 1, '2026-02-27 07:30:06'),
(44, 6, 'SO_VI_6', 'Promote consistent use of electronic health records', NULL, 6, 1, '2026-02-27 07:30:06'),
(45, 6, 'SO_VI_7', 'Ensure completeness and quality of patient data', NULL, 7, 1, '2026-02-27 07:30:06'),
(46, 6, 'SO_VI_8', 'Ensure ICT infrastructure support', NULL, 8, 1, '2026-02-27 07:30:06'),
(47, 6, 'SO_VI_9', 'Support system connectivity', NULL, 9, 1, '2026-02-27 07:30:06'),
(48, 6, 'SO_VI_10', 'Institutionalize QMeR utilization', NULL, 10, 1, '2026-02-27 07:30:06');

-- --------------------------------------------------------

--
-- Table structure for table `users`
--

CREATE TABLE `users` (
  `id` int(11) NOT NULL,
  `username` varchar(255) NOT NULL,
  `email` varchar(255) NOT NULL,
  `password_hash` varchar(255) NOT NULL,
  `full_name` varchar(255) NOT NULL,
  `role` enum('viewer','input','admin') DEFAULT 'viewer',
  `facility_name` varchar(255) DEFAULT NULL,
  `department` varchar(255) DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_at` timestamp NOT NULL DEFAULT current_timestamp(),
  `updated_at` timestamp NOT NULL DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Dumping data for table `users`
--

INSERT INTO `users` (`id`, `username`, `email`, `password_hash`, `full_name`, `role`, `facility_name`, `department`, `is_active`, `created_at`, `updated_at`) VALUES
(1, 'admin', 'admin@health-monitoring.local', '$2y$10$dqtbQC8ug93aUQXCkqY2Zer1UmRI5IN581Cu2v7kV4dbJMDzS/CGm', 'Dr. Maria Santos', 'admin', 'Provincial Health Office', NULL, 1, '2026-02-18 02:22:15', '2026-02-18 02:22:15'),
(2, 'input', 'input@health-monitoring.local', '$2y$10$xzXopV3qySasVo2zllixtuk3QEd0FqkhQ3APdIZWTRaR1MOeEBg1u', 'Juan Dela Cruz', 'input', 'Leyte Provincial Hospital', NULL, 1, '2026-02-18 02:22:15', '2026-02-18 02:22:15'),
(3, 'viewer', 'viewer@health-monitoring.local', '$2y$10$zDAE/JGqesFHgtweUdinFOS3sqVY.iAne3lHTYqx5g9wqe7r2uIQm', 'Anna Garcia', 'viewer', 'Ormoc City Health Center', NULL, 1, '2026-02-18 02:22:15', '2026-02-18 02:22:15'),
(10, 'niezagolez', 'niezangolez@gmail.com', '$2y$10$beUeI2ocZ9rzENOm8EJ9WuuPQG9/Aw2PedUygo0VKRIOgqPiBlAEW', 'niezan golez', 'viewer', 'Ormoc City Health Center', NULL, 1, '2026-03-05 02:19:06', '2026-03-05 02:19:06');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_user` (`user_id`),
  ADD KEY `idx_created_at` (`created_at`),
  ADD KEY `idx_entity` (`entity_type`,`entity_id`);

--
-- Indexes for table `building_blocks`
--
ALTER TABLE `building_blocks`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `idx_code` (`code`),
  ADD KEY `idx_sort` (`sort_order`);

--
-- Indexes for table `evaluations`
--
ALTER TABLE `evaluations`
  ADD PRIMARY KEY (`id`),
  ADD KEY `created_by` (`created_by`),
  ADD KEY `updated_by` (`updated_by`),
  ADD KEY `idx_facility` (`facility_id`),
  ADD KEY `idx_status` (`status`),
  ADD KEY `idx_evaluation_date` (`evaluation_date`);

--
-- Indexes for table `facilities`
--
ALTER TABLE `facilities`
  ADD PRIMARY KEY (`id`),
  ADD KEY `idx_name` (`name`),
  ADD KEY `idx_province` (`province`),
  ADD KEY `fk_facilities_creator` (`creator`),
  ADD KEY `fk_facilities_editor` (`editor`);

--
-- Indexes for table `key_performance_indicators`
--
ALTER TABLE `key_performance_indicators`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `idx_strategic` (`strategic_objective_id`),
  ADD KEY `idx_code` (`code`);

--
-- Indexes for table `scores`
--
ALTER TABLE `scores`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `unique_evaluation_kpi` (`evaluation_id`,`key_performance_indicator_id`),
  ADD KEY `last_edited_by` (`last_edited_by`),
  ADD KEY `idx_evaluation` (`evaluation_id`),
  ADD KEY `idx_kpi` (`key_performance_indicator_id`);

--
-- Indexes for table `sessions`
--
ALTER TABLE `sessions`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `session_token` (`session_token`),
  ADD KEY `user_id` (`user_id`),
  ADD KEY `idx_token` (`session_token`),
  ADD KEY `idx_expires` (`expires_at`);

--
-- Indexes for table `strategic_objectives`
--
ALTER TABLE `strategic_objectives`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `code` (`code`),
  ADD KEY `idx_building_block` (`building_block_id`),
  ADD KEY `idx_code` (`code`);

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `username` (`username`),
  ADD UNIQUE KEY `email` (`email`),
  ADD KEY `idx_email` (`email`),
  ADD KEY `idx_role` (`role`),
  ADD KEY `idx_facility` (`facility_name`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=131;

--
-- AUTO_INCREMENT for table `building_blocks`
--
ALTER TABLE `building_blocks`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `evaluations`
--
ALTER TABLE `evaluations`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=23;

--
-- AUTO_INCREMENT for table `facilities`
--
ALTER TABLE `facilities`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- AUTO_INCREMENT for table `key_performance_indicators`
--
ALTER TABLE `key_performance_indicators`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=163;

--
-- AUTO_INCREMENT for table `scores`
--
ALTER TABLE `scores`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=835;

--
-- AUTO_INCREMENT for table `sessions`
--
ALTER TABLE `sessions`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `strategic_objectives`
--
ALTER TABLE `strategic_objectives`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=49;

--
-- AUTO_INCREMENT for table `users`
--
ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=11;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD CONSTRAINT `audit_logs_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE SET NULL;

--
-- Constraints for table `evaluations`
--
ALTER TABLE `evaluations`
  ADD CONSTRAINT `evaluations_ibfk_1` FOREIGN KEY (`facility_id`) REFERENCES `facilities` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `evaluations_ibfk_2` FOREIGN KEY (`created_by`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `evaluations_ibfk_3` FOREIGN KEY (`updated_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `facilities`
--
ALTER TABLE `facilities`
  ADD CONSTRAINT `fk_facilities_creator` FOREIGN KEY (`creator`) REFERENCES `users` (`id`),
  ADD CONSTRAINT `fk_facilities_editor` FOREIGN KEY (`editor`) REFERENCES `users` (`id`);

--
-- Constraints for table `key_performance_indicators`
--
ALTER TABLE `key_performance_indicators`
  ADD CONSTRAINT `key_performance_indicators_ibfk_1` FOREIGN KEY (`strategic_objective_id`) REFERENCES `strategic_objectives` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Constraints for table `scores`
--
ALTER TABLE `scores`
  ADD CONSTRAINT `scores_ibfk_1` FOREIGN KEY (`evaluation_id`) REFERENCES `evaluations` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `scores_ibfk_2` FOREIGN KEY (`key_performance_indicator_id`) REFERENCES `key_performance_indicators` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `scores_ibfk_3` FOREIGN KEY (`last_edited_by`) REFERENCES `users` (`id`);

--
-- Constraints for table `sessions`
--
ALTER TABLE `sessions`
  ADD CONSTRAINT `sessions_ibfk_1` FOREIGN KEY (`user_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Constraints for table `strategic_objectives`
--
ALTER TABLE `strategic_objectives`
  ADD CONSTRAINT `strategic_objectives_ibfk_1` FOREIGN KEY (`building_block_id`) REFERENCES `building_blocks` (`id`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
