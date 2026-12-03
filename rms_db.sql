-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Dec 03, 2026 at 02:08 PM
-- Server version: 10.4.24-MariaDB
-- PHP Version: 7.4.29

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `rms_db`
--

-- --------------------------------------------------------

--
-- Table structure for table `allocation_decisions`
--

CREATE TABLE `allocation_decisions` (
  `allocation_decision_id` int(11) NOT NULL,
  `matching_result_id` int(11) DEFAULT NULL,
  `requirement_id` int(11) DEFAULT NULL,
  `allocation_id` int(11) DEFAULT NULL,
  `decision` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `decision_reason` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `decision_maker` int(11) DEFAULT NULL,
  `decision_date` datetime DEFAULT current_timestamp(),
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `allocation_decisions`
--

INSERT INTO `allocation_decisions` (`allocation_decision_id`, `matching_result_id`, `requirement_id`, `allocation_id`, `decision`, `decision_reason`, `decision_maker`, `decision_date`, `created_at`) VALUES
(1, 2, 1, 1, 'SELECTED', 'Best immediate fit with availability from Nov 2026.', 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(2, 6, 2, 2, 'SELECTED', 'Expert Angular profile.', 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(3, 8, 3, 3, 'SELECTED', 'Allocated 50% to keep capacity for other analytics work.', 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(4, 5, 1, NULL, 'REJECTED', 'Below required proficiency on mandatory skills.', 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(5, 10, 5, 4, 'SELECTED', 'approved...', 1, '2026-11-12 17:19:45', '2026-11-12 17:19:45');

-- --------------------------------------------------------

--
-- Table structure for table `app_users`
--

CREATE TABLE `app_users` (
  `user_id` int(11) NOT NULL,
  `username` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `full_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `password_hash` varchar(255) COLLATE utf8mb4_unicode_ci NOT NULL,
  `role` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `app_users`
--

INSERT INTO `app_users` (`user_id`, `username`, `full_name`, `email`, `password_hash`, `role`, `is_active`, `created_at`) VALUES
(1, 'supAdmin', 'System Administrator', 'admin@rms.local', '$2a$10$0kUZlbyojdrJDtiSdTUive8eykyWELsopbKX.07atTOafHpFYraM2', 'ADMIN', 1, '2026-11-12 17:18:15');

-- --------------------------------------------------------

--
-- Table structure for table `audit_logs`
--

CREATE TABLE `audit_logs` (
  `audit_log_id` bigint(20) NOT NULL,
  `user_id` int(11) DEFAULT NULL,
  `action` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `entity_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `affected_record_id` bigint(20) DEFAULT NULL,
  `old_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`old_values`)),
  `new_values` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`new_values`)),
  `action_timestamp` datetime DEFAULT current_timestamp(),
  `source_ip` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `remarks` text COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `audit_logs`
--

INSERT INTO `audit_logs` (`audit_log_id`, `user_id`, `action`, `entity_name`, `affected_record_id`, `old_values`, `new_values`, `action_timestamp`, `source_ip`, `remarks`) VALUES
(1, 1, 'CREATE', 'ProjectRequirement', 1, NULL, '{\"requirementCode\":\"REQ-001\",\"status\":\"OPEN\"}', '2026-11-12 17:18:15', '127.0.0.1', 'Requirement created (seed data)'),
(2, 1, 'CREATE', 'EmployeeAllocation', 1, NULL, '{\"employeeId\":20,\"requirementId\":1,\"allocationPercentage\":100}', '2026-11-12 17:18:15', '127.0.0.1', 'Allocation confirmed (seed data)'),
(3, 1, 'UPDATE', 'LearningRecommendation', 1, '{\"reviewStatus\":\"PENDING\"}', '{\"reviewStatus\":\"APPROVED\"}', '2026-11-12 17:18:15', '127.0.0.1', 'Recommendation approved (seed data)'),
(4, 1, 'REQUIREMENT_CREATED', 'project_requirements', 5, NULL, '{\"project_id\":2,\"requirement_code\":\"PRJ-002\",\"role_name\":\"Healthcare Analytics Platform\",\"joining_date\":\"2026-11-12\",\"required_skills\":1}', '2026-11-12 17:18:53', '127.0.0.1', NULL),
(5, 1, 'MATCHING_RUN_STARTED', 'matching_runs', 4, NULL, '{\"mode\":\"async\"}', '2026-11-12 17:18:53', '127.0.0.1', NULL),
(6, 1, 'MATCHING_RUN_COMPLETED', 'matching_runs', 4, NULL, '{\"result_count\":5,\"candidate_pool_size\":7,\"ai_status\":\"FAILED\"}', '2026-11-12 17:19:05', '127.0.0.1', 'AI service unavailable (HTTP 503), scored by rules only'),
(7, 1, 'RECOMMENDATION_CHANGED', 'matching_results', 10, '{\"recommendation_status\":\"REVIEW_REQUIRED\"}', '{\"recommendation_status\":\"RECOMMENDED\"}', '2026-11-12 17:19:27', '127.0.0.1', NULL),
(8, 1, 'DECISION_MADE', 'allocation_decisions', 5, NULL, '{\"matching_result_id\":10,\"requirement_id\":5,\"decision\":\"SELECTED\",\"decision_reason\":\"approved...\"}', '2026-11-12 17:19:45', '127.0.0.1', NULL),
(9, 1, 'ALLOCATION_CONFIRMED', 'employee_allocations', 4, NULL, '{\"employee_id\":1,\"requirement_id\":5,\"allocation_percentage\":75,\"start_date\":\"2026-11-12\",\"decision_id\":5}', '2026-11-12 17:20:02', '127.0.0.1', NULL),
(10, 1, 'AVAILABILITY_SYNCED', 'resource_availability', 22, '{\"availability_id\":1,\"availability_status\":\"BENCH\",\"available_capacity_percentage\":100.00,\"available_from\":\"2026-11-01\"}', '{\"employee_id\":1,\"availability_status\":\"PARTIALLY_AVAILABLE\",\"available_capacity_percentage\":25.00,\"available_from\":\"2026-11-01\",\"booked_percentage\":75,\"base_capacity_percentage\":100.00}', '2026-11-12 17:20:02', '127.0.0.1', 'Allocation #4 confirmed'),
(11, NULL, 'AVAILABILITY_SYNCED', 'resource_availability', 23, '{\"availability_id\":6,\"availability_status\":\"BENCH\",\"available_capacity_percentage\":100.00,\"available_from\":\"2026-11-01\"}', '{\"employee_id\":6,\"availability_status\":\"ALLOCATED\",\"available_capacity_percentage\":0.00,\"available_from\":\"2027-09-16\",\"booked_percentage\":100.00,\"base_capacity_percentage\":100.00}', '2026-11-12 17:26:09', NULL, 'Allocation status sync'),
(12, NULL, 'AVAILABILITY_SYNCED', 'resource_availability', 24, '{\"availability_id\":12,\"availability_status\":\"BENCH\",\"available_capacity_percentage\":100.00,\"available_from\":\"2026-11-01\"}', '{\"employee_id\":12,\"availability_status\":\"PARTIALLY_AVAILABLE\",\"available_capacity_percentage\":50.00,\"available_from\":\"2026-11-01\",\"booked_percentage\":50.00,\"base_capacity_percentage\":100.00}', '2026-11-12 17:26:09', NULL, 'Allocation status sync'),
(13, 1, 'LEARNING_RECOMMENDATIONS_GENERATED', 'matching_results', 7, NULL, '{\"created\":1}', '2026-11-13 13:06:42', '127.0.0.1', NULL),
(14, 1, 'REQUIREMENT_CREATED', 'project_requirements', 6, NULL, '{\"project_id\":4,\"requirement_code\":\"PRJ-004\",\"role_name\":\"Bhubaneswar Smart City\",\"joining_date\":\"2026-11-16\",\"required_skills\":1}', '2026-11-16 11:48:32', '127.0.0.1', NULL),
(15, 1, 'MATCHING_RUN_STARTED', 'matching_runs', 5, NULL, '{\"mode\":\"async\"}', '2026-11-16 11:48:32', '127.0.0.1', NULL),
(16, 1, 'MATCHING_RUN_COMPLETED', 'matching_runs', 5, NULL, '{\"result_count\":5,\"candidate_pool_size\":8,\"ai_status\":\"FAILED\"}', '2026-11-16 11:50:07', '127.0.0.1', 'AI request timed out, scored by rules only');

-- --------------------------------------------------------

--
-- Table structure for table `departments`
--

CREATE TABLE `departments` (
  `department_id` int(11) NOT NULL,
  `department_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `departments`
--

INSERT INTO `departments` (`department_id`, `department_name`, `is_active`) VALUES
(1, 'Engineering', 1),
(2, 'Quality Assurance', 1),
(3, 'Data & Analytics', 1),
(4, 'DevOps & Cloud', 1),
(5, 'UI/UX Design', 1);

-- --------------------------------------------------------

--
-- Table structure for table `designations`
--

CREATE TABLE `designations` (
  `designation_id` bigint(20) NOT NULL,
  `designation_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `designations`
--

INSERT INTO `designations` (`designation_id`, `designation_name`) VALUES
(1, 'Software Engineer'),
(2, 'Senior Software Engineer'),
(3, 'Tech Lead'),
(4, 'QA Engineer'),
(5, 'Data Engineer'),
(6, 'DevOps Engineer'),
(7, 'UI/UX Designer'),
(8, 'Project Manager');

-- --------------------------------------------------------

--
-- Table structure for table `employees`
--

CREATE TABLE `employees` (
  `employee_id` int(11) NOT NULL,
  `employee_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `employee_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `email` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `phone` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `total_experience_years` double DEFAULT NULL,
  `designation_id` bigint(20) DEFAULT NULL,
  `department_id` int(11) DEFAULT NULL,
  `location_id` int(11) DEFAULT NULL,
  `date_of_joining` datetime(6) DEFAULT NULL,
  `employment_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `source_system` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `erp_employee_id` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `erp_last_synced_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employees`
--

INSERT INTO `employees` (`employee_id`, `employee_code`, `employee_name`, `email`, `phone`, `total_experience_years`, `designation_id`, `department_id`, `location_id`, `date_of_joining`, `employment_status`, `source_system`, `erp_employee_id`, `erp_last_synced_at`, `created_at`, `updated_at`) VALUES
(1, 'EMP001', 'Aarav Mohanty', 'aarav.mohanty@example.com', '9800000001', 6, 2, 1, 1, '2020-06-15 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1001', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(2, 'EMP002', 'Priya Nayak', 'priya.nayak@example.com', '9800000002', 9.5, 3, 1, 2, '2017-03-01 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1002', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(3, 'EMP003', 'Rohan Das', 'rohan.das@example.com', '9800000003', 2.5, 1, 1, 1, '2024-01-08 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1003', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(4, 'EMP004', 'Sneha Patra', 'sneha.patra@example.com', '9800000004', 5, 2, 1, 3, '2021-07-19 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1004', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(5, 'EMP005', 'Vikram Singh', 'vikram.singh@example.com', '9800000005', 3, 1, 1, 4, '2023-02-13 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1005', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(6, 'EMP006', 'Ananya Rao', 'ananya.rao@example.com', '9800000006', 4.5, 2, 1, 2, '2022-04-25 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1006', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(7, 'EMP007', 'Kiran Kumar', 'kiran.kumar@example.com', '9800000007', 2, 1, 1, 5, '2024-08-05 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1007', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(8, 'EMP008', 'Meera Joshi', 'meera.joshi@example.com', '9800000008', 3.5, 4, 2, 3, '2022-11-14 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1008', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(9, 'EMP009', 'Sanjay Behera', 'sanjay.behera@example.com', '9800000009', 5, 4, 2, 1, '2021-05-10 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1009', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(10, 'EMP010', 'Neha Verma', 'neha.verma@example.com', '9800000010', 1.5, 4, 2, 2, '2025-03-17 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1010', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(11, 'EMP011', 'Arjun Reddy', 'arjun.reddy@example.com', '9800000011', 4, 5, 3, 4, '2022-09-05 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1011', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(12, 'EMP012', 'Divya Menon', 'divya.menon@example.com', '9800000012', 6.5, 5, 3, 2, '2019-12-02 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1012', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(13, 'EMP013', 'Karthik Iyer', 'karthik.iyer@example.com', '9800000013', 2.5, 5, 3, 5, '2024-05-20 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1013', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(14, 'EMP014', 'Suresh Pradhan', 'suresh.pradhan@example.com', '9800000014', 7, 6, 4, 1, '2018-10-22 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1014', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(15, 'EMP015', 'Lakshmi Narayan', 'lakshmi.narayan@example.com', '9800000015', 3.5, 6, 4, 4, '2023-01-09 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1015', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(16, 'EMP016', 'Rahul Sharma', 'rahul.sharma@example.com', '9800000016', 5.5, 6, 4, 3, '2021-02-01 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1016', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(17, 'EMP017', 'Pooja Mishra', 'pooja.mishra@example.com', '9800000017', 4, 7, 5, 2, '2022-08-29 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1017', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(18, 'EMP018', 'Aditya Kulkarni', 'aditya.kulkarni@example.com', '9800000018', 2.5, 7, 5, 3, '2024-06-03 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1018', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(19, 'EMP019', 'Swati Dash', 'swati.dash@example.com', '9800000019', 11, 8, 1, 1, '2015-04-06 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1019', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(20, 'EMP020', 'Manish Gupta', 'manish.gupta@example.com', '9800000020', 6, 2, 1, 5, '2020-09-14 00:00:00.000000', 'ACTIVE', 'HRMS', 'ERP1020', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15');

-- --------------------------------------------------------

--
-- Table structure for table `employee_allocations`
--

CREATE TABLE `employee_allocations` (
  `allocation_id` int(11) NOT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `requirement_id` int(11) DEFAULT NULL,
  `allocation_percentage` decimal(38,2) DEFAULT NULL,
  `allocation_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'PLANNED',
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employee_allocations`
--

INSERT INTO `employee_allocations` (`allocation_id`, `employee_id`, `requirement_id`, `allocation_percentage`, `allocation_status`, `start_date`, `end_date`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 20, 1, '100.00', 'ACTIVE', '2026-11-01', '2027-03-31', 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(2, 6, 2, '100.00', 'PLANNED', '2026-12-15', '2027-09-15', 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(3, 12, 3, '50.00', 'PLANNED', '2026-12-01', '2027-06-30', 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(4, 1, 5, '75.00', 'ACTIVE', '2026-11-12', NULL, 1, '2026-11-12 17:20:02', '2026-11-12 17:20:02');

-- --------------------------------------------------------

--
-- Table structure for table `employee_skills`
--

CREATE TABLE `employee_skills` (
  `employee_skill_id` int(11) NOT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `skill_id` int(11) DEFAULT NULL,
  `is_active` int(11) DEFAULT 1,
  `skill_priority` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `proficiency_level` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `experience_months` int(11) DEFAULT NULL,
  `validation_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `information_source` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `last_skill_updated_at` datetime DEFAULT current_timestamp(),
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `employee_skills`
--

INSERT INTO `employee_skills` (`employee_skill_id`, `employee_id`, `skill_id`, `is_active`, `skill_priority`, `proficiency_level`, `experience_months`, `validation_status`, `information_source`, `last_skill_updated_at`, `created_at`, `updated_at`) VALUES
(1, 1, 1, 1, 'PRIMARY', '5', 72, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(2, 1, 2, 1, 'PRIMARY', '4', 60, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(3, 1, 4, 1, 'SECONDARY', '4', 60, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(4, 1, 3, 1, 'SECONDARY', '4', 48, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(5, 2, 1, 1, 'PRIMARY', '5', 114, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(6, 2, 2, 1, 'PRIMARY', '5', 96, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(7, 2, 19, 1, 'PRIMARY', '5', 84, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(8, 2, 11, 1, 'SECONDARY', '3', 36, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(9, 2, 18, 1, 'SECONDARY', '5', 90, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(10, 3, 1, 1, 'PRIMARY', '3', 30, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(11, 3, 2, 1, 'PRIMARY', '3', 24, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(12, 3, 4, 1, 'SECONDARY', '3', 24, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(13, 3, 20, 1, 'SECONDARY', '3', 30, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(14, 4, 1, 1, 'PRIMARY', '4', 60, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(15, 4, 2, 1, 'PRIMARY', '4', 48, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(16, 4, 3, 1, 'SECONDARY', '4', 40, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(17, 4, 18, 1, 'SECONDARY', '4', 48, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(18, 4, 9, 1, 'SECONDARY', '3', 24, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(19, 5, 1, 1, 'PRIMARY', '3', 36, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(20, 5, 2, 1, 'PRIMARY', '3', 30, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(21, 5, 19, 1, 'SECONDARY', '2', 12, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(22, 5, 4, 1, 'SECONDARY', '3', 30, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(23, 6, 5, 1, 'PRIMARY', '5', 54, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(24, 6, 7, 1, 'PRIMARY', '5', 54, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(25, 6, 18, 1, 'SECONDARY', '3', 30, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(26, 6, 20, 1, 'SECONDARY', '4', 54, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(27, 7, 6, 1, 'PRIMARY', '4', 24, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(28, 7, 7, 1, 'PRIMARY', '3', 20, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(29, 7, 5, 1, 'SECONDARY', '2', 8, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(30, 8, 13, 1, 'PRIMARY', '4', 42, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(31, 8, 14, 1, 'PRIMARY', '3', 30, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(32, 8, 1, 1, 'SECONDARY', '3', 24, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(33, 8, 8, 1, 'SECONDARY', '2', 12, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(34, 9, 13, 1, 'PRIMARY', '5', 60, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(35, 9, 14, 1, 'PRIMARY', '4', 48, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(36, 9, 1, 1, 'SECONDARY', '3', 36, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(37, 9, 12, 1, 'SECONDARY', '3', 24, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(38, 10, 13, 1, 'PRIMARY', '3', 18, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(39, 10, 14, 1, 'SECONDARY', '2', 12, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(40, 10, 8, 1, 'SECONDARY', '2', 10, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(41, 11, 8, 1, 'PRIMARY', '4', 48, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(42, 11, 15, 1, 'PRIMARY', '4', 36, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(43, 11, 4, 1, 'SECONDARY', '4', 48, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(44, 11, 11, 1, 'SECONDARY', '3', 24, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(45, 12, 8, 1, 'PRIMARY', '5', 78, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(46, 12, 15, 1, 'PRIMARY', '5', 66, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(47, 12, 16, 1, 'SECONDARY', '4', 48, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(48, 12, 4, 1, 'SECONDARY', '4', 60, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(49, 13, 8, 1, 'PRIMARY', '3', 30, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(50, 13, 16, 1, 'SECONDARY', '3', 24, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(51, 13, 4, 1, 'SECONDARY', '3', 24, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(52, 14, 9, 1, 'PRIMARY', '5', 84, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(53, 14, 10, 1, 'PRIMARY', '5', 72, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(54, 14, 11, 1, 'PRIMARY', '5', 72, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(55, 14, 12, 1, 'SECONDARY', '4', 60, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(56, 14, 20, 1, 'SECONDARY', '5', 84, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(57, 15, 9, 1, 'PRIMARY', '4', 42, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(58, 15, 10, 1, 'SECONDARY', '3', 24, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(59, 15, 11, 1, 'SECONDARY', '3', 30, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(60, 15, 12, 1, 'SECONDARY', '3', 30, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(61, 16, 9, 1, 'PRIMARY', '4', 60, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(62, 16, 10, 1, 'PRIMARY', '4', 48, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(63, 16, 11, 1, 'PRIMARY', '4', 48, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(64, 16, 12, 1, 'SECONDARY', '4', 54, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(65, 17, 17, 1, 'PRIMARY', '5', 48, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(66, 17, 6, 1, 'SECONDARY', '2', 12, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(67, 18, 17, 1, 'PRIMARY', '4', 30, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(68, 18, 5, 1, 'SECONDARY', '2', 6, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(69, 19, 20, 1, 'PRIMARY', '4', 100, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(70, 19, 1, 1, 'SECONDARY', '3', 36, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(71, 19, 19, 1, 'SECONDARY', '3', 36, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(72, 20, 1, 1, 'PRIMARY', '5', 72, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(73, 20, 2, 1, 'PRIMARY', '5', 66, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(74, 20, 19, 1, 'PRIMARY', '4', 48, 'VALIDATED', 'HR_SYSTEM', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(75, 20, 9, 1, 'SECONDARY', '3', 24, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(76, 20, 10, 1, 'SECONDARY', '2', 12, 'SELF_DECLARED', 'SELF', '2026-11-12 17:18:15', '2026-11-12 17:18:15', '2026-11-12 17:18:15');

-- --------------------------------------------------------

--
-- Table structure for table `learning_recommendations`
--

CREATE TABLE `learning_recommendations` (
  `learning_recommendation_id` int(11) NOT NULL,
  `matching_result_id` int(11) DEFAULT NULL,
  `skill_id` int(11) DEFAULT NULL,
  `current_proficiency` int(11) DEFAULT NULL,
  `target_proficiency` int(11) DEFAULT NULL,
  `skill_gap_description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `learning_action` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `learning_resource` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `resource_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'COURSE',
  `review_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'PENDING',
  `reviewed_by` int(11) DEFAULT NULL,
  `reviewed_at` datetime DEFAULT NULL,
  `review_comments` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `skill_gap_id` int(11) DEFAULT NULL,
  `learning_resource_id` int(11) DEFAULT NULL,
  `recommendation_source` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'AI_GENERATED',
  `ai_model_version` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `priority` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'MEDIUM',
  `sequence_order` int(11) DEFAULT 1,
  `estimated_hours` decimal(38,2) DEFAULT NULL,
  `estimated_weeks` int(11) DEFAULT NULL,
  `validation_method` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'KNOWLEDGE_ASSESSMENT',
  `started_at` datetime DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `learning_recommendations`
--

INSERT INTO `learning_recommendations` (`learning_recommendation_id`, `matching_result_id`, `skill_id`, `current_proficiency`, `target_proficiency`, `skill_gap_description`, `learning_action`, `learning_resource`, `resource_type`, `review_status`, `reviewed_by`, `reviewed_at`, `review_comments`, `skill_gap_id`, `learning_resource_id`, `recommendation_source`, `ai_model_version`, `priority`, `sequence_order`, `estimated_hours`, `estimated_weeks`, `validation_method`, `started_at`, `completed_at`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 5, 1, 3, 4, 'Java is one level below the mandatory requirement.', 'Complete advanced Java course and a practical assignment', 'Advanced Java Programming', 'COURSE', 'APPROVED', 1, '2026-11-12 17:18:15', 'Approved.', 1, 1, 'LK_REPOSITORY', NULL, 'HIGH', 1, '30.00', 6, 'KNOWLEDGE_ASSESSMENT', NULL, NULL, 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(2, 5, 2, 3, 4, 'Spring Boot is one level below the mandatory requirement.', 'Complete Spring Boot in Depth', 'Spring Boot in Depth', 'COURSE', 'PENDING', NULL, NULL, NULL, 2, 2, 'LK_REPOSITORY', NULL, 'HIGH', 2, '24.00', 5, 'KNOWLEDGE_ASSESSMENT', NULL, NULL, 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(3, 4, 19, NULL, 3, 'No microservices exposure.', 'Take the microservices architecture course', 'Microservices Architecture', 'COURSE', 'PENDING', NULL, NULL, NULL, 5, 4, 'LK_REPOSITORY', NULL, 'MEDIUM', 1, '28.00', 6, 'PRACTICAL_ASSIGNMENT', NULL, NULL, 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(4, 7, 5, 2, 4, 'Has level 2 in Angular, needs level 4', 'Complete the approved L&K learning resource: Angular Complete Guide', 'https://lnd.example.com/courses/angular', 'COURSE', 'PENDING', NULL, NULL, NULL, 6, 5, 'LK_REPOSITORY', NULL, 'CRITICAL', 1, '36.00', 8, 'PRACTICAL_ASSIGNMENT', NULL, NULL, 1, '2026-11-13 13:06:42', '2026-11-13 13:06:42'),
(5, 15, 21, NULL, 3, 'Missing mandatory skill PHP (needs level 3)', 'Learn PHP up to level 3 through a course followed by a small practical task.', NULL, 'COURSE', 'PENDING', NULL, NULL, NULL, 7, NULL, 'RULE_BASED', NULL, 'CRITICAL', 1, NULL, NULL, 'KNOWLEDGE_ASSESSMENT', NULL, NULL, 1, '2026-11-16 11:50:07', '2026-11-16 11:50:07'),
(6, 16, 21, NULL, 3, 'Missing mandatory skill PHP (needs level 3)', 'Learn PHP up to level 3 through a course followed by a small practical task.', NULL, 'COURSE', 'PENDING', NULL, NULL, NULL, 8, NULL, 'RULE_BASED', NULL, 'CRITICAL', 1, NULL, NULL, 'KNOWLEDGE_ASSESSMENT', NULL, NULL, 1, '2026-11-16 11:50:07', '2026-11-16 11:50:07'),
(7, 17, 21, NULL, 3, 'Missing mandatory skill PHP (needs level 3)', 'Learn PHP up to level 3 through a course followed by a small practical task.', NULL, 'COURSE', 'PENDING', NULL, NULL, NULL, 9, NULL, 'RULE_BASED', NULL, 'CRITICAL', 1, NULL, NULL, 'KNOWLEDGE_ASSESSMENT', NULL, NULL, 1, '2026-11-16 11:50:07', '2026-11-16 11:50:07'),
(8, 18, 21, NULL, 3, 'Missing mandatory skill PHP (needs level 3)', 'Learn PHP up to level 3 through a course followed by a small practical task.', NULL, 'COURSE', 'PENDING', NULL, NULL, NULL, 10, NULL, 'RULE_BASED', NULL, 'CRITICAL', 1, NULL, NULL, 'KNOWLEDGE_ASSESSMENT', NULL, NULL, 1, '2026-11-16 11:50:07', '2026-11-16 11:50:07'),
(9, 19, 21, NULL, 3, 'Missing mandatory skill PHP (needs level 3)', 'Learn PHP up to level 3 through a course followed by a small practical task.', NULL, 'COURSE', 'PENDING', NULL, NULL, NULL, 11, NULL, 'RULE_BASED', NULL, 'CRITICAL', 1, NULL, NULL, 'KNOWLEDGE_ASSESSMENT', NULL, NULL, 1, '2026-11-16 11:50:07', '2026-11-16 11:50:07');

-- --------------------------------------------------------

--
-- Table structure for table `learning_resources`
--

CREATE TABLE `learning_resources` (
  `learning_resource_id` int(11) NOT NULL,
  `skill_id` int(11) DEFAULT NULL,
  `resource_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `resource_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'COURSE',
  `provider` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `resource_url` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `resource_description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `from_proficiency` int(11) DEFAULT 1,
  `to_proficiency` int(11) DEFAULT NULL,
  `estimated_hours` decimal(38,2) DEFAULT NULL,
  `validation_method` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'KNOWLEDGE_ASSESSMENT',
  `is_approved` tinyint(1) DEFAULT 0,
  `approved_by` int(11) DEFAULT NULL,
  `approved_at` datetime DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `learning_resources`
--

INSERT INTO `learning_resources` (`learning_resource_id`, `skill_id`, `resource_title`, `resource_type`, `provider`, `resource_url`, `resource_description`, `from_proficiency`, `to_proficiency`, `estimated_hours`, `validation_method`, `is_approved`, `approved_by`, `approved_at`, `is_active`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 1, 'Advanced Java Programming', 'COURSE', 'Internal L&K', 'https://lnd.example.com/courses/java-advanced', 'Concurrency, streams, JVM internals.', 3, 5, '30.00', 'KNOWLEDGE_ASSESSMENT', 1, 1, '2026-11-12 17:18:15', 1, 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(2, 2, 'Spring Boot in Depth', 'COURSE', 'Internal L&K', 'https://lnd.example.com/courses/spring-boot', 'Auto-configuration, security, testing.', 3, 5, '24.00', 'KNOWLEDGE_ASSESSMENT', 1, 1, '2026-11-12 17:18:15', 1, 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(3, 3, 'Hibernate & JPA Fundamentals', 'COURSE', 'Internal L&K', 'https://lnd.example.com/courses/hibernate', 'Mappings, fetching strategies, performance.', 1, 4, '18.00', 'KNOWLEDGE_ASSESSMENT', 1, 1, '2026-11-12 17:18:15', 1, 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(4, 19, 'Microservices Architecture', 'COURSE', 'Internal L&K', 'https://lnd.example.com/courses/microservices', 'Service design, messaging, resilience patterns.', 1, 4, '28.00', 'PRACTICAL_ASSIGNMENT', 1, 1, '2026-11-12 17:18:15', 1, 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(5, 5, 'Angular Complete Guide', 'COURSE', 'Internal L&K', 'https://lnd.example.com/courses/angular', 'Components, RxJS, routing, state management.', 1, 4, '36.00', 'PRACTICAL_ASSIGNMENT', 1, 1, '2026-11-12 17:18:15', 1, 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(6, 9, 'Docker for Developers', 'WORKSHOP', 'Internal L&K', 'https://lnd.example.com/workshops/docker', 'Images, compose, networking.', 1, 4, '12.00', 'KNOWLEDGE_ASSESSMENT', 1, 1, '2026-11-12 17:18:15', 1, 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(7, 10, 'Kubernetes Certification Prep', 'CERTIFICATION', 'Internal L&K', 'https://lnd.example.com/certs/kubernetes', 'CKA exam preparation.', 2, 5, '40.00', 'CERTIFICATION', 1, 1, '2026-11-12 17:18:15', 1, 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(8, 15, 'Apache Spark Essentials', 'COURSE', 'Internal L&K', 'https://lnd.example.com/courses/spark', 'RDD, DataFrame, performance tuning.', 1, 4, '26.00', 'KNOWLEDGE_ASSESSMENT', 0, NULL, NULL, 1, 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15');

-- --------------------------------------------------------

--
-- Table structure for table `locations`
--

CREATE TABLE `locations` (
  `location_id` int(11) NOT NULL,
  `location_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `city` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `state_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `country_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_active` tinyint(1) DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `locations`
--

INSERT INTO `locations` (`location_id`, `location_name`, `city`, `state_name`, `country_name`, `is_active`) VALUES
(1, 'Bhubaneswar Campus', 'Bhubaneswar', 'Odisha', 'India', 1),
(2, 'Bengaluru Tech Park', 'Bengaluru', 'Karnataka', 'India', 1),
(3, 'Pune Hinjewadi', 'Pune', 'Maharashtra', 'India', 1),
(4, 'Hyderabad HITEC', 'Hyderabad', 'Telangana', 'India', 1),
(5, 'Remote', 'Remote', 'Remote', 'India', 1);

-- --------------------------------------------------------

--
-- Table structure for table `matching_results`
--

CREATE TABLE `matching_results` (
  `matching_result_id` int(11) NOT NULL,
  `matching_run_id` int(11) DEFAULT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `overall_score` decimal(38,2) DEFAULT NULL,
  `match_category` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `strengths` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`strengths`)),
  `skill_gaps` longtext CHARACTER SET utf8mb4 COLLATE utf8mb4_bin DEFAULT NULL CHECK (json_valid(`skill_gaps`)),
  `explanation` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `rank_position` int(11) DEFAULT NULL,
  `recommendation_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'REVIEW_REQUIRED',
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `matching_results`
--

INSERT INTO `matching_results` (`matching_result_id`, `matching_run_id`, `employee_id`, `overall_score`, `match_category`, `strengths`, `skill_gaps`, `explanation`, `rank_position`, `recommendation_status`, `created_at`) VALUES
(1, 1, 2, '92.50', 'EXCELLENT', '[\"Java\",\"Spring Boot\",\"Microservices\",\"REST API Design\"]', '[]', 'Tech lead with 9+ years of Java/Spring Boot; exceeds every mandatory requirement.', 1, 'RECOMMENDED', '2026-11-12 17:18:15'),
(2, 1, 20, '89.00', 'EXCELLENT', '[\"Java\",\"Spring Boot\",\"Microservices\"]', '[]', 'Strong Java/Spring Boot profile with microservices experience.', 2, 'RECOMMENDED', '2026-11-12 17:18:15'),
(3, 1, 4, '81.00', 'GOOD', '[\"Java\",\"Spring Boot\",\"Hibernate/JPA\",\"REST API Design\"]', '[\"Microservices\"]', 'Meets mandatory skills; lacks microservices exposure.', 3, 'RECOMMENDED', '2026-11-12 17:18:15'),
(4, 1, 1, '76.00', 'GOOD', '[\"Java\",\"Spring Boot\",\"MySQL\",\"Hibernate/JPA\"]', '[\"Microservices\"]', 'Solid backend skills; microservices is a gap.', 4, 'REVIEW_REQUIRED', '2026-11-12 17:18:15'),
(5, 1, 5, '58.00', 'PARTIAL', '[\"Java\",\"Spring Boot\",\"MySQL\"]', '[\"Java below required\",\"Spring Boot below required\",\"Hibernate/JPA\",\"Microservices below required\"]', 'Mandatory skills are one level below requirement; needs upskilling.', 5, 'REVIEW_REQUIRED', '2026-11-12 17:18:15'),
(6, 2, 6, '90.00', 'EXCELLENT', '[\"Angular\",\"TypeScript\"]', '[]', 'Expert-level Angular and TypeScript.', 1, 'RECOMMENDED', '2026-11-12 17:18:15'),
(7, 2, 7, '62.00', 'PARTIAL', '[\"TypeScript\",\"React\"]', '[\"Angular below required\"]', 'React background; Angular is below required level.', 2, 'REVIEW_REQUIRED', '2026-11-12 17:18:15'),
(8, 3, 12, '94.00', 'EXCELLENT', '[\"Python\",\"Apache Spark\",\"Power BI\",\"MySQL\"]', '[]', 'Senior data engineer, expert in Spark.', 1, 'RECOMMENDED', '2026-11-12 17:18:15'),
(9, 3, 11, '82.00', 'GOOD', '[\"Python\",\"Apache Spark\",\"MySQL\"]', '[\"Power BI\"]', 'Meets mandatory skills; no Power BI.', 2, 'RECOMMENDED', '2026-11-12 17:18:15'),
(10, 4, 1, '95.00', 'EXCELLENT', '{\"matching_skills\":[\"Java\"],\"transferable_skills\":[],\"scored_by\":\"RULES\",\"rule_score\":95.0}', '{\"missing_skills\":[],\"below_required_proficiency\":[]}', 'Has 1 of 1 required skills (Java). 6 years of experience, availability: bench.', 1, 'RECOMMENDED', '2026-11-12 17:19:05'),
(11, 4, 2, '95.00', 'EXCELLENT', '{\"matching_skills\":[\"Java\"],\"transferable_skills\":[],\"scored_by\":\"RULES\",\"rule_score\":95.0}', '{\"missing_skills\":[],\"below_required_proficiency\":[]}', 'Has 1 of 1 required skills (Java). 9.5 years of experience, availability: bench.', 2, 'REVIEW_REQUIRED', '2026-11-12 17:19:05'),
(12, 4, 4, '95.00', 'EXCELLENT', '{\"matching_skills\":[\"Java\"],\"transferable_skills\":[],\"scored_by\":\"RULES\",\"rule_score\":95.0}', '{\"missing_skills\":[],\"below_required_proficiency\":[]}', 'Has 1 of 1 required skills (Java). 5 years of experience, availability: bench.', 3, 'REVIEW_REQUIRED', '2026-11-12 17:19:05'),
(13, 4, 5, '95.00', 'EXCELLENT', '{\"matching_skills\":[\"Java\"],\"transferable_skills\":[],\"scored_by\":\"RULES\",\"rule_score\":95.0}', '{\"missing_skills\":[],\"below_required_proficiency\":[]}', 'Has 1 of 1 required skills (Java). 3 years of experience, availability: bench.', 4, 'REVIEW_REQUIRED', '2026-11-12 17:19:05'),
(14, 4, 8, '95.00', 'EXCELLENT', '{\"matching_skills\":[\"Java\"],\"transferable_skills\":[],\"scored_by\":\"RULES\",\"rule_score\":95.0}', '{\"missing_skills\":[],\"below_required_proficiency\":[]}', 'Has 1 of 1 required skills (Java). 3.5 years of experience, availability: bench.', 5, 'REVIEW_REQUIRED', '2026-11-12 17:19:05'),
(15, 5, 2, '25.00', 'LOW', '{\"matching_skills\":[],\"transferable_skills\":[{\"skill\":\"Java\",\"related_to\":\"PHP\",\"note\":\"transferable, needs validation\"}],\"scored_by\":\"RULES\",\"rule_score\":25.0}', '{\"missing_skills\":[\"PHP\"],\"below_required_proficiency\":[]}', 'Has none of the 1 required skills; missing PHP. 9.5 years of experience, availability: bench.', 1, 'REVIEW_REQUIRED', '2026-11-16 11:50:07'),
(16, 5, 3, '25.00', 'LOW', '{\"matching_skills\":[],\"transferable_skills\":[{\"skill\":\"Java\",\"related_to\":\"PHP\",\"note\":\"transferable, needs validation\"}],\"scored_by\":\"RULES\",\"rule_score\":25.0}', '{\"missing_skills\":[\"PHP\"],\"below_required_proficiency\":[]}', 'Has none of the 1 required skills; missing PHP. 2.5 years of experience, availability: bench.', 2, 'REVIEW_REQUIRED', '2026-11-16 11:50:07'),
(17, 5, 4, '25.00', 'LOW', '{\"matching_skills\":[],\"transferable_skills\":[{\"skill\":\"Java\",\"related_to\":\"PHP\",\"note\":\"transferable, needs validation\"}],\"scored_by\":\"RULES\",\"rule_score\":25.0}', '{\"missing_skills\":[\"PHP\"],\"below_required_proficiency\":[]}', 'Has none of the 1 required skills; missing PHP. 5 years of experience, availability: bench.', 3, 'REVIEW_REQUIRED', '2026-11-16 11:50:07'),
(18, 5, 5, '25.00', 'LOW', '{\"matching_skills\":[],\"transferable_skills\":[{\"skill\":\"Java\",\"related_to\":\"PHP\",\"note\":\"transferable, needs validation\"}],\"scored_by\":\"RULES\",\"rule_score\":25.0}', '{\"missing_skills\":[\"PHP\"],\"below_required_proficiency\":[]}', 'Has none of the 1 required skills; missing PHP. 3 years of experience, availability: bench.', 4, 'REVIEW_REQUIRED', '2026-11-16 11:50:07'),
(19, 5, 8, '25.00', 'LOW', '{\"matching_skills\":[],\"transferable_skills\":[{\"skill\":\"Java\",\"related_to\":\"PHP\",\"note\":\"transferable, needs validation\"}],\"scored_by\":\"RULES\",\"rule_score\":25.0}', '{\"missing_skills\":[\"PHP\"],\"below_required_proficiency\":[]}', 'Has none of the 1 required skills; missing PHP. 3.5 years of experience, availability: bench.', 5, 'REVIEW_REQUIRED', '2026-11-16 11:50:07');

-- --------------------------------------------------------

--
-- Table structure for table `matching_runs`
--

CREATE TABLE `matching_runs` (
  `matching_run_id` int(11) NOT NULL,
  `requirement_id` int(11) DEFAULT NULL,
  `execution_date` datetime DEFAULT current_timestamp(),
  `scoring_configuration_version` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `algorithm_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `algorithm_version` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `model_version` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `candidate_pool_size` int(11) DEFAULT 0,
  `run_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'QUEUED',
  `executed_by` int(11) DEFAULT NULL,
  `completed_at` datetime DEFAULT NULL,
  `error_message` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `previous_run_id` int(11) DEFAULT NULL,
  `run_trigger` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'NEW_SEARCH',
  `rematch_note` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `matching_runs`
--

INSERT INTO `matching_runs` (`matching_run_id`, `requirement_id`, `execution_date`, `scoring_configuration_version`, `algorithm_name`, `algorithm_version`, `model_version`, `candidate_pool_size`, `run_status`, `executed_by`, `completed_at`, `error_message`, `previous_run_id`, `run_trigger`, `rematch_note`) VALUES
(1, 1, '2026-11-12 17:18:15', 'v1', 'RULE_BASED_PLUS_LLM', '1.0', 'gemini', 15, 'COMPLETED', 1, '2026-11-12 17:18:15', NULL, NULL, 'NEW_SEARCH', NULL),
(2, 2, '2026-11-12 17:18:15', 'v1', 'RULE_BASED_PLUS_LLM', '1.0', 'gemini', 8, 'COMPLETED', 1, '2026-11-12 17:18:15', NULL, NULL, 'NEW_SEARCH', NULL),
(3, 3, '2026-11-12 17:18:15', 'v1', 'RULE_BASED_PLUS_LLM', '1.0', 'gemini', 6, 'COMPLETED', 1, '2026-11-12 17:18:15', NULL, NULL, 'NEW_SEARCH', NULL),
(4, 5, '2026-11-12 17:18:53', 'frd-weights-v1', 'RULES', 'v1', 'gemini-3.8-flash', 7, 'COMPLETED_WITH_ERRORS', 1, '2026-11-12 17:19:05', 'AI service unavailable (HTTP 503), scored by rules only', NULL, 'NEW_SEARCH', NULL),
(5, 6, '2026-11-16 11:48:32', 'frd-weights-v1', 'RULES', 'v1', 'gemini-3.8-flash', 8, 'COMPLETED_WITH_ERRORS', 1, '2026-11-16 11:50:07', 'AI request timed out, scored by rules only', NULL, 'NEW_SEARCH', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `projects`
--

CREATE TABLE `projects` (
  `project_id` int(11) NOT NULL,
  `project_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `project_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `project_domain` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `project_description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `project_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'DRAFT',
  `start_date` date DEFAULT NULL,
  `end_date` date DEFAULT NULL,
  `created_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `updated_at` datetime DEFAULT current_timestamp() ON UPDATE current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `projects`
--

INSERT INTO `projects` (`project_id`, `project_code`, `project_name`, `project_domain`, `project_description`, `project_status`, `start_date`, `end_date`, `created_by`, `created_at`, `updated_at`) VALUES
(1, 'PRJ-001', 'Retail Banking Portal', 'Banking', 'Customer-facing internet banking portal with account, payments and statements modules.', 'ACTIVE', '2026-01-01', '2027-06-30', 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(2, 'PRJ-002', 'Healthcare Analytics Platform', 'Healthcare', 'Data platform for patient-flow analytics and hospital reporting dashboards.', 'ACTIVE', '2026-06-01', '2027-09-30', 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(3, 'PRJ-003', 'E-Commerce Revamp', 'Retail', 'Re-platforming of an existing e-commerce storefront to microservices.', 'DRAFT', '2027-01-15', '2027-12-31', 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15'),
(4, 'PRJ-004', 'Bhubaneswar Smart City', 'PHP', 'Bhubaneswar Municipal Corporation (BMC)\nBMC strives to protect public safety, welfare, and health of residents within its day-to-day operations, and envisions to deliver these services safely and cost-effectively, while promoting a secured and sustainable environment in the City\n\nBhubaneswar Development Authority (BDA)\nBDA is Bhubaneswar’s primary land use planning, conservation, housing and land development agency. As an approval authority, BDA works with citizens and other state and city agencies to build consensus on how the city should grow.\n\nCapital Region Urban Transport (CRUT)\nTransforming the public transit scenario of Bhubaneswar, CRUT operates to help reduce traffic congestion, ease parking pressures and create sustainable modes of transportation in the city\n\nBhubaneswar Smart City Limited (BSCL)\nBSCL is a trusted and neutral advisory council of Bhubaneswar to create a smart, sustainable and technologically advanced city, promising high-quality living for residents', 'ACTIVE', '2026-11-01', NULL, 1, '2026-11-12 17:48:44', '2026-11-12 17:48:44');

-- --------------------------------------------------------

--
-- Table structure for table `project_requirements`
--

CREATE TABLE `project_requirements` (
  `requirement_id` int(11) NOT NULL,
  `project_id` int(11) DEFAULT NULL,
  `requirement_code` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `role_description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `required_headcount` int(11) DEFAULT 1,
  `minimum_proficiency_level` int(11) DEFAULT 3,
  `minimum_experience_months` int(11) DEFAULT 0,
  `joining_date` date DEFAULT NULL,
  `availability_within_days` int(11) DEFAULT 15,
  `project_duration_months` int(11) DEFAULT NULL,
  `location` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `work_mode` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'AS_REQUIRED',
  `requirement_priority` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'MEDIUM',
  `requirement_owner` int(11) DEFAULT NULL,
  `requirement_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'DRAFT',
  `created_at` datetime DEFAULT current_timestamp(),
  `ip_address` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `project_requirements`
--

INSERT INTO `project_requirements` (`requirement_id`, `project_id`, `requirement_code`, `role_name`, `role_description`, `required_headcount`, `minimum_proficiency_level`, `minimum_experience_months`, `joining_date`, `availability_within_days`, `project_duration_months`, `location`, `work_mode`, `requirement_priority`, `requirement_owner`, `requirement_status`, `created_at`, `ip_address`) VALUES
(1, 1, 'REQ-001', 'Senior Java Backend Developer', 'Design and build Spring Boot REST services for the banking portal.', 2, 4, 48, '2026-12-01', 30, 12, 'Bhubaneswar', 'HYBRID', 'HIGH', 1, 'OPEN', '2026-11-12 17:18:15', '127.0.0.1'),
(2, 1, 'REQ-002', 'Angular Frontend Developer', 'Build responsive Angular UI for payments and statements.', 1, 3, 36, '2026-12-15', 30, 9, 'Bengaluru', 'HYBRID', 'MEDIUM', 1, 'OPEN', '2026-11-12 17:18:15', '127.0.0.1'),
(3, 2, 'REQ-003', 'Data Engineer (Spark)', 'Build Spark pipelines feeding the analytics warehouse.', 1, 4, 36, '2026-12-01', 15, 12, 'Remote', 'REMOTE', 'HIGH', 1, 'OPEN', '2026-11-12 17:18:15', '127.0.0.1'),
(4, 2, 'REQ-004', 'DevOps Engineer', 'Own CI/CD and Kubernetes deployments on AWS.', 1, 4, 48, '2027-01-10', 45, 12, 'Hyderabad', 'ONSITE', 'MEDIUM', 1, 'DRAFT', '2026-11-12 17:18:15', '127.0.0.1'),
(5, 2, 'PRJ-002', 'Healthcare Analytics Platform', NULL, 1, 3, 36, '2026-11-12', 15, NULL, NULL, 'AS_REQUIRED', 'MEDIUM', 1, 'DRAFT', '2026-11-12 17:18:53', '127.0.0.1'),
(6, 4, 'PRJ-004', 'Bhubaneswar Smart City', NULL, 1, 3, 24, '2026-11-16', 15, NULL, NULL, 'AS_REQUIRED', 'MEDIUM', 1, 'DRAFT', '2026-11-16 11:48:32', '127.0.0.1');

-- --------------------------------------------------------

--
-- Table structure for table `required_skills`
--

CREATE TABLE `required_skills` (
  `required_skill_id` int(11) NOT NULL,
  `requirement_id` int(11) DEFAULT NULL,
  `skill_id` int(11) DEFAULT NULL,
  `is_mandatory` tinyint(1) DEFAULT NULL,
  `minimum_proficiency` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `required_skills`
--

INSERT INTO `required_skills` (`required_skill_id`, `requirement_id`, `skill_id`, `is_mandatory`, `minimum_proficiency`, `created_at`) VALUES
(1, 1, 1, 1, 4, '2026-11-12 17:18:15'),
(2, 1, 2, 1, 4, '2026-11-12 17:18:15'),
(3, 1, 3, 0, 3, '2026-11-12 17:18:15'),
(4, 1, 4, 0, 3, '2026-11-12 17:18:15'),
(5, 1, 19, 0, 3, '2026-11-12 17:18:15'),
(6, 2, 5, 1, 4, '2026-11-12 17:18:15'),
(7, 2, 7, 1, 3, '2026-11-12 17:18:15'),
(8, 2, 18, 0, 3, '2026-11-12 17:18:15'),
(9, 3, 8, 1, 4, '2026-11-12 17:18:15'),
(10, 3, 15, 1, 4, '2026-11-12 17:18:15'),
(11, 3, 4, 0, 3, '2026-11-12 17:18:15'),
(12, 3, 16, 0, 3, '2026-11-12 17:18:15'),
(13, 4, 9, 1, 4, '2026-11-12 17:18:15'),
(14, 4, 10, 1, 4, '2026-11-12 17:18:15'),
(15, 4, 11, 1, 4, '2026-11-12 17:18:15'),
(16, 4, 12, 0, 3, '2026-11-12 17:18:15'),
(17, 5, 1, 1, 3, '2026-11-12 17:18:53'),
(18, 6, 21, 1, 3, '2026-11-16 11:48:32');

-- --------------------------------------------------------

--
-- Table structure for table `resource_availability`
--

CREATE TABLE `resource_availability` (
  `availability_id` int(11) NOT NULL,
  `employee_id` int(11) DEFAULT NULL,
  `availability_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `available_from` date DEFAULT NULL,
  `available_until` date DEFAULT NULL,
  `available_capacity_percentage` decimal(38,2) DEFAULT NULL,
  `expected_duration_months` int(11) DEFAULT NULL,
  `availability_notes` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `effective_from` date DEFAULT NULL,
  `effective_until` date DEFAULT NULL,
  `recorded_by` int(11) DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `resource_availability`
--

INSERT INTO `resource_availability` (`availability_id`, `employee_id`, `availability_status`, `available_from`, `available_until`, `available_capacity_percentage`, `expected_duration_months`, `availability_notes`, `effective_from`, `effective_until`, `recorded_by`, `created_at`) VALUES
(1, 1, 'BENCH', '2026-11-01', NULL, '100.00', NULL, 'Available for new assignment', '2026-01-01', '2026-11-12', 1, '2026-11-12 17:18:15'),
(2, 2, 'BENCH', '2026-11-01', NULL, '100.00', NULL, 'Available for new assignment', '2026-01-01', NULL, 1, '2026-11-12 17:18:15'),
(3, 3, 'BENCH', '2026-11-01', NULL, '100.00', NULL, 'Available for new assignment', '2026-01-01', NULL, 1, '2026-11-12 17:18:15'),
(4, 4, 'BENCH', '2026-11-01', NULL, '100.00', NULL, 'Available for new assignment', '2026-01-01', NULL, 1, '2026-11-12 17:18:15'),
(5, 5, 'BENCH', '2026-11-01', NULL, '100.00', NULL, 'Available for new assignment', '2026-01-01', NULL, 1, '2026-11-12 17:18:15'),
(6, 6, 'BENCH', '2026-11-01', NULL, '100.00', NULL, 'Available for new assignment', '2026-01-01', '2026-11-12', 1, '2026-11-12 17:18:15'),
(7, 7, 'BENCH', '2026-11-01', NULL, '100.00', NULL, 'Available for new assignment', '2026-01-01', NULL, 1, '2026-11-12 17:18:15'),
(8, 8, 'BENCH', '2026-11-01', NULL, '100.00', NULL, 'Available for new assignment', '2026-01-01', NULL, 1, '2026-11-12 17:18:15'),
(9, 9, 'BENCH', '2026-11-01', NULL, '100.00', NULL, 'Available for new assignment', '2026-01-01', NULL, 1, '2026-11-12 17:18:15'),
(10, 10, 'UNAVAILABLE', '2027-01-15', NULL, '0.00', NULL, 'On extended leave', '2026-10-01', NULL, 1, '2026-11-12 17:18:15'),
(11, 11, 'BENCH', '2026-11-01', NULL, '100.00', NULL, 'Available for new assignment', '2026-01-01', NULL, 1, '2026-11-12 17:18:15'),
(12, 12, 'BENCH', '2026-11-01', NULL, '100.00', NULL, 'Available for new assignment', '2026-01-01', '2026-11-12', 1, '2026-11-12 17:18:15'),
(13, 13, 'BENCH', '2026-11-01', NULL, '100.00', NULL, 'Available for new assignment', '2026-01-01', NULL, 1, '2026-11-12 17:18:15'),
(14, 14, 'BENCH', '2026-11-01', NULL, '100.00', NULL, 'Available for new assignment', '2026-01-01', NULL, 1, '2026-11-12 17:18:15'),
(15, 15, 'BENCH', '2026-11-01', NULL, '100.00', NULL, 'Available for new assignment', '2026-01-01', NULL, 1, '2026-11-12 17:18:15'),
(16, 16, 'BENCH', '2026-11-01', NULL, '100.00', NULL, 'Available for new assignment', '2026-01-01', NULL, 1, '2026-11-12 17:18:15'),
(17, 17, 'BENCH', '2026-11-01', NULL, '100.00', NULL, 'Available for new assignment', '2026-01-01', NULL, 1, '2026-11-12 17:18:15'),
(18, 18, 'BENCH', '2026-11-01', NULL, '100.00', NULL, 'Available for new assignment', '2026-01-01', NULL, 1, '2026-11-12 17:18:15'),
(19, 19, 'BENCH', '2026-11-01', NULL, '100.00', NULL, 'Available for new assignment', '2026-01-01', NULL, 1, '2026-11-12 17:18:15'),
(20, 20, 'BENCH', '2026-01-01', NULL, '100.00', NULL, 'Available for new assignment', '2026-01-01', '2026-11-01', 1, '2026-11-12 17:18:15'),
(21, 20, 'ALLOCATED', '2027-04-01', NULL, '0.00', 5, '[AUTO] Allocated 100% to REQ-001', '2026-11-01', NULL, 1, '2026-11-12 17:18:15'),
(22, 1, 'PARTIALLY_AVAILABLE', '2026-11-01', NULL, '25.00', NULL, '[AUTO] Allocation #4 confirmed. Booked in this system: 75% of base 100%.', '2026-11-12', NULL, 1, '2026-11-12 17:20:02'),
(23, 6, 'ALLOCATED', '2027-09-16', NULL, '0.00', NULL, '[AUTO] Allocation status sync. Booked in this system: 100% of base 100%.', '2026-11-12', NULL, NULL, '2026-11-12 17:26:09'),
(24, 12, 'PARTIALLY_AVAILABLE', '2026-11-01', NULL, '50.00', NULL, '[AUTO] Allocation status sync. Booked in this system: 50% of base 100%.', '2026-11-12', NULL, NULL, '2026-11-12 17:26:09');

-- --------------------------------------------------------

--
-- Table structure for table `skills`
--

CREATE TABLE `skills` (
  `skill_id` int(11) NOT NULL,
  `skill_name` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `skill_category` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `skills`
--

INSERT INTO `skills` (`skill_id`, `skill_name`, `skill_category`) VALUES
(1, 'Java', 'Backend'),
(2, 'Spring Boot', 'Backend'),
(3, 'Hibernate/JPA', 'Backend'),
(4, 'MySQL', 'Database'),
(5, 'Angular', 'Frontend'),
(6, 'React', 'Frontend'),
(7, 'TypeScript', 'Frontend'),
(8, 'Python', 'AI'),
(9, 'Docker', 'DevOps'),
(10, 'Kubernetes', 'DevOps'),
(11, 'AWS', 'DevOps'),
(12, 'Jenkins', 'DevOps'),
(13, 'Selenium', 'Testing'),
(14, 'JUnit', 'Testing'),
(15, 'Apache Spark', 'DataAnalyst'),
(16, 'Power BI', 'DataAnalyst'),
(17, 'Figma', 'Design'),
(18, 'REST API Design', 'Backend'),
(19, 'Microservices', 'Backend'),
(20, 'Git', 'DevOps'),
(21, 'PHP', 'Backend');

-- --------------------------------------------------------

--
-- Table structure for table `skill_evidence`
--

CREATE TABLE `skill_evidence` (
  `evidence_id` int(11) NOT NULL,
  `employee_skill_id` int(11) DEFAULT NULL,
  `evidence_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `evidence_title` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `evidence_description` text COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `score` decimal(38,2) DEFAULT NULL,
  `maximum_score` decimal(38,2) DEFAULT NULL,
  `evidence_date` date DEFAULT NULL,
  `valid_until` date DEFAULT NULL,
  `file_reference` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `verification_status` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'PENDING',
  `verified_by` int(11) DEFAULT NULL,
  `verified_at` datetime DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp(),
  `learning_recommendation_id` int(11) DEFAULT NULL,
  `recorded_by` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `skill_evidence`
--

INSERT INTO `skill_evidence` (`evidence_id`, `employee_skill_id`, `evidence_type`, `evidence_title`, `evidence_description`, `score`, `maximum_score`, `evidence_date`, `valid_until`, `file_reference`, `verification_status`, `verified_by`, `verified_at`, `created_at`, `learning_recommendation_id`, `recorded_by`) VALUES
(1, 5, 'CERTIFICATION', 'Oracle Certified Professional: Java SE 17', 'Official certification.', '88.00', '100.00', '2025-05-10', '2028-05-10', 'certs/priya_java17.pdf', 'VERIFIED', 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15', NULL, 1),
(2, 6, 'ASSESSMENT', 'Spring Boot Internal Assessment', 'Scored in the top band.', '91.00', '100.00', '2026-02-20', NULL, NULL, 'VERIFIED', 1, '2026-11-12 17:18:15', '2026-11-12 17:18:15', NULL, 1),
(3, 1, 'PROJECT_EXPERIENCE', 'Core Banking Services Delivery', 'Delivered payments microservice.', NULL, NULL, '2025-11-30', NULL, NULL, 'PENDING', NULL, NULL, '2026-11-12 17:18:15', NULL, 1);

-- --------------------------------------------------------

--
-- Table structure for table `skill_gaps`
--

CREATE TABLE `skill_gaps` (
  `skill_gap_id` int(11) NOT NULL,
  `matching_result_id` int(11) DEFAULT NULL,
  `skill_id` int(11) DEFAULT NULL,
  `gap_type` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `is_mandatory` tinyint(1) DEFAULT 0,
  `required_proficiency` int(11) DEFAULT NULL,
  `current_proficiency` int(11) DEFAULT NULL,
  `gap_size` int(11) DEFAULT NULL,
  `priority` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT 'MEDIUM',
  `priority_reason` varchar(255) COLLATE utf8mb4_unicode_ci DEFAULT NULL,
  `created_at` datetime DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Dumping data for table `skill_gaps`
--

INSERT INTO `skill_gaps` (`skill_gap_id`, `matching_result_id`, `skill_id`, `gap_type`, `is_mandatory`, `required_proficiency`, `current_proficiency`, `gap_size`, `priority`, `priority_reason`, `created_at`) VALUES
(1, 5, 1, 'BELOW_REQUIRED', 1, 4, 3, 1, 'HIGH', 'Mandatory skill one level below requirement', '2026-11-12 17:18:15'),
(2, 5, 2, 'BELOW_REQUIRED', 1, 4, 3, 1, 'HIGH', 'Mandatory skill one level below requirement', '2026-11-12 17:18:15'),
(3, 5, 3, 'MISSING', 0, 3, NULL, 3, 'MEDIUM', 'Optional skill missing', '2026-11-12 17:18:15'),
(4, 5, 19, 'BELOW_REQUIRED', 0, 3, 2, 1, 'LOW', 'Optional skill slightly below requirement', '2026-11-12 17:18:15'),
(5, 4, 19, 'MISSING', 0, 3, NULL, 3, 'MEDIUM', 'Optional skill missing', '2026-11-12 17:18:15'),
(6, 7, 5, 'BELOW_REQUIRED', 1, 4, 2, 2, 'CRITICAL', 'Mandatory skill two levels below requirement', '2026-11-12 17:18:15'),
(7, 15, 21, 'MISSING', 1, 3, NULL, 3, 'CRITICAL', 'Mandatory skill is missing', '2026-11-16 11:50:07'),
(8, 16, 21, 'MISSING', 1, 3, NULL, 3, 'CRITICAL', 'Mandatory skill is missing', '2026-11-16 11:50:07'),
(9, 17, 21, 'MISSING', 1, 3, NULL, 3, 'CRITICAL', 'Mandatory skill is missing', '2026-11-16 11:50:07'),
(10, 18, 21, 'MISSING', 1, 3, NULL, 3, 'CRITICAL', 'Mandatory skill is missing', '2026-11-16 11:50:07'),
(11, 19, 21, 'MISSING', 1, 3, NULL, 3, 'CRITICAL', 'Mandatory skill is missing', '2026-11-16 11:50:07');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `allocation_decisions`
--
ALTER TABLE `allocation_decisions`
  ADD PRIMARY KEY (`allocation_decision_id`);

--
-- Indexes for table `app_users`
--
ALTER TABLE `app_users`
  ADD PRIMARY KEY (`user_id`),
  ADD UNIQUE KEY `uk_app_users_username` (`username`);

--
-- Indexes for table `audit_logs`
--
ALTER TABLE `audit_logs`
  ADD PRIMARY KEY (`audit_log_id`);

--
-- Indexes for table `departments`
--
ALTER TABLE `departments`
  ADD PRIMARY KEY (`department_id`);

--
-- Indexes for table `designations`
--
ALTER TABLE `designations`
  ADD PRIMARY KEY (`designation_id`);

--
-- Indexes for table `employees`
--
ALTER TABLE `employees`
  ADD PRIMARY KEY (`employee_id`),
  ADD KEY `fk_emp_designation` (`designation_id`),
  ADD KEY `fk_emp_department` (`department_id`),
  ADD KEY `fk_emp_location` (`location_id`);

--
-- Indexes for table `employee_allocations`
--
ALTER TABLE `employee_allocations`
  ADD PRIMARY KEY (`allocation_id`);

--
-- Indexes for table `employee_skills`
--
ALTER TABLE `employee_skills`
  ADD PRIMARY KEY (`employee_skill_id`),
  ADD KEY `fk_es_employee` (`employee_id`),
  ADD KEY `fk_es_skill` (`skill_id`);

--
-- Indexes for table `learning_recommendations`
--
ALTER TABLE `learning_recommendations`
  ADD PRIMARY KEY (`learning_recommendation_id`);

--
-- Indexes for table `learning_resources`
--
ALTER TABLE `learning_resources`
  ADD PRIMARY KEY (`learning_resource_id`);

--
-- Indexes for table `locations`
--
ALTER TABLE `locations`
  ADD PRIMARY KEY (`location_id`);

--
-- Indexes for table `matching_results`
--
ALTER TABLE `matching_results`
  ADD PRIMARY KEY (`matching_result_id`);

--
-- Indexes for table `matching_runs`
--
ALTER TABLE `matching_runs`
  ADD PRIMARY KEY (`matching_run_id`);

--
-- Indexes for table `projects`
--
ALTER TABLE `projects`
  ADD PRIMARY KEY (`project_id`);

--
-- Indexes for table `project_requirements`
--
ALTER TABLE `project_requirements`
  ADD PRIMARY KEY (`requirement_id`);

--
-- Indexes for table `required_skills`
--
ALTER TABLE `required_skills`
  ADD PRIMARY KEY (`required_skill_id`);

--
-- Indexes for table `resource_availability`
--
ALTER TABLE `resource_availability`
  ADD PRIMARY KEY (`availability_id`),
  ADD KEY `fk_ra_employee` (`employee_id`);

--
-- Indexes for table `skills`
--
ALTER TABLE `skills`
  ADD PRIMARY KEY (`skill_id`);

--
-- Indexes for table `skill_evidence`
--
ALTER TABLE `skill_evidence`
  ADD PRIMARY KEY (`evidence_id`);

--
-- Indexes for table `skill_gaps`
--
ALTER TABLE `skill_gaps`
  ADD PRIMARY KEY (`skill_gap_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `allocation_decisions`
--
ALTER TABLE `allocation_decisions`
  MODIFY `allocation_decision_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `app_users`
--
ALTER TABLE `app_users`
  MODIFY `user_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `audit_logs`
--
ALTER TABLE `audit_logs`
  MODIFY `audit_log_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=17;

--
-- AUTO_INCREMENT for table `departments`
--
ALTER TABLE `departments`
  MODIFY `department_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `designations`
--
ALTER TABLE `designations`
  MODIFY `designation_id` bigint(20) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `employees`
--
ALTER TABLE `employees`
  MODIFY `employee_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;

--
-- AUTO_INCREMENT for table `employee_allocations`
--
ALTER TABLE `employee_allocations`
  MODIFY `allocation_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `employee_skills`
--
ALTER TABLE `employee_skills`
  MODIFY `employee_skill_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=77;

--
-- AUTO_INCREMENT for table `learning_recommendations`
--
ALTER TABLE `learning_recommendations`
  MODIFY `learning_recommendation_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `learning_resources`
--
ALTER TABLE `learning_resources`
  MODIFY `learning_resource_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=9;

--
-- AUTO_INCREMENT for table `locations`
--
ALTER TABLE `locations`
  MODIFY `location_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `matching_results`
--
ALTER TABLE `matching_results`
  MODIFY `matching_result_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `matching_runs`
--
ALTER TABLE `matching_runs`
  MODIFY `matching_run_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `projects`
--
ALTER TABLE `projects`
  MODIFY `project_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `project_requirements`
--
ALTER TABLE `project_requirements`
  MODIFY `requirement_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `required_skills`
--
ALTER TABLE `required_skills`
  MODIFY `required_skill_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=19;

--
-- AUTO_INCREMENT for table `resource_availability`
--
ALTER TABLE `resource_availability`
  MODIFY `availability_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=25;

--
-- AUTO_INCREMENT for table `skills`
--
ALTER TABLE `skills`
  MODIFY `skill_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=22;

--
-- AUTO_INCREMENT for table `skill_evidence`
--
ALTER TABLE `skill_evidence`
  MODIFY `evidence_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `skill_gaps`
--
ALTER TABLE `skill_gaps`
  MODIFY `skill_gap_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=12;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `employees`
--
ALTER TABLE `employees`
  ADD CONSTRAINT `fk_emp_department` FOREIGN KEY (`department_id`) REFERENCES `departments` (`department_id`),
  ADD CONSTRAINT `fk_emp_designation` FOREIGN KEY (`designation_id`) REFERENCES `designations` (`designation_id`),
  ADD CONSTRAINT `fk_emp_location` FOREIGN KEY (`location_id`) REFERENCES `locations` (`location_id`);

--
-- Constraints for table `employee_skills`
--
ALTER TABLE `employee_skills`
  ADD CONSTRAINT `fk_es_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`),
  ADD CONSTRAINT `fk_es_skill` FOREIGN KEY (`skill_id`) REFERENCES `skills` (`skill_id`);

--
-- Constraints for table `resource_availability`
--
ALTER TABLE `resource_availability`
  ADD CONSTRAINT `fk_ra_employee` FOREIGN KEY (`employee_id`) REFERENCES `employees` (`employee_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
