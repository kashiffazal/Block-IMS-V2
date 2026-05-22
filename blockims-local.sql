-- phpMyAdmin SQL Dump
-- version 5.0.2
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Generation Time: Jul 14, 2022 at 12:00 PM
-- Server version: 10.4.14-MariaDB
-- PHP Version: 7.4.9

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `blockims`
--

-- --------------------------------------------------------

--
-- Table structure for table `bi_app_config`
--

CREATE TABLE `bi_app_config` (
  `id` int(11) NOT NULL,
  `type` text DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_app_config`
--

INSERT INTO `bi_app_config` (`id`, `type`) VALUES
(1, 'main');

-- --------------------------------------------------------

--
-- Table structure for table `bi_chequebook`
--

CREATE TABLE `bi_chequebook` (
  `id` int(11) NOT NULL,
  `gj_ref_id` text DEFAULT NULL,
  `gj_entry_all_debit_ref_ids` text DEFAULT NULL,
  `gj_entry_all_credit_ref_ids` text DEFAULT NULL,
  `gj_entry_desc_ref_id` text DEFAULT NULL,
  `tr_code` text DEFAULT NULL,
  `tr_date` text DEFAULT NULL,
  `cheque_date` text DEFAULT NULL,
  `amount` text DEFAULT NULL,
  `cheque_number` text DEFAULT NULL,
  `cheque_bank_ref_id` text DEFAULT NULL,
  `cheque_from_ref_id` text DEFAULT NULL,
  `cheque_to_ref_id` text DEFAULT NULL,
  `received_against` text DEFAULT NULL,
  `received_against_json` text DEFAULT NULL,
  `received_against_so_im_number` text DEFAULT NULL,
  `received_against_cheque_date` text DEFAULT NULL,
  `received_against_amount` text DEFAULT NULL,
  `received_against_cheque_number` text DEFAULT NULL,
  `received_against_cheque_bank_ref_id` text DEFAULT NULL,
  `pay_against` text DEFAULT NULL,
  `pay_against_json` text DEFAULT NULL,
  `pay_against_po_im_number` text DEFAULT NULL,
  `pay_against_amount` text DEFAULT NULL,
  `company_ref_id` text DEFAULT NULL,
  `branch_ref_id` text DEFAULT NULL,
  `so_company_ref_id` text DEFAULT NULL,
  `so_branch_ref_id` text DEFAULT NULL,
  `po_company_ref_id` text DEFAULT NULL,
  `po_branch_ref_id` text DEFAULT NULL,
  `is_default_company` text DEFAULT NULL,
  `posted_date` text DEFAULT NULL,
  `return_date` text DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `narration_credit` text DEFAULT NULL,
  `narration_debit` text DEFAULT NULL,
  `status` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bi_chequebook`
--

INSERT INTO `bi_chequebook` (`id`, `gj_ref_id`, `gj_entry_all_debit_ref_ids`, `gj_entry_all_credit_ref_ids`, `gj_entry_desc_ref_id`, `tr_code`, `tr_date`, `cheque_date`, `amount`, `cheque_number`, `cheque_bank_ref_id`, `cheque_from_ref_id`, `cheque_to_ref_id`, `received_against`, `received_against_json`, `received_against_so_im_number`, `received_against_cheque_date`, `received_against_amount`, `received_against_cheque_number`, `received_against_cheque_bank_ref_id`, `pay_against`, `pay_against_json`, `pay_against_po_im_number`, `pay_against_amount`, `company_ref_id`, `branch_ref_id`, `so_company_ref_id`, `so_branch_ref_id`, `po_company_ref_id`, `po_branch_ref_id`, `is_default_company`, `posted_date`, `return_date`, `remarks`, `narration_credit`, `narration_debit`, `status`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, '267', '615', '616', '616', 'CH-0001-2022', '06-05-2022', '30-04-2022', '100000', '05741195', NULL, '381', '41', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '09-05-2022', '', '', NULL, NULL, 'posted', '2022-05-25', '11:02:15 AM', '5', NULL, NULL, NULL),
(2, NULL, NULL, NULL, NULL, 'CH-0002-2022', '09-05-2022', '08-05-2022', '50000', '97796238', NULL, '120', '41', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', '11-05-2022', 'Wapis Krdia', NULL, NULL, 'returned', '2022-05-25', '11:04:23 AM', '5', NULL, NULL, NULL),
(3, '268', '617', '618', '618', 'CH-0003-2022', '09-05-2022', '09-05-2022', '4600000', '37654371', NULL, '481', '43', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '09-05-2022', '', '', NULL, NULL, 'posted', '2022-05-25', '11:06:41 AM', '5', NULL, NULL, NULL),
(4, '269', '619', '620', '620', 'CH-0004-2022', '09-05-2022', '09-05-2022', '4600000', '05884145', NULL, '481', '41', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '09-05-2022', '', '', NULL, NULL, 'posted', '2022-05-25', '11:08:00 AM', '5', NULL, NULL, NULL),
(5, '270', '621', '622', '622', 'CH-0005-2022', '09-05-2022', '30-04-2022', '14000', '2876422', NULL, '356', '41', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '10-05-2022', '', '', NULL, NULL, 'posted', '2022-05-25', '11:09:21 AM', '5', NULL, NULL, NULL),
(6, '271', '623', '624', '624', 'CH-0006-2022', '09-05-2022', '10-05-2022', '100000', '00330962', NULL, '392', '41', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '11-05-2022', '', '', NULL, NULL, 'posted', '2022-05-25', '11:10:37 AM', '5', NULL, NULL, NULL),
(7, '272', '625', '626', '626', 'CH-0007-2022', '09-05-2022', '15-05-2022', '4000', '48401364', NULL, '414', '353', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '12-05-2022', '', '', NULL, NULL, 'posted', '2022-05-25', '11:11:36 AM', '5', NULL, NULL, NULL),
(8, '273', '627', '628', '628', 'CH-0008-2022', '09-05-2022', '09-05-2022', '450000', '43104566', NULL, '278', '41', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '10-05-2022', '', 'Cashed Rec Tasneem Alam', NULL, NULL, 'posted', '2022-05-25', '11:13:00 AM', '5', NULL, NULL, NULL),
(9, '274', '629', '630', '630', 'CH-0009-2022', '09-05-2022', '04-05-2022', '60000', '00002492', NULL, '278', '41', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '11-05-2022', '', '', NULL, NULL, 'posted', '2022-05-25', '11:14:23 AM', '5', NULL, NULL, NULL),
(10, '275', '631', '632', '632', 'CH-0010-2022', '10-05-2022', '10-05-2022', '700000', '74073734', NULL, '482', '43', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '10-05-2022', '', '', NULL, NULL, 'posted', '2022-05-25', '11:15:38 AM', '5', NULL, NULL, NULL),
(11, '276', '633', '634', '634', 'CH-0011-2022', '10-05-2022', '10-05-2022', '600000', '74043736', NULL, '482', '43', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '10-05-2022', '', '', NULL, NULL, 'posted', '2022-05-25', '11:16:51 AM', '5', NULL, NULL, NULL),
(12, '277', '635', '636', '636', 'CH-0012-2022', '10-05-2022', '10-05-2022', '200000', '74043737', NULL, '482', '43', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '10-05-2022', '', '', NULL, NULL, 'posted', '2022-05-25', '11:18:34 AM', '5', NULL, NULL, NULL),
(13, '278', '637', '638', '638', 'CH-0013-2022', '10-05-2022', '10-05-2022', '500000', '53062680', NULL, '482', '41', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '10-05-2022', '', '', NULL, NULL, 'posted', '2022-05-25', '11:19:50 AM', '5', NULL, NULL, NULL),
(14, '279', '639', '640', '640', 'CH-0014-2022', '10-05-2022', '10-05-2022', '700000', '74043735', NULL, '482', '353', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '10-05-2022', '', '', NULL, NULL, 'posted', '2022-05-25', '11:20:52 AM', '5', NULL, NULL, NULL),
(15, '280', '641', '642', '642', 'CH-0015-2022', '10-05-2022', '10-05-2022', '100000', '11517388', NULL, '482', '353', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '10-05-2022', '', '', NULL, NULL, 'posted', '2022-05-25', '11:21:40 AM', '5', NULL, NULL, NULL),
(16, '281', '643', '644', '644', 'CH-0016-2022', '11-05-2022', '10-05-2022', '300000', '54498566', NULL, '423', '44', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '13-05-2022', '', '', NULL, NULL, 'posted', '2022-05-25', '11:27:39 AM', '5', NULL, NULL, NULL),
(17, '282', '645', '646', '646', 'CH-0017-2022', '11-05-2022', '10-05-2022', '125750', '00032894', NULL, '423', '353', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '12-05-2022', '', '', NULL, NULL, 'posted', '2022-05-25', '11:28:53 AM', '5', NULL, NULL, NULL),
(18, NULL, NULL, NULL, NULL, 'CH-0018-2022', '11-05-2022', '11-05-2022', '100000', '10171467', NULL, '423', '59', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', '17-05-2022', 'Returned S.Fareed Received Cash', NULL, NULL, 'returned', '2022-05-25', '11:30:27 AM', '5', NULL, NULL, NULL),
(19, '283', '647', '648', '648', 'CH-0019-2022', '11-05-2022', '12-05-2022', '134000', '06488643', NULL, '423', '353', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '12-05-2022', '', '', NULL, NULL, 'posted', '2022-05-25', '11:31:38 AM', '5', NULL, NULL, NULL),
(20, '284', '649', '650', '650', 'CH-0020-2022', '11-05-2022', '12-05-2022', '100000', '00000196', NULL, '423', '59', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '13-05-2022', '', '', NULL, NULL, 'posted', '2022-05-25', '11:32:32 AM', '5', NULL, NULL, NULL),
(21, '301', '691', '692', '692', 'CH-0021-2022', '11-05-2022', '13-05-2022', '203000', '57525575', NULL, '423', '353', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '12-05-2022', '', '', NULL, NULL, 'posted', '2022-05-27', '10:27:55 AM', '5', NULL, NULL, NULL),
(22, '302', '693', '694', '694', 'CH-0022-2022', '11-05-2022', '13-05-2022', '100000', '11657710', NULL, '423', '59', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '16-05-2022', '', '', NULL, NULL, 'posted', '2022-05-27', '10:29:11 AM', '5', NULL, NULL, NULL),
(23, '303', '695', '696', '696', 'CH-0023-2022', '11-05-2022', '13-05-2022', '100000', '0697821', NULL, '423', '54', '', NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '17-05-2022', '', '', NULL, NULL, 'posted', '2022-05-27', '10:30:42 AM', '5', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bi_coa`
--

CREATE TABLE `bi_coa` (
  `id` int(11) NOT NULL,
  `ac_type_ref_id` text DEFAULT NULL,
  `op_balance_date` text DEFAULT NULL,
  `op_balance_dr` text DEFAULT NULL,
  `op_balance_cr` text DEFAULT NULL,
  `ac_name` text DEFAULT NULL,
  `ac_abbr` text DEFAULT NULL,
  `phone_number` text DEFAULT NULL,
  `email` text DEFAULT NULL,
  `address` text DEFAULT NULL,
  `group_ref_id` text DEFAULT NULL,
  `sub_group_ref_id` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `is_item_fields` text DEFAULT NULL,
  `item_details` text DEFAULT NULL,
  `ac_category_ref_id` text DEFAULT NULL,
  `ac_category_ref_id_joint` text DEFAULT NULL,
  `default_ac` text DEFAULT NULL,
  `quantity_close` text DEFAULT NULL,
  `company_ref_id` text DEFAULT NULL,
  `exp_cat_dropdown_ref_id` text DEFAULT NULL,
  `insert_by_list` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_coa`
--

INSERT INTO `bi_coa` (`id`, `ac_type_ref_id`, `op_balance_date`, `op_balance_dr`, `op_balance_cr`, `ac_name`, `ac_abbr`, `phone_number`, `email`, `address`, `group_ref_id`, `sub_group_ref_id`, `description`, `is_item_fields`, `item_details`, `ac_category_ref_id`, `ac_category_ref_id_joint`, `default_ac`, `quantity_close`, `company_ref_id`, `exp_cat_dropdown_ref_id`, `insert_by_list`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, '1', '01-05-2022', '3486528', '', 'Cash', 'Cash', NULL, NULL, NULL, '', NULL, 'This is default account', '', '', '', NULL, 'true', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(2, '4', '01-05-2022', '', '898552', 'Local Brokery', 'local-brokery', NULL, NULL, NULL, '', NULL, 'This is demo broker 1', '', '', '3', NULL, 'true', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(3, '4', '01-05-2022', '', '171872', 'Sukri', 'SUK', NULL, NULL, NULL, '', NULL, 'This is default account', '', '', '', NULL, 'true', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(6, '1', NULL, NULL, NULL, 'Muhammadi Rice', 'MR', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-29', '04:37:49 PM', '1', '2021-07-01', '11:26:55 AM', '1'),
(7, '1', '01-05-2022', '3523167', '', 'Plot Site Port Qasim', 'PSPQ', NULL, NULL, NULL, '2', '8', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-29', '04:39:55 PM', '1', '2021-06-30', '11:29:11 AM', '1'),
(8, '1', '01-05-2022', '4990541', '', 'Plot Site Phase 2', 'Plot Site Phase 2', NULL, NULL, NULL, '2', '8', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-29', '04:41:36 PM', '1', '2021-06-30', '11:29:18 AM', '1'),
(9, '1', NULL, NULL, NULL, 'Tariq Road Plot', 'TRP', NULL, NULL, NULL, '2', '8', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-29', '04:42:03 PM', '1', '2021-06-30', '11:29:23 AM', '1'),
(10, '1', '01-05-2022', '', '96000', 'Falak City Corporate', 'FCC', NULL, NULL, NULL, '2', '8', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-29', '04:42:23 PM', '1', '2021-10-26', '03:10:54 PM', '1'),
(11, '1', NULL, NULL, NULL, 'Plot Bahria Town', 'Plot Bahria Town', NULL, NULL, NULL, '2', '8', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-29', '04:42:43 PM', '1', '2021-06-30', '11:29:33 AM', '1'),
(12, '1', NULL, NULL, NULL, 'Plot # 85 New Nazimabad', 'Plot # 85 New Nazimabad', NULL, NULL, NULL, '2', '8', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-29', '04:43:09 PM', '1', '2021-11-01', '10:58:51 AM', '1'),
(13, '1', NULL, NULL, NULL, 'Plot Taufiq Bahria Town', 'Plot Taufiq Bahria Town', NULL, NULL, NULL, '2', '8', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-29', '04:43:38 PM', '1', '2021-06-30', '11:29:43 AM', '1'),
(14, '1', NULL, NULL, NULL, 'Plot Saleem Bahria Sports City', 'PSBSC', NULL, NULL, NULL, '2', '8', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-29', '04:44:14 PM', '1', '2021-06-30', '11:29:48 AM', '1'),
(15, '1', NULL, NULL, NULL, 'Plot DHA Multan', 'Plot DHA Multan', NULL, NULL, NULL, '2', '8', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-29', '04:44:41 PM', '1', '2021-06-30', '11:29:53 AM', '1'),
(16, '1', NULL, NULL, NULL, 'Plot New Deal Bahria Town 125 ', 'PNDBT 125', NULL, NULL, NULL, '2', '8', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-29', '04:45:34 PM', '1', '2021-06-30', '11:29:57 AM', '1'),
(17, '1', NULL, NULL, NULL, 'Plot Ahsan City Garden', 'Plot Ahsan City', NULL, NULL, NULL, '2', '8', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-29', '04:46:03 PM', '1', '2021-11-01', '10:59:12 AM', '1'),
(18, '1', NULL, NULL, NULL, 'Plot # 431 New Nazimabad', 'Plot # 431', NULL, NULL, NULL, '2', '8', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-29', '04:46:24 PM', '1', '2021-11-01', '10:58:44 AM', '1'),
(19, '1', '01-05-2022', '', '105209', 'Flat Ranchorline Sale', 'Flat Ranchorline Sale', NULL, NULL, NULL, '2', '8', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-29', '04:46:49 PM', '1', '2021-10-26', '03:11:03 PM', '1'),
(20, '1', NULL, NULL, NULL, 'Plot 34 Block C New Nazimabad', 'Plot # 34', NULL, NULL, NULL, '2', '8', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-29', '04:47:16 PM', '1', '2021-11-01', '10:59:01 AM', '1'),
(21, '1', NULL, NULL, NULL, 'Plot Al Burhan City SGD ', 'Plot Al Burhan City', NULL, NULL, NULL, '2', '8', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-29', '04:48:17 PM', '1', '2021-11-01', '10:51:10 AM', '1'),
(22, '1', '01-05-2022', '4213400', '', 'Plot 2 Acre Kotri', 'Plot 2 Acre Kotri', NULL, NULL, NULL, '2', '8', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-29', '04:56:54 PM', '1', '2021-10-26', '01:47:09 PM', '1'),
(23, '1', '01-05-2022', '7500000', '', 'Talha Plot 416 New Nazimabad', 'Talha Plot 416 New Nazimabad', NULL, NULL, NULL, '2', '8', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-29', '04:57:37 PM', '1', '2021-06-30', '11:30:30 AM', '1'),
(25, '1', NULL, NULL, NULL, 'C # AGT-777-21[Tau/Alhabib,Lentils,@640,3Fcl,Bulk', 'C # AGT-777-21', NULL, NULL, NULL, '1', '1,6', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-29', '05:08:05 PM', '1', '2021-06-30', '11:23:40 AM', '1'),
(27, '1', NULL, NULL, NULL, 'LC By Others', 'LC By Others', NULL, NULL, NULL, '1', '1,5', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-30', '11:20:58 AM', '1', '2021-06-30', '11:22:25 AM', '1'),
(31, '1', NULL, NULL, NULL, 'Purchase / Sale KCP', 'P/S KCP', NULL, NULL, NULL, '1', '3,10', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-06-30', '11:38:07 AM', '1', '2022-03-17', '06:00:18 PM', '1'),
(33, '1', NULL, NULL, NULL, 'Muhammadi Traders', 'MT', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', '', NULL, NULL, NULL, NULL, 'true', '2021-07-01', '10:58:42 AM', '1', '2021-07-01', '11:01:20 AM', '1'),
(34, '1', '01-05-2022', '13438058.11', '', 'Nafees Traders Local Purchase / Sale', 'NT L P/S', '', '', 'Rawalpindi', '1', '2,20', '', '', '', '2', '1', NULL, NULL, NULL, NULL, 'true', '2021-07-01', '11:02:42 AM', '1', '2021-09-27', '02:39:17 PM', '1'),
(35, '1', '01-05-2022', '', '114096.42', 'Sajjad Bakali', 'SB', NULL, NULL, NULL, '1', '2,19', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-01', '11:05:01 AM', '1', NULL, NULL, NULL),
(36, '1', '01-05-2022', '', '158488.26', 'Noor Muhammad', 'NM', NULL, NULL, NULL, '1', '2,19', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-01', '11:05:29 AM', '1', NULL, NULL, NULL),
(37, '1', NULL, NULL, NULL, 'Khurram Bhattra ', 'KB', NULL, NULL, NULL, '1', '2,19', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-01', '11:06:13 AM', '1', NULL, NULL, NULL),
(38, '4', '01-05-2022', '15537570.17', '', 'Classic Broker', 'CB', '0302-2666162', '', 'New Challi', '3', '22,19', '', '', '', '3', '2,1', NULL, NULL, NULL, NULL, 'true', '2021-07-01', '11:06:42 AM', '1', '2021-10-04', '05:37:44 PM', '1'),
(39, '1', '01-05-2022', '', '3731823.57', 'Import Khaliq ', 'IK', NULL, NULL, NULL, '1', '2,21', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-01', '11:16:57 AM', '1', NULL, NULL, NULL),
(40, '1', '01-05-2022', '677245', '', 'Taufiq/UBL', 'Tau/UBL', NULL, NULL, NULL, '1', '12,15', '', '', '', '5', NULL, NULL, NULL, '1', NULL, 'true', '2021-07-01', '11:53:52 AM', '1', '2021-07-03', '11:21:38 AM', '1'),
(41, '1', '01-05-2022', '15704578.68', '', 'Taufiq/Meezan', 'Tau/Mee', NULL, NULL, NULL, '1', '12,15', '', '', '', '5', NULL, NULL, NULL, '1', NULL, 'true', '2021-07-01', '11:57:33 AM', '1', '2021-07-03', '11:21:35 AM', '1'),
(42, '1', '01-05-2022', '120800', '', 'TaufiqSana/Meezan', 'T/S Meezan', NULL, NULL, NULL, '1', '12,16', '', '', '', '5', NULL, NULL, NULL, '1', NULL, 'true', '2021-07-01', '03:41:58 PM', '1', '2021-07-03', '11:21:28 AM', '1'),
(43, '1', '01-05-2022', '4659152.32', '', 'Taufiq/Alfalah', 'Tau/Alfalah', NULL, NULL, NULL, '1', '12,15', '', '', '', '5', NULL, NULL, NULL, '1', NULL, 'true', '2021-07-01', '03:43:54 PM', '1', '2021-07-03', '11:21:23 AM', '1'),
(44, '1', '01-05-2022', '1294461.76', '', 'Taufiq/Askari', 'Tau/Askari', NULL, NULL, NULL, '1', '12,15', '', '', '', '5', NULL, NULL, NULL, '1', NULL, 'true', '2021-07-01', '03:44:20 PM', '1', '2021-07-03', '11:21:18 AM', '1'),
(45, '1', '01-05-2022', '85623.99', '', 'Taufiq/JS', 'Tau/JS', NULL, NULL, NULL, '1', '12,15', '', '', '', '5', NULL, NULL, NULL, '1', NULL, 'true', '2021-07-01', '03:44:55 PM', '1', '2021-07-03', '11:21:11 AM', '1'),
(46, '1', '01-05-2022', '511896.06', '', 'Taufiq/MCB', 'Tau/MCB', NULL, NULL, NULL, '1', '12,15', '', '', '', '5', NULL, NULL, NULL, '1', NULL, 'true', '2021-07-01', '03:45:16 PM', '1', '2021-07-03', '11:21:07 AM', '1'),
(47, '1', '01-05-2022', '25917.23', '', 'Gulf/Meezan', 'Gulf/Mee', NULL, NULL, NULL, '1', '12,14', '', '', '', '5', NULL, NULL, NULL, '3', NULL, 'true', '2021-07-01', '03:46:35 PM', '1', '2021-07-03', '11:20:58 AM', '1'),
(48, '1', NULL, NULL, NULL, 'Gulf/Al-Habib', 'Gulf/Al-Habib', NULL, NULL, NULL, '1', '12,14', '', '', '', '5', NULL, NULL, NULL, '3', NULL, 'true', '2021-07-01', '03:47:09 PM', '1', '2021-07-03', '11:21:02 AM', '1'),
(49, '1', NULL, NULL, NULL, 'Gulf/Alfalah', 'Gulf/Alfalah', NULL, NULL, NULL, '1', '12,14', '', '', '', '5', NULL, NULL, NULL, '3', NULL, 'true', '2021-07-01', '03:47:36 PM', '1', '2021-07-03', '11:20:54 AM', '1'),
(50, '1', NULL, NULL, NULL, 'Gulf/MCB', 'Gulf/MCB', NULL, NULL, NULL, '1', '12,14', '', '', '', '5', NULL, NULL, NULL, '3', NULL, 'true', '2021-07-01', '03:48:01 PM', '1', '2021-07-03', '11:20:50 AM', '1'),
(51, '1', NULL, NULL, NULL, 'Gulf/Faysal', 'Gulf/Faysal', NULL, NULL, NULL, '1', '12,14', '', '', '', '5', NULL, NULL, NULL, '3', NULL, 'true', '2021-07-01', '03:48:39 PM', '1', '2021-07-03', '11:20:31 AM', '1'),
(52, '1', NULL, NULL, NULL, 'Gulf/MIB', 'Gulf/MIB', NULL, NULL, NULL, '1', '12,14', '', '', '', '5', NULL, NULL, NULL, '3', NULL, 'true', '2021-07-01', '03:49:23 PM', '1', '2021-07-03', '11:20:43 AM', '1'),
(53, '1', NULL, NULL, NULL, 'Gulf/UBL', 'Gulf/UBL', NULL, NULL, NULL, '1', '12,14', '', '', '', '5', NULL, NULL, NULL, '3', NULL, 'true', '2021-07-01', '03:49:50 PM', '1', '2021-07-03', '11:20:39 AM', '1'),
(54, '1', '01-05-2022', '257289.28', '', 'Horizons/MIB', 'Horizons/MIB', NULL, NULL, NULL, '1', '12,13', '', '', '', '5', NULL, NULL, NULL, '2', NULL, 'true', '2021-07-01', '03:51:14 PM', '1', '2021-07-03', '11:20:10 AM', '1'),
(55, '1', '01-05-2022', '862960', '', 'Horizons/Alfalah', 'Horizons/Alfalah', NULL, NULL, NULL, '1', '12,13', '', '', '', '5', NULL, NULL, NULL, '2', NULL, 'true', '2021-07-01', '03:52:03 PM', '1', '2021-07-03', '11:20:04 AM', '1'),
(56, '1', '01-05-2022', '1728088', '', 'Horizons/BankIslami', 'Horizons/BankIslami', NULL, NULL, NULL, '1', '12,13', '', '', '', '5', NULL, NULL, NULL, '2', NULL, 'true', '2021-07-01', '03:52:44 PM', '1', '2021-07-03', '11:19:57 AM', '1'),
(57, '1', '01-05-2022', '422259', '', 'Horizons/Al-Habib', 'Horizons/Al-Habib', NULL, NULL, NULL, '1', '12,13', '', '', '', '5', NULL, NULL, NULL, '2', NULL, 'true', '2021-07-01', '03:53:17 PM', '1', '2021-07-03', '11:19:52 AM', '1'),
(58, '1', '01-05-2022', '315086.65', '', 'Horizons/Faysal', 'Horizons/Faysal', NULL, NULL, NULL, '1', '12,13', '', '', '', '5', NULL, NULL, NULL, '2', NULL, 'true', '2021-07-01', '03:55:40 PM', '1', '2021-07-03', '11:19:48 AM', '1'),
(59, '1', '01-05-2022', '22659300.97', '', 'Horizons/Meezan', 'Horizons/Meezan', NULL, NULL, NULL, '1', '12,13', '', '', '', '5', NULL, NULL, NULL, '2', NULL, 'true', '2021-07-01', '03:56:11 PM', '1', '2021-07-03', '11:19:40 AM', '1'),
(60, '1', '01-05-2022', '495209', '', 'Horizons/UBL', 'Horizons/UBL', NULL, NULL, NULL, '1', '12,13', '', '', '', '5', NULL, NULL, NULL, '2', NULL, 'true', '2021-07-01', '03:56:34 PM', '1', '2021-07-03', '11:19:35 AM', '1'),
(61, '1', '01-05-2022', '711357.86', '', 'Amin MCB', 'Amin MCB', NULL, NULL, NULL, '1', '12,16', '', '', '', '5', NULL, NULL, NULL, '4', NULL, 'true', '2021-07-01', '06:21:15 PM', '1', '2021-07-03', '11:19:29 AM', '1'),
(64, '3', '01-05-2022', '1492967', '', 'Indenting Expenses', 'IE', NULL, NULL, NULL, '', '', '', '', '', '7', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-02', '11:41:09 AM', '1', NULL, NULL, NULL),
(65, '3', '01-05-2022', '41367.93', '', 'General Expenses', 'GE', NULL, NULL, NULL, '', '', '', '', '', '7', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-02', '11:41:29 AM', '1', NULL, NULL, NULL),
(67, '5', '01-05-2022', '', '40587426.33', 'Profit & Loss Account', 'P-L A/C', NULL, NULL, NULL, '', '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-02', '11:43:05 AM', '1', NULL, NULL, NULL),
(69, '4', NULL, NULL, NULL, 'Loan Payables', 'LP', NULL, NULL, NULL, '4', '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-02', '11:45:49 AM', '1', NULL, NULL, NULL),
(73, '4', NULL, NULL, NULL, 'Irfan Abbasi', 'Irfan Abbasi', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-02', '11:55:51 AM', '1', NULL, NULL, NULL),
(74, '4', NULL, NULL, NULL, 'Hassan Traders', 'HT', NULL, NULL, NULL, '3', '22,18', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-02', '11:56:25 AM', '1', NULL, NULL, NULL),
(75, '2', '01-05-2022', '', '107368268.15', 'Rafiq Capital Account', 'RCA', NULL, NULL, NULL, '', '32', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-02', '11:58:42 AM', '1', '2022-03-24', '11:48:05 AM', '3'),
(76, '2', '01-05-2022', '', '139155073.26', 'Saleem Capital Account', 'SCA', NULL, NULL, NULL, '', '32', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-02', '11:58:56 AM', '1', '2021-09-27', '04:46:25 PM', '1'),
(78, '4', '01-05-2022', '2131540', '', 'Saleem Moulana', 'SM', NULL, NULL, NULL, '3', '22,23', '', '', '', '6', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '11:29:10 AM', '1', NULL, NULL, NULL),
(79, '4', '01-05-2022', '183940', '', 'Saleem Patni', 'SP', NULL, NULL, NULL, '3', '22,23', '', '', '', '6', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '11:29:37 AM', '1', NULL, NULL, NULL),
(80, '3', '01-05-2022', '74500', '', 'Godown Expenses', 'GE', NULL, NULL, NULL, '', '25', '', '', '', '7', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '12:25:07 PM', '1', NULL, NULL, NULL),
(81, '3', '01-05-2022', '', '396353', 'Baloch Godown ', 'BG', NULL, NULL, NULL, '', '25', '', '', '', '7', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '12:25:48 PM', '1', NULL, NULL, NULL),
(82, '3', '01-05-2022', '7698', '', 'Weight Charges ', 'WC', NULL, NULL, NULL, '', '25', '', '', '', '7', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '12:26:18 PM', '1', NULL, NULL, NULL),
(83, '1', NULL, NULL, NULL, 'Zakaria Trading & Co.', 'ZT & Co', '+92 321 8220444', '', 'Karachi', '1', '2,21', '', '', '', '2', '', NULL, NULL, NULL, NULL, 'true', '2021-07-03', '03:16:20 PM', '1', '2021-09-23', '05:39:24 PM', '1'),
(84, '1', '01-05-2022', '85291', '', 'Hablani Enterprises', 'HE', '+92 300 8473371', '', 'Karachi', '1', '2,20', '', '', '', '2', '', NULL, NULL, NULL, NULL, 'true', '2021-07-03', '03:47:03 PM', '1', '2021-09-23', '05:40:31 PM', '1'),
(85, '1', NULL, NULL, NULL, 'Nafees Traders', 'NT', '+92 321 5657400', '', 'Rawalpindi', '1', '2,20', '', '', '', '2', '', NULL, NULL, NULL, NULL, 'true', '2021-07-03', '03:48:02 PM', '1', '2021-09-23', '05:41:02 PM', '1'),
(86, '1', '01-05-2022', '', '1303100.43', 'Zulfiqar Dayala', 'ZD', '+92 312 0019861', '', 'Jodia Bazar Karachi', '1', '2,21', '', '', '', '2', '', NULL, NULL, NULL, NULL, 'true', '2021-07-03', '03:49:54 PM', '1', '2021-09-23', '05:41:49 PM', '1'),
(87, '4', '01-05-2022', '871608', '', 'Dawood Khan', 'DK', NULL, NULL, NULL, '3', '22,23', '', '', '', '6', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '03:52:44 PM', '1', NULL, NULL, NULL),
(88, '4', '01-05-2022', '435849', '', 'Abrar Hussain', 'AH', NULL, NULL, NULL, '3', '22,23', '', '', '', '6', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '03:54:17 PM', '1', NULL, NULL, NULL),
(89, '4', '01-05-2022', '', '39268', 'Arif Muhammad', 'AM', NULL, NULL, NULL, '3', '22,23', '', '', '', '6', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '03:54:46 PM', '1', NULL, NULL, NULL),
(90, '4', '01-05-2022', '', '2310', 'Muhammad Zaid Qazi', 'ZQ', NULL, NULL, NULL, '3', '22,23', '', '', '', '6', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '03:56:02 PM', '1', '2022-05-16', '04:31:43 PM', '4'),
(91, '4', NULL, NULL, NULL, 'Faizan Moulana', 'Faizan Moulana', '0302-2177956', '', 'Hawksbay', '3', '22,23', '', '', '', '6', NULL, NULL, NULL, '2', NULL, 'true', '2021-07-03', '03:57:32 PM', '1', '2021-09-27', '01:21:03 PM', '1'),
(92, '4', '01-05-2022', '', '5051', 'Faizan Hanif ', 'FH', NULL, NULL, NULL, '3', '22,23', '', '', '', '6', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '04:02:09 PM', '1', NULL, NULL, NULL),
(93, '4', '01-05-2022', '34943', '', 'Kashif Hussain', 'KH', NULL, NULL, NULL, '3', '22,23', '', '', '', '6', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '04:07:47 PM', '1', NULL, NULL, NULL),
(94, '4', '01-05-2022', '33444', '', 'Daniyal Memon', 'DM', NULL, NULL, NULL, '3', '22,23', '', '', '', '6', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '04:08:11 PM', '1', NULL, NULL, NULL),
(95, '1', '01-05-2022', '14148972.62', '', 'Miscellaneous Receivable', 'MR ', NULL, NULL, NULL, '1', '2,21', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '04:12:55 PM', '1', '2021-07-03', '06:00:14 PM', '1'),
(96, '1', '01-05-2022', '421704.7', '', 'Shares Account', 'SA', NULL, NULL, NULL, '1', '2,26', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '04:15:18 PM', '1', '2021-09-27', '05:05:46 PM', '1'),
(97, '1', '01-05-2022', '2303763.9', '', 'Rizwan A. Sattar', 'RS', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '04:16:33 PM', '1', '2022-05-23', '10:30:34 AM', '5'),
(98, '4', '01-05-2022', '', '17722.56', 'Munaf Siddique', 'MS', NULL, NULL, NULL, '3', '22,29', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '05:01:18 PM', '1', '2021-07-31', '12:29:56 PM', '1'),
(99, '1', '01-05-2022', '6561811.22', '', 'Time Securities', 'TS', NULL, NULL, NULL, '1', '2,26', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '05:59:22 PM', '1', NULL, NULL, NULL),
(100, '1', '01-05-2022', '12632', '', 'Al Haq Impex Pindi', 'AHIP', '+92 345 5070007', '', 'Rawalpindi', '1', '2,20', '', '', '', '2', '', NULL, NULL, NULL, NULL, 'true', '2021-07-03', '06:09:08 PM', '1', '2021-09-23', '05:42:39 PM', '1'),
(101, '1', '01-05-2022', '87304', '', 'Madina Traders Pindi', 'MTP', '+92 333 5553698', '', 'Rawalpindi', '1', '2,20', '', '', '', '2', '', NULL, NULL, NULL, NULL, 'true', '2021-07-03', '06:10:05 PM', '1', '2021-09-23', '05:43:26 PM', '1'),
(102, '1', '01-05-2022', '65789783.3', '', 'Ahmed Trading Pindi', 'ATP', '+92 331 8022212', '', 'Rawalpindi', '1', '2,20', '', '', '', '2', '', NULL, NULL, NULL, NULL, 'true', '2021-07-03', '06:10:59 PM', '1', '2021-09-23', '05:43:58 PM', '1'),
(104, '1', NULL, NULL, NULL, 'Shah Almi FSD (Naeem)', 'SA FSD N', '+92 321 9955000', '', 'Faisalabad', '1', '2,20', '', '', '', '2', '', NULL, NULL, NULL, NULL, 'true', '2021-07-03', '06:16:13 PM', '1', '2021-09-23', '05:45:55 PM', '1'),
(105, '1', '01-05-2022', '7920', '', 'Tariq Rahim Paracha & Co', 'TRP & Co', '+92 335 5003690', '', 'Rawalpindi', '1', '2,20', '', '', '', '2', '', NULL, NULL, NULL, NULL, 'true', '2021-07-03', '06:16:53 PM', '1', '2021-09-23', '05:46:27 PM', '1'),
(106, '1', NULL, NULL, NULL, 'Hafiz Shahzad', 'HS', NULL, NULL, NULL, '1', '2,19', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '06:17:17 PM', '1', NULL, NULL, NULL),
(108, '1', '01-05-2022', '29289395', '', 'Sadaf Traders HYD', 'ST HYD', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '06:18:50 PM', '1', NULL, NULL, NULL),
(109, '1', NULL, NULL, NULL, 'Saleem Landhi', 'SL', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '06:19:19 PM', '1', NULL, NULL, NULL),
(110, '1', NULL, NULL, NULL, 'Ghani & Sons HYD', 'G&S HYD', NULL, NULL, NULL, '1', '2,20', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '06:19:56 PM', '1', NULL, NULL, NULL),
(111, '1', NULL, NULL, NULL, 'Imran Qasim', 'IQ', NULL, NULL, NULL, '1', '2,20', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '06:20:43 PM', '1', NULL, NULL, NULL),
(113, '1', NULL, NULL, NULL, 'Qadri Rice', 'QR', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '06:25:08 PM', '1', NULL, NULL, NULL),
(114, '1', NULL, NULL, NULL, 'MA Traders', 'MT', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '06:25:42 PM', '1', NULL, NULL, NULL),
(115, '1', NULL, NULL, NULL, 'Marhaba Traders HYD', 'MT HYD', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '06:26:23 PM', '1', NULL, NULL, NULL),
(116, '2', '01-05-2022', '500000', '', 'Prime Distribution', 'PD', NULL, NULL, NULL, '', '31', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-03', '06:38:18 PM', '1', NULL, NULL, NULL),
(117, '2', '01-05-2022', '5016000', '', 'Beauty Product', 'BP', NULL, NULL, NULL, '', '31', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-19', '04:50:27 PM', '1', NULL, NULL, NULL),
(118, '4', '01-05-2022', '100000', '', 'Kashif Fazal', 'KF', NULL, NULL, NULL, '3', '22,29', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-26', '06:43:58 PM', '1', NULL, NULL, NULL),
(119, '1', NULL, NULL, NULL, 'Kamran Traders Sukkur', 'KTS ', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-26', '06:44:58 PM', '1', NULL, NULL, NULL),
(120, '1', '01-05-2022', '240000', '', 'Ghani Mamoo', 'GM', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-26', '06:58:57 PM', '1', '2021-10-26', '12:31:41 PM', '1'),
(121, '1', NULL, NULL, NULL, 'SSD Enterprises ( Vijay)', 'SSD E V', NULL, NULL, NULL, '1', '2,20', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-26', '07:00:40 PM', '1', NULL, NULL, NULL),
(122, '1', NULL, NULL, NULL, 'Yasir HYD', 'Y HYD', NULL, NULL, NULL, '1', '2,20', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-26', '07:01:21 PM', '1', NULL, NULL, NULL),
(123, '1', '01-05-2022', '779978', '', 'Agro Products', 'AP', NULL, NULL, NULL, '1', '2,20', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-26', '07:01:56 PM', '1', NULL, NULL, NULL),
(124, '1', '01-05-2022', '', '7839572.8', 'Mukhtiar Peshawar', 'MP', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '03:31:01 PM', '1', NULL, NULL, NULL),
(125, '1', NULL, NULL, NULL, 'Afzal Traders Nanakwara', 'ATN', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '03:36:56 PM', '1', NULL, NULL, NULL),
(126, '1', '01-05-2022', '50000', '', 'RJ Traders', 'RT', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '03:37:26 PM', '1', NULL, NULL, NULL),
(127, '1', '01-05-2022', '', '1204621', 'Madina Height Rent A/c', 'MHR', NULL, NULL, NULL, '2', '8', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '03:41:19 PM', '1', '2021-11-01', '10:58:35 AM', '1'),
(128, '1', NULL, NULL, NULL, 'A Quddus C/O NT ', 'A Q c/o NT ', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:01:57 PM', '1', NULL, NULL, NULL),
(129, '1', NULL, NULL, NULL, 'Minar & Co Ahmed Sher ', 'M & C AS ', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:02:49 PM', '1', NULL, NULL, NULL),
(130, '1', '01-05-2022', '', '36000', 'Irfan Dall Mill HYD (Mushtaq)', 'IDM Hyd', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:04:34 PM', '1', NULL, NULL, NULL),
(131, '1', '01-05-2022', '96355.74', '', 'Zeeshan Chakki', 'ZC ', NULL, NULL, NULL, '1', '2,19', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:05:13 PM', '1', '2021-08-05', '12:53:59 PM', '1'),
(132, '4', '01-05-2022', '', '6402288.8', 'Claim A/C ', 'C A/c', NULL, NULL, NULL, '3', '22,29', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:06:20 PM', '1', NULL, NULL, NULL),
(133, '4', '01-05-2022', '281539.07', '', 'Marzuk Agri', 'MA', NULL, NULL, NULL, '3', '22,18', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:07:17 PM', '1', NULL, NULL, NULL),
(134, '1', '01-05-2022', '1970000', '', 'Naveed Lodhi Tailor', 'NLT ', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:09:33 PM', '1', '2022-05-23', '10:21:33 AM', '5'),
(135, '4', '01-05-2022', '', '262855.58', 'Fahim Broker HYD', 'FB HYD', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:10:33 PM', '1', NULL, NULL, NULL),
(136, '4', '01-05-2022', '', '1609963', 'Saleem Keval', 'SK', NULL, NULL, NULL, '3', '22,18', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:14:36 PM', '1', NULL, NULL, NULL),
(137, '4', NULL, NULL, NULL, 'Indo Sino', 'Is', NULL, NULL, NULL, '3', '22,18', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:15:10 PM', '1', NULL, NULL, NULL),
(138, '1', '01-05-2022', '563930.21', '', 'Zain Enterprises', 'ZE', NULL, NULL, NULL, '1', '2,20', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:16:35 PM', '1', NULL, NULL, NULL),
(139, '4', NULL, NULL, NULL, 'EFU Insurance', 'Efu I', NULL, NULL, NULL, '3', '22,29', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:19:36 PM', '1', NULL, NULL, NULL),
(140, '1', NULL, NULL, NULL, 'New Kohistan Dall Mill', 'NK DM', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:21:19 PM', '1', NULL, NULL, NULL),
(141, '1', '01-05-2022', '4491338', '', 'Madina Dall Mill', 'MDM', NULL, NULL, NULL, '1', '2,20', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:22:01 PM', '1', NULL, NULL, NULL),
(142, '1', NULL, NULL, NULL, 'Islamia Dall Mill (Haroon)', 'IDM H', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:22:43 PM', '1', NULL, NULL, NULL),
(143, '4', '01-05-2022', '', '34616', 'M Hannan Broker FSD', 'MHB Fsd', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:23:33 PM', '1', NULL, NULL, NULL),
(144, '1', '01-05-2022', '', '2050811.4', 'M Ali & Co FSD (Gulshan Trading)', 'M Ali & Co Fsd', NULL, NULL, NULL, '1', '2,20', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:24:42 PM', '1', '2022-05-13', '10:28:21 AM', '4'),
(145, '4', NULL, NULL, NULL, 'Mariam Dall Mill', 'MDM', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:25:19 PM', '1', NULL, NULL, NULL),
(146, '1', '01-05-2022', '1572548.87', '', 'Shahid Dullewala', 'SD', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:26:01 PM', '1', NULL, NULL, NULL),
(147, '1', '01-05-2022', '571941.43', '', 'Kohinoor Rice Mill / Green Field (Naresh)', 'KRM', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:27:18 PM', '1', NULL, NULL, NULL),
(148, '1', NULL, NULL, NULL, 'Zakaria Moosa Traders Sukkur', 'ZMT', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:27:59 PM', '1', NULL, NULL, NULL),
(149, '1', '01-05-2022', '2535185.37', '', 'Al Qadir Dall Mill', 'AQDM', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:28:29 PM', '1', NULL, NULL, NULL),
(150, '1', NULL, NULL, NULL, 'Haider Dall Mill SGD', 'HDM SGD', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:31:05 PM', '1', NULL, NULL, NULL),
(151, '1', NULL, NULL, NULL, 'Islam Dall Mill (Naveed Dulle Wala)', 'IDM (ND)', NULL, NULL, NULL, '1', '2,20', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:43:49 PM', '1', NULL, NULL, NULL),
(152, '1', NULL, NULL, NULL, 'Rafi C/O NT', 'R C/o NT', NULL, NULL, NULL, '1', '2,21', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:45:20 PM', '1', NULL, NULL, NULL),
(153, '1', NULL, NULL, NULL, 'Makki Madni', 'MM', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:52:57 PM', '1', NULL, NULL, NULL),
(154, '1', NULL, NULL, NULL, 'Irfan Allied', 'IA', NULL, NULL, NULL, '1', '2,20', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:56:03 PM', '1', NULL, NULL, NULL),
(155, '1', NULL, NULL, NULL, 'Pak Traders Gujar Khan', 'PTGK', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '04:56:40 PM', '1', NULL, NULL, NULL),
(156, '4', '01-05-2022', '', '88397', 'Shumooeel C/O Zubair Ashrafi', 'S c/o ZA', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '05:17:24 PM', '1', NULL, NULL, NULL),
(157, '1', NULL, NULL, NULL, 'Faisal Usman Paracha', 'FUP', NULL, NULL, NULL, '1', '2,20', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '05:18:48 PM', '1', NULL, NULL, NULL),
(158, '1', NULL, NULL, NULL, 'Al Imran Corporation (Aman)', 'AIC A', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '05:22:48 PM', '1', NULL, NULL, NULL),
(159, '4', '01-05-2022', '', '6300', 'Raheel Broker C/O Tahir Broker', 'RB c/o TB', NULL, NULL, NULL, '3', '22,24,2,17,19', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '05:35:25 PM', '1', '2022-05-26', '10:34:36 AM', '4'),
(160, '1', NULL, NULL, NULL, 'Karam Khan', 'KK', NULL, NULL, NULL, '1', '2,20', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '05:36:32 PM', '1', NULL, NULL, NULL),
(162, '1', NULL, NULL, NULL, 'AS International KHI', 'AS I khi', NULL, NULL, NULL, '1', '2,17', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-27', '05:41:57 PM', '1', NULL, NULL, NULL),
(163, '1', NULL, NULL, NULL, 'Deal-01-21 KCP', 'Deal-01-21 ', NULL, NULL, NULL, '1', '3,9,33', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:13:55 AM', '1', '2021-07-30', '05:17:59 PM', '1'),
(165, '1', NULL, NULL, NULL, 'Deal-01-21 Lentils', 'Deal-01-21', NULL, NULL, NULL, '1', '3,9,34', '', '', '', '4', NULL, NULL, 'true', NULL, NULL, NULL, '2021-07-28', '11:17:36 AM', '1', '2021-07-30', '05:18:25 PM', '1'),
(166, '1', NULL, NULL, NULL, 'Deal-01-21 YP', 'Deal-01-21 YP', NULL, NULL, NULL, '1', '3,9,35', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:19:28 AM', '1', '2021-07-30', '05:18:32 PM', '1'),
(167, '4', NULL, NULL, NULL, 'Mol Enterprises', 'ME', '+92 336 8269500', '', 'Karachi', '3', '22,18', '', '', '', '1', '', NULL, NULL, NULL, NULL, 'true', '2021-07-28', '11:24:32 AM', '1', '2021-09-23', '05:45:21 PM', '1'),
(168, '4', NULL, NULL, NULL, 'Hanif Traders', 'HT', NULL, NULL, NULL, '3', '22,18', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:25:01 AM', '1', NULL, NULL, NULL),
(169, '4', NULL, NULL, NULL, 'Jahangir Broker', 'JB', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:25:59 AM', '1', NULL, NULL, NULL),
(170, '1', '01-05-2022', '6031275', '', 'Mobile Talha', 'MT', NULL, NULL, NULL, '1', '2,21', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:26:23 AM', '1', NULL, NULL, NULL),
(171, '1', '01-05-2022', '', '34300', 'Afzal Dubai', 'AD', NULL, NULL, NULL, '1', '2,21', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:26:40 AM', '1', NULL, NULL, NULL),
(172, '1', '01-05-2022', '2528475.39', '', 'Amin Sattar', 'AS', '', '', '', '1', '2,21', '', '', '', '2', '3', NULL, NULL, NULL, NULL, 'true', '2021-07-28', '11:27:25 AM', '1', '2021-10-04', '06:51:40 PM', '1'),
(173, '1', NULL, NULL, NULL, 'Jawaid Sattar', 'JS', NULL, NULL, NULL, '1', '2,21', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:27:45 AM', '1', NULL, NULL, NULL),
(174, '1', NULL, NULL, NULL, 'Inter Market (Adeel)', 'Im A', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:28:34 AM', '1', NULL, NULL, NULL),
(175, '1', NULL, NULL, NULL, 'Al Tawakal Bilal', 'AT B', NULL, NULL, NULL, '1', '2,19', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:28:59 AM', '1', NULL, NULL, NULL),
(176, '1', NULL, NULL, NULL, 'Tariq Traders KHI', 'TT K', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:29:30 AM', '1', NULL, NULL, NULL),
(177, '1', NULL, NULL, NULL, 'Pending Online', 'PO', NULL, NULL, NULL, '1', '2,21', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:29:47 AM', '1', NULL, NULL, NULL),
(178, '4', '01-05-2022', '329940.72', '', 'Agro Alliance', 'AA', NULL, NULL, NULL, '3', '22,18', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:30:28 AM', '1', NULL, NULL, NULL),
(179, '2', '01-05-2022', '1200000', '', 'Investment Dubai (Afzal)', 'ID A', NULL, NULL, NULL, '', '31', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:35:03 AM', '1', NULL, NULL, NULL),
(180, '1', '01-05-2022', '100000', '', 'Ali C/O Altaf Mamoo', 'A c/o AM', NULL, NULL, NULL, '1', '2,21', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:35:46 AM', '1', NULL, NULL, NULL),
(181, '1', '01-05-2022', '21627', '', 'Faizan Amin', 'FA', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:36:40 AM', '1', '2022-03-22', '02:14:46 PM', '3'),
(182, '1', '01-05-2022', '', '19957', 'PP Bags', 'PP Bags', NULL, NULL, NULL, '1', '36', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:39:20 AM', '1', NULL, NULL, NULL),
(183, '1', NULL, NULL, NULL, 'Godown HM Paracha Multan', 'Godown HM', NULL, NULL, NULL, '1', '2,37', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:41:25 AM', '1', NULL, NULL, NULL),
(184, '1', NULL, NULL, NULL, 'Godown Bilal Paracha FSD', 'Godown Bilal', NULL, NULL, NULL, '1', '2,37', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:41:48 AM', '1', NULL, NULL, NULL),
(185, '1', NULL, NULL, NULL, 'Godown Khaliq Traders Pindi', 'Godown KT', NULL, NULL, NULL, '1', '2,37', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:42:17 AM', '1', '2021-07-28', '11:45:19 AM', '1'),
(186, '1', NULL, NULL, NULL, 'Godown A Basit GK', 'Godown A B', NULL, NULL, NULL, '1', '2,37', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:44:23 AM', '1', NULL, NULL, NULL),
(187, '1', NULL, NULL, NULL, 'Godown Umair Paracha Quetta', 'Godown UP', NULL, NULL, NULL, '1', '2,37', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-28', '11:44:58 AM', '1', NULL, NULL, NULL),
(188, '1', NULL, NULL, NULL, 'Deal-01-2021 DCP', 'Deal-01-2021 DCP', NULL, NULL, NULL, '1', '3,9,38', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-30', '12:01:20 PM', '1', '2021-07-30', '05:19:26 PM', '1'),
(189, '1', NULL, NULL, NULL, 'JK Dall Mill', 'JK DM', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-31', '10:53:37 AM', '1', NULL, NULL, NULL),
(190, '1', NULL, NULL, NULL, 'Pulses Plus International Noman', 'PPI N', NULL, NULL, NULL, '1', '2,20', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-31', '11:01:09 AM', '1', NULL, NULL, NULL),
(191, '1', NULL, NULL, NULL, 'Local Purchase Desi Australia', 'LPDA', NULL, NULL, NULL, '1', '3,39', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-07-31', '11:42:23 AM', '1', NULL, NULL, NULL),
(192, '4', NULL, NULL, NULL, 'Haji Sattar Dullewala', 'HSDW', NULL, NULL, NULL, '3', '22,18', '', '', '', '1', '2', NULL, NULL, NULL, NULL, 'true', '2021-07-31', '11:45:50 AM', '1', '2021-07-31', '12:27:47 PM', '1'),
(193, '1', NULL, NULL, NULL, 'Self', 'Self', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', '', NULL, NULL, NULL, NULL, 'true', '2021-07-31', '11:47:44 AM', '1', '2021-07-31', '12:27:03 PM', '1'),
(194, '1', NULL, NULL, NULL, 'Imran Sufi', 'IS', NULL, NULL, NULL, '1', '2,20', '', '', '', '2', '', NULL, NULL, NULL, NULL, 'true', '2021-07-31', '11:57:19 AM', '1', '2021-07-31', '12:27:22 PM', '1'),
(195, '4', '01-05-2022', '', '6438', 'Sohail Broker', 'SB', NULL, NULL, NULL, '3', '22,18', '', '', '', '1', '3', NULL, NULL, NULL, NULL, 'true', '2021-07-31', '12:18:36 PM', '1', '2021-07-31', '12:30:28 PM', '1'),
(196, '5', '01-05-2022', '', '1.7881393432617E-7', 'Retained Earning', 'RT', NULL, NULL, NULL, '', NULL, 'This is default account', '', '', '', NULL, 'true', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL),
(197, '1', NULL, NULL, NULL, 'C # Marzuk-263-21[Horiz/Mee,YP,Russia,@370,5Fcl,Bulk', 'C # Marzuk-263-21', NULL, NULL, NULL, '1', '1,6', '', 'true', '{\"item_ref_id\":[\"1\"],\"variety_ref_id\":[\"9\"],\"origin_ref_id\":[\"13\"]}', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-02', '12:20:48 PM', '1', '2021-08-02', '12:21:22 PM', '1'),
(198, '4', '01-05-2022', '', '63358', 'Market Committee', 'MC', NULL, NULL, NULL, '3', '22,29', '', '', '', '7', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-02', '12:24:31 PM', '1', NULL, NULL, NULL),
(199, '1', NULL, NULL, NULL, 'Local Purchase Yellow Peas', 'LPYP', NULL, NULL, NULL, '1', '3,39', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-05', '12:49:38 PM', '1', NULL, NULL, NULL),
(201, '1', NULL, NULL, NULL, 'Veraval Store Lea Market', 'VS LM', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '05:26:21 PM', '1', NULL, NULL, NULL),
(202, '4', '01-05-2022', '', '485289', 'Brokery A/c Rana Fawwad', 'B A/c RF', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '05:27:53 PM', '1', NULL, NULL, NULL),
(203, '1', '01-05-2022', '', '5442506.53', 'Trading A/c Rana Fawwad', 'T A/c RF', NULL, NULL, NULL, '1', '2,20', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '06:16:07 PM', '1', NULL, NULL, NULL),
(204, '1', '01-05-2022', '4408640', '', 'MM Dall Mill KHI (Habib Bhai)', 'MM Dall', NULL, NULL, NULL, '1', '2,20', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '06:19:20 PM', '1', NULL, NULL, NULL),
(205, '1', NULL, NULL, NULL, 'Khalid Paracha FSD', 'KP FSD', NULL, NULL, NULL, '1', '2,20', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '06:19:53 PM', '1', NULL, NULL, NULL),
(206, '1', '01-05-2022', '45000', '', 'Zain New Khi', 'Z N khi', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '06:20:13 PM', '1', NULL, NULL, NULL),
(207, '1', '01-05-2022', '1771582', '', 'Anwer Bhai Ali Garh', 'A B AG', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '06:20:45 PM', '1', '2022-05-28', '10:58:24 AM', '4'),
(208, '1', NULL, NULL, NULL, 'Haji Malik Ramzan', 'HMR', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '06:21:23 PM', '1', NULL, NULL, NULL),
(209, '1', '01-05-2022', '1719340', '', 'SS Dall Mill (Shahid Bhai Liaquatabad)', 'SS Dall Mill', NULL, NULL, NULL, '1', '2,20', '', '', '', '2', '1,3', NULL, NULL, NULL, NULL, 'true', '2021-08-11', '06:23:12 PM', '1', '2021-08-13', '04:52:21 PM', '1'),
(210, '1', '01-05-2022', '279936', '', 'NS Rice Pulses', 'NS RP', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '06:23:36 PM', '1', NULL, NULL, NULL),
(211, '1', '01-05-2022', '', '51920', 'Shahid Lajawab', 'SL', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '06:26:01 PM', '1', NULL, NULL, NULL),
(212, '4', '01-05-2022', '', '41755', 'Shehroz Broker c/o Hussain Kaas KHI', 'SB c/o HK', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '06:27:14 PM', '1', NULL, NULL, NULL),
(213, '1', NULL, NULL, NULL, 'Jilani Dall Mill', 'JDM', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '06:27:47 PM', '1', NULL, NULL, NULL),
(215, '4', NULL, NULL, NULL, 'Asif Broker c/o Hussain Abdullah', 'AB c/o HA', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '06:31:43 PM', '1', NULL, NULL, NULL),
(216, '1', '01-05-2022', '622256', '', 'Ahmed Din Nimko Aligarh', 'AD N AGarh', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '06:32:34 PM', '1', NULL, NULL, NULL),
(217, '1', NULL, NULL, NULL, 'New Prince Food Products', 'NP FP', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '06:33:48 PM', '1', NULL, NULL, NULL),
(218, '4', NULL, NULL, NULL, 'Munaf Broker Jodia Bazar', 'MB JB', '', '', '', '3', '22,24', '', '', '', '3', '1', NULL, NULL, NULL, NULL, 'true', '2021-08-11', '06:34:48 PM', '1', '2021-10-04', '06:08:48 PM', '1'),
(219, '1', NULL, NULL, NULL, 'Allah Rakha Ali Garh', 'AR AG', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '06:35:20 PM', '1', NULL, NULL, NULL),
(220, '4', NULL, NULL, NULL, 'Bharat Broker HYD', 'BB HYD', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '06:35:48 PM', '1', NULL, NULL, NULL),
(221, '1', '01-05-2022', '9042', '', 'Zam Zam Dall Mill HYD (Haseeb)', 'Zam Zam DM', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '06:36:27 PM', '1', NULL, NULL, NULL),
(222, '1', NULL, NULL, NULL, 'Rana Latif c/o Fawwad Sargodha', 'RL c/o FS', NULL, NULL, NULL, '1', '2,20', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '06:38:09 PM', '1', NULL, NULL, NULL),
(223, '1', NULL, NULL, NULL, 'Ali Shaikhani Jodia Bazar', 'AS JB', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-11', '06:38:44 PM', '1', NULL, NULL, NULL),
(224, '1', NULL, NULL, NULL, 'Local Purchases USA KCP', 'LP USA KCP', NULL, NULL, NULL, '1', '3,39', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-20', '10:58:53 AM', '1', NULL, NULL, NULL),
(226, '4', '01-05-2022', '', '150975', 'Haris Paracha Pindi', 'HPP', NULL, NULL, NULL, '3', '22,18', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2021-08-20', '11:06:29 AM', '1', NULL, NULL, NULL),
(227, '4', '01-05-2022', '', '3342', 'Shehzad Paracha', 'SP', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', '', NULL, NULL, NULL, NULL, 'true', '2021-08-20', '11:07:54 AM', '1', '2021-08-20', '11:08:33 AM', '1'),
(228, '1', NULL, NULL, NULL, 'Tufail PDM', 'T PDM', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-15', '11:43:21 AM', '1', NULL, NULL, NULL),
(229, '1', '01-05-2022', '28866', '', 'Muhammad Musab c/o Irfan Alhabib', 'MM c/o I Alhabib', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-15', '12:11:38 PM', '1', NULL, NULL, NULL),
(231, '1', NULL, NULL, NULL, 'Hasnain Tasbi', 'HT', NULL, NULL, NULL, '1', '2,20', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-15', '02:22:54 PM', '1', NULL, NULL, NULL),
(233, '1', '01-05-2022', '1196650', '', 'Use Clothing', 'UC', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-15', '04:27:47 PM', '1', NULL, NULL, NULL),
(234, '1', '01-05-2022', '20420760', '', 'Memon Dairy Farm', 'MDF', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-15', '04:28:50 PM', '1', NULL, NULL, NULL),
(235, '4', '01-05-2022', '', '31091', 'Raza Broker', 'RB', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-15', '04:31:34 PM', '1', NULL, NULL, NULL),
(239, '4', '01-05-2022', '640000', '', 'Hassan Jandawala', 'HJ', NULL, NULL, NULL, '3', '22,18', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-16', '12:03:08 PM', '1', '2021-09-22', '06:18:35 PM', '1'),
(240, '4', NULL, NULL, NULL, 'Zubair Niazi', 'ZN', '', '', '', '3', '22,24', '', '', '', '3', '2', NULL, NULL, NULL, NULL, 'true', '2021-09-16', '12:04:49 PM', '1', '2021-09-22', '06:17:43 PM', '1'),
(241, '1', '01-05-2022', '220231.25', '', 'Iqbal Bhai', 'IB', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '11:52:42 AM', '1', NULL, NULL, NULL),
(242, '1', '01-05-2022', '', '4124650', 'Mushtaq Essani', 'ME', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '11:53:58 AM', '1', NULL, NULL, NULL),
(243, '4', '01-05-2022', '165355', '', 'Rashid Zaman Broker', 'RZB', NULL, NULL, NULL, '3', '22,24', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '11:54:49 AM', '1', NULL, NULL, NULL),
(244, '1', '01-05-2022', '', '1806872.63', 'Farzana Hanif ', 'FH', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '11:55:21 AM', '1', NULL, NULL, NULL),
(245, '1', '01-05-2022', '36347', '', 'Army Enterprises', 'AE', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '11:55:54 AM', '1', NULL, NULL, NULL),
(246, '4', '01-05-2022', '', '594534.42', 'Muhammad Arif A Aziz', 'MAAA', NULL, NULL, NULL, '3', '22,29', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '11:56:40 AM', '1', NULL, NULL, NULL),
(247, '4', '01-05-2022', '', '67326.48', 'Markup Account', 'MA', NULL, NULL, NULL, '3', '22,29', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '12:05:34 PM', '1', NULL, NULL, NULL),
(248, '4', '01-05-2022', '', '12002684.55', 'Indenting Commission ', 'iC', NULL, NULL, NULL, '3', '22,29', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '12:10:41 PM', '1', NULL, NULL, NULL),
(249, '4', '01-05-2022', '', '8151809.03', 'Misc.Payable', 'MP', NULL, NULL, NULL, '3', '22,29', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '12:12:21 PM', '1', NULL, NULL, NULL),
(250, '4', NULL, NULL, NULL, 'Jabbar Broker', 'JB', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '12:17:16 PM', '1', NULL, NULL, NULL),
(251, '4', '01-05-2022', '200247', '', 'Perwaiz Broker', 'PB', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '12:17:52 PM', '1', NULL, NULL, NULL),
(252, '4', '01-05-2022', '384285.47', '', 'Imran & Owais Broker', 'I & O B', NULL, NULL, NULL, '3', '22,24,20', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '12:18:34 PM', '1', '2022-05-21', '11:46:33 AM', '4'),
(253, '1', '01-05-2022', '1695078.5', '', 'Sikandai Ghani', 'SK', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '12:59:18 PM', '1', NULL, NULL, NULL),
(254, '4', NULL, NULL, NULL, 'Shabana', 'Sh', NULL, NULL, NULL, '3', '22,29', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '12:59:51 PM', '1', NULL, NULL, NULL),
(255, '4', NULL, NULL, NULL, 'General Impex', 'GI', NULL, NULL, NULL, '3', '22,18', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '01:00:17 PM', '1', NULL, NULL, NULL),
(256, '4', NULL, NULL, NULL, 'Irfan Abbasi Broker', 'IAB', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '01:00:46 PM', '1', NULL, NULL, NULL),
(257, '1', '01-05-2022', '1393741', '', 'Rafiq Mamoo', 'RM', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '01:01:19 PM', '1', NULL, NULL, NULL),
(258, '4', NULL, NULL, NULL, 'Anis Broker', 'AB', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '01:01:43 PM', '1', NULL, NULL, NULL),
(259, '1', '01-05-2022', '', '33723', 'Hussan Abdullah', 'HA', NULL, NULL, NULL, '1', '2,17', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '01:04:06 PM', '1', NULL, NULL, NULL),
(260, '4', NULL, NULL, NULL, 'Khalid Broker', 'KB', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '01:04:54 PM', '1', NULL, NULL, NULL),
(261, '4', NULL, NULL, NULL, 'Husfam General Trading', 'HGT', NULL, NULL, NULL, '3', '22,18', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '01:05:21 PM', '1', NULL, NULL, NULL),
(262, '4', '01-05-2022', '', '12974', 'Haji Madni', 'HM', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-18', '01:05:45 PM', '1', NULL, NULL, NULL),
(263, '4', '01-05-2022', '64220', '', 'Tahir Broker', 'TB', '', '', '', '3', '22,24', '', '', '', '3', '1,2', NULL, NULL, NULL, NULL, 'true', '2021-09-20', '10:43:31 AM', '1', '2021-10-13', '05:46:52 PM', '1'),
(264, '1', '01-05-2022', '1417879', '', 'Bhattra Sons ', 'BS', NULL, NULL, NULL, '1', '2,17', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-20', '10:51:20 AM', '1', NULL, NULL, NULL),
(265, '4', '01-05-2022', '206015.94', '', 'Umer Broker Peshawar', 'UBP', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-20', '10:52:09 AM', '1', NULL, NULL, NULL),
(266, '1', '01-05-2022', '3826', '', 'Amin Lala', 'AL', '', '', '', '1', '2,20', '', '', '', '2', '3', NULL, NULL, NULL, NULL, 'true', '2021-09-20', '10:55:36 AM', '1', '2021-10-13', '04:33:22 PM', '1');
INSERT INTO `bi_coa` (`id`, `ac_type_ref_id`, `op_balance_date`, `op_balance_dr`, `op_balance_cr`, `ac_name`, `ac_abbr`, `phone_number`, `email`, `address`, `group_ref_id`, `sub_group_ref_id`, `description`, `is_item_fields`, `item_details`, `ac_category_ref_id`, `ac_category_ref_id_joint`, `default_ac`, `quantity_close`, `company_ref_id`, `exp_cat_dropdown_ref_id`, `insert_by_list`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(267, '1', NULL, NULL, NULL, 'Shahid Raja', 'SR', NULL, NULL, NULL, '1', '2,20', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:09:09 PM', '1', NULL, NULL, NULL),
(268, '1', NULL, NULL, NULL, 'A Wahid A Majeed', 'A W A M', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:10:21 PM', '1', NULL, NULL, NULL),
(269, '4', '01-05-2022', '', '2545', 'Nizam Broker', 'NB', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:10:54 PM', '1', '2021-09-22', '06:19:04 PM', '1'),
(270, '1', NULL, NULL, NULL, 'Fahim Ashrafi', 'FA', NULL, NULL, NULL, '1', '2,20', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:12:49 PM', '1', '2021-09-22', '06:16:27 PM', '1'),
(271, '4', '01-05-2022', '', '2403691.4', 'Zeeshan Saleem ', 'ZS', NULL, NULL, NULL, '3', '22,29', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:13:16 PM', '1', NULL, NULL, NULL),
(272, '4', '01-05-2022', '', '12502', 'Sealink Enterprises', 'SE', NULL, NULL, NULL, '3', '22,29', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:15:10 PM', '1', NULL, NULL, NULL),
(273, '4', '01-05-2022', '', '864', 'Rizwan Turabi', 'RT', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:15:41 PM', '1', NULL, NULL, NULL),
(274, '4', '01-05-2022', '', '128992', 'WWF Account', 'WA', NULL, NULL, NULL, '3', '22,29', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:16:09 PM', '1', NULL, NULL, NULL),
(275, '4', '01-05-2022', '', '1552952.28', 'ACA Canada (Ali Siddiqui)', 'ACA Canada', NULL, NULL, NULL, '3', '22,18', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:16:58 PM', '1', NULL, NULL, NULL),
(276, '1', NULL, NULL, NULL, 'Anis Sameer Coporation', 'ASC', NULL, NULL, NULL, '1', '2,20', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:19:36 PM', '1', NULL, NULL, NULL),
(277, '4', NULL, NULL, NULL, 'Farrukh Broker SGD', 'FB SGD', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:20:32 PM', '1', NULL, NULL, NULL),
(278, '1', '01-05-2022', '2780634.7', '', 'Umair Paracha Quetta ', 'UPQ', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:21:34 PM', '1', NULL, NULL, NULL),
(279, '1', '01-05-2022', '', '365602', 'Meezan Bank Commission A/c', 'MBC', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:22:03 PM', '1', NULL, NULL, NULL),
(280, '4', '01-05-2022', '13855', '', 'Holding Tax', 'H.T', NULL, NULL, NULL, '3', '22,29', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:23:01 PM', '1', NULL, NULL, NULL),
(281, '4', '01-05-2022', '', '3150', 'Durshan MM Broker HYD', 'DB MM HYD', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:27:07 PM', '1', NULL, NULL, NULL),
(282, '4', NULL, NULL, NULL, 'Mubashir Broker FSD', 'MB FSD', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:29:48 PM', '1', NULL, NULL, NULL),
(283, '4', NULL, NULL, NULL, 'Tasbi Clearing Agent', 'TCA', NULL, NULL, NULL, '3', '22,29', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:30:56 PM', '1', NULL, NULL, NULL),
(284, '4', '01-05-2022', '', '6062531', 'Tax Payable', 'TP', NULL, NULL, NULL, '3', '22,29', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:31:58 PM', '1', NULL, NULL, NULL),
(285, '4', NULL, NULL, NULL, 'Ejaz Advocate', 'EA', NULL, NULL, NULL, '3', '22,29', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:33:42 PM', '1', NULL, NULL, NULL),
(286, '4', NULL, NULL, NULL, 'Tariq Aziz Advocate', 'TAA', NULL, NULL, NULL, '3', '22,29', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:34:13 PM', '1', NULL, NULL, NULL),
(287, '1', '01-05-2022', '913500', '', 'Yahya Lodhi', 'YL', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:35:07 PM', '1', NULL, NULL, NULL),
(288, '4', '01-05-2022', '', '20679', 'Atlas Insurance ', 'AI', NULL, NULL, NULL, '3', '22,29', '', '', '', '7', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:37:48 PM', '1', NULL, NULL, NULL),
(289, '4', NULL, NULL, NULL, 'Asif Broker Bilal', 'ABB', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:40:23 PM', '1', NULL, NULL, NULL),
(290, '1', NULL, NULL, NULL, 'RK Traders Chakwal', 'RK TC', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:41:50 PM', '1', NULL, NULL, NULL),
(291, '4', NULL, NULL, NULL, 'Aqib Broker c/o Anis Broker', 'AB c/o Ab', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:44:37 PM', '1', NULL, NULL, NULL),
(292, '4', NULL, NULL, NULL, 'Shahzad Paracha Broker ', 'SPB', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:47:21 PM', '1', NULL, NULL, NULL),
(293, '4', '01-05-2022', '', '9000', 'Zubair Niazi SGD', 'ZN SGD', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:48:14 PM', '1', NULL, NULL, NULL),
(294, '4', NULL, NULL, NULL, 'Kandh Kot Enterprises Mahindar', 'KK Entp M', NULL, NULL, NULL, '3', '22,18', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:49:42 PM', '1', '2021-09-22', '06:18:46 PM', '1'),
(295, '4', '01-05-2022', '', '1790', 'Arsalan Broker FSD ', 'AB FSD', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:50:23 PM', '1', NULL, NULL, NULL),
(296, '4', '01-05-2022', '4067', '', 'Asif Tasbi C/O Tahir Broker', 'AT c/o TB', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-21', '12:51:57 PM', '1', NULL, NULL, NULL),
(298, '1', NULL, NULL, NULL, 'Deal-24-21 Desi Australia 32MT Hanif Ishaq', 'Deal-24-21 Desi Australia ', NULL, NULL, NULL, '1', '3,9,38', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-22', '06:14:08 PM', '1', NULL, NULL, NULL),
(299, '4', NULL, NULL, NULL, 'Rana Mursaleen', 'RM', '', '', '', '3', '22,18', '', '', '', '1', '2', NULL, NULL, NULL, NULL, 'true', '2021-09-22', '06:15:53 PM', '1', '2021-09-22', '06:17:50 PM', '1'),
(300, '1', '01-05-2022', '', '123839', 'Hanif Ishaq', 'HI', '', '', '', '1', '2,20', '', '', '', '2', '', NULL, NULL, NULL, NULL, 'true', '2021-09-22', '06:21:25 PM', '1', '2021-09-23', '12:46:01 PM', '1'),
(301, '1', NULL, NULL, NULL, 'C # Memis-444-21[Tau/Mee,KCP Turk,5Fcl,50KG}', 'C # Memis-444-21', NULL, NULL, NULL, '1', '1,6', '', 'true', '{\"item_ref_id\":[\"2\"],\"variety_ref_id\":[\"16\"],\"origin_ref_id\":[\"2\"]}', '4', NULL, NULL, 'true', NULL, NULL, NULL, '2021-09-23', '03:37:32 PM', '1', NULL, NULL, NULL),
(302, '1', '01-05-2022', '', '73336835', 'Suspense Account', 'SA', NULL, NULL, NULL, '1', '1,6', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-23', '03:39:47 PM', '1', NULL, NULL, NULL),
(303, '4', NULL, NULL, NULL, 'Neha Enterprises', 'NE', '', 'Jodia Bazar', '', '3', '22,18', '', '', '', '1', '', NULL, NULL, NULL, NULL, 'true', '2021-09-23', '04:11:48 PM', '1', '2021-09-27', '12:54:49 PM', '1'),
(304, '1', NULL, NULL, NULL, 'Deal-25-21 , Desi Aust , 32MT Self', 'Deal-25-21 , Desi Aust', NULL, NULL, NULL, '1', '3,9,38', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-27', '01:08:26 PM', '1', '2021-09-27', '01:09:09 PM', '1'),
(305, '4', NULL, NULL, NULL, 'Jhandia International (A.Basit)', 'J I A.B', NULL, NULL, NULL, '3', '22,18', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-27', '01:11:18 PM', '1', NULL, NULL, NULL),
(306, '1', NULL, NULL, NULL, 'Deal-01-21 , KCP USA 20MT Self', 'Deal-01-21 , KCP USA', NULL, NULL, NULL, '1', '3,9,33', '', '', '', '4', NULL, NULL, 'true', NULL, NULL, NULL, '2021-09-27', '02:26:03 PM', '1', NULL, NULL, NULL),
(307, '1', NULL, NULL, NULL, '3rd 1Fcl USA KCP Lc By Khaliq Traders', '3rd 1Fcl USA KCP', NULL, NULL, NULL, '1', '1,7', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-27', '03:30:18 PM', '1', NULL, NULL, NULL),
(308, '1', NULL, NULL, NULL, 'Noman MF Dall Mill', 'N MF DM', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-27', '04:45:20 PM', '1', NULL, NULL, NULL),
(309, '1', NULL, NULL, NULL, 'Jabal Enterprises', 'JE', '', '', '', '1', '2,17', '', '', '', '2', '1', NULL, NULL, NULL, NULL, 'true', '2021-09-27', '04:57:18 PM', '1', '2021-09-27', '04:59:48 PM', '1'),
(310, '1', NULL, NULL, NULL, 'Zubair Ashrafi', 'ZA', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-27', '05:03:15 PM', '1', NULL, NULL, NULL),
(311, '1', NULL, NULL, NULL, 'C # NCA-435-21[Tau/Mee,KCPCanada,@830,5Fcl,50KG', 'C # NCA-435-21', NULL, NULL, NULL, '1', '1,6', '', 'true', '{\"item_ref_id\":[\"2\"],\"variety_ref_id\":[\"17\"],\"origin_ref_id\":[\"1\"]}', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-29', '10:41:21 AM', '1', NULL, NULL, NULL),
(312, '1', NULL, NULL, NULL, 'Raja Nimko', 'RN', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-29', '11:09:43 AM', '1', NULL, NULL, NULL),
(313, '1', '01-05-2022', '9855', '', 'Dilip Mol', 'DM', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-09-30', '03:17:24 PM', '1', NULL, NULL, NULL),
(314, '1', '01-05-2022', '777040', '', 'Murshid Trading', 'MT', '', '', '', '1', '2,20', '', '', '', '2', '1', NULL, NULL, NULL, NULL, 'true', '2021-09-30', '03:20:20 PM', '1', '2021-11-26', '06:54:31 PM', '1'),
(315, '1', NULL, NULL, NULL, 'Suresh Mol HYD', 'SM Hyd', '', '', 'Hyderabad', '1', '2,17', '', NULL, NULL, '2', '', NULL, NULL, NULL, NULL, 'true', '2021-09-30', '03:25:02 PM', '1', NULL, NULL, NULL),
(316, '1', NULL, NULL, NULL, 'Rehmani Dall Mill', 'RDM', '', '', '', '1', '2,17', '', NULL, NULL, '2', '', NULL, NULL, NULL, NULL, 'true', '2021-09-30', '03:31:27 PM', '1', NULL, NULL, NULL),
(317, '1', NULL, NULL, NULL, 'Daulat SSR Global KHI', 'D Global', '', '', 'Karachi', '1', '2,20', '', NULL, NULL, '2', '1', NULL, NULL, NULL, NULL, 'true', '2021-09-30', '04:04:10 PM', '1', '2021-09-30', '04:04:22 PM', '1'),
(318, '1', '01-05-2022', '57354', '', 'Qurban & Sons', 'Q & S', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-04', '05:33:08 PM', '1', NULL, NULL, NULL),
(319, '4', '01-05-2022', '', '0', 'Munawwar & Co  Rana Mursaleen', 'M & co RM', '', '', '', '3', '22,18', '', NULL, NULL, '1', '2', NULL, NULL, NULL, NULL, 'true', '2021-10-04', '05:36:55 PM', '1', NULL, NULL, NULL),
(321, '4', '01-05-2022', '', '292740', 'sharik Jodia Bazar', 'S JB', '', '', 'Jodia Bazar', '3', '22,19', '', NULL, NULL, '1', '3,2', NULL, NULL, NULL, NULL, 'true', '2021-10-04', '06:45:16 PM', '1', NULL, NULL, NULL),
(322, '1', '01-05-2022', '100', '', 'Sheikh Fareed', 'SF', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-11', '10:46:30 AM', '1', NULL, NULL, NULL),
(323, '1', NULL, NULL, NULL, 'Sea Trade Ali Balagam', 'ST AB', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-11', '10:48:05 AM', '1', NULL, NULL, NULL),
(324, '4', NULL, NULL, NULL, 'Salaam Bhai Jodia Bazar', 'SB JB', NULL, NULL, NULL, '3', '22,29', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-11', '10:52:45 AM', '1', '2022-05-21', '11:06:27 AM', '4'),
(325, '1', '01-05-2022', '0', '', 'C # Marzuk-239-21[Tau/Alhabib,KCPTurk,@800,4Fcl,25KG', 'C # Marzuk-239-21', NULL, NULL, NULL, '1', '1,6', '', 'true', '{\"item_ref_id\":[\"2\"],\"variety_ref_id\":[\"19\"],\"origin_ref_id\":[\"2\"]}', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-11', '10:57:51 AM', '1', NULL, NULL, NULL),
(326, '1', NULL, NULL, NULL, 'C # Agromin-20R-21[Hori,MIB,KCP,@680,5Fcl,Bulk', 'C # Agromin-20R-21', NULL, NULL, NULL, '1', '1,6', '', 'true', '{\"item_ref_id\":[\"2\"],\"variety_ref_id\":[\"18\"],\"origin_ref_id\":[\"1\"]}', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-11', '10:59:43 AM', '1', NULL, NULL, NULL),
(328, '1', NULL, NULL, NULL, '1.5 Fcl Black Matpe LC By Hafiz Shahzad', '1.5 Fcl Black Matpe', NULL, NULL, NULL, '1', '1,7', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-11', '12:05:01 PM', '1', NULL, NULL, NULL),
(329, '1', NULL, NULL, NULL, 'Deal-21-21 , Desi Aust 32MT Hanif Ishaq', 'Deal-21-21 , Desi Aust', NULL, NULL, NULL, '1', '3,9,38', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-11', '12:25:46 PM', '1', NULL, NULL, NULL),
(330, '1', NULL, NULL, NULL, 'A.Rahim Bhai HYD', 'RB HYD', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-13', '11:16:01 AM', '1', NULL, NULL, NULL),
(331, '4', NULL, NULL, NULL, 'Iqbal Broker Bajra', 'IBB', NULL, NULL, NULL, '3', '22,29', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-13', '11:19:16 AM', '1', NULL, NULL, NULL),
(332, '1', NULL, NULL, NULL, 'C # Resource-219-21[Hori/Mee,SRKB@800,2Fcl,25KG', 'C # Resource-219-21', NULL, NULL, NULL, '1', '1,6', '', 'true', '{\"item_ref_id\":[\"11\"],\"variety_ref_id\":[\"19\"],\"origin_ref_id\":[\"11\"]}', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-13', '11:28:17 AM', '1', NULL, NULL, NULL),
(333, '1', '01-05-2022', '1572294.2', '', 'Saleem/MCB', 'S/MCB', NULL, NULL, NULL, '1', '12,16', '', '', '', '5', NULL, NULL, NULL, '5', NULL, 'true', '2021-10-13', '01:08:30 PM', '1', '2021-10-13', '05:47:35 PM', '1'),
(335, '1', '01-05-2022', '0', '', 'C # Marzuk-240-21[Tau/Mee,KCP Turkey,@820,4Fcl,25KG', 'C # Marzuk-240-21', NULL, NULL, NULL, '1', '1,6', '', 'true', '{\"item_ref_id\":[\"2\"],\"variety_ref_id\":[\"17\"],\"origin_ref_id\":[\"2\"]}', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-13', '04:26:19 PM', '1', NULL, NULL, NULL),
(336, '1', '01-05-2022', '0', '', '5TH 2Fcl Canada KCP LC By Khaliq Traders', '5TH 2Fcl Canada KCP', NULL, NULL, NULL, '1', '1,7', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-13', '04:37:01 PM', '1', NULL, NULL, NULL),
(337, '1', '01-05-2022', '0', '', 'Hamdard Dall Mill HYD', 'HDM HYD', NULL, NULL, NULL, '1', '2,20', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-15', '11:25:38 AM', '1', NULL, NULL, NULL),
(338, '4', '01-05-2022', '0', '', 'Noman Bird Centre', 'NBC', NULL, NULL, NULL, '3', '22,20', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-15', '11:28:41 AM', '1', NULL, NULL, NULL),
(340, '1', '01-05-2022', '561000', '', 'Iqra Traders', 'IT', NULL, NULL, NULL, '1', '2,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-26', '12:09:45 PM', '1', NULL, NULL, NULL),
(341, '1', '01-05-2022', '0', '', 'Farhan Dall Mill HYD', 'FDM HYD', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2021-10-26', '12:12:37 PM', '1', NULL, NULL, NULL),
(342, '1', '01-05-2022', '450', '', 'C # Resource-227-21[Hori/Mee,SRKB,@755,2Fcl,25KG', 'C # Resource-227-21', NULL, NULL, NULL, '1', '1,6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2021-11-01', '10:31:06 AM', '1', NULL, NULL, NULL),
(343, '1', NULL, NULL, NULL, 'Deal-11-21 Masoor 1 FCL Self', 'Deal-11-21 Masoor', NULL, NULL, NULL, '1', '3,9,34', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-17', '03:46:22 PM', '4', '2022-03-17', '03:50:18 PM', '4'),
(344, '1', '01-05-2022', '664319', '', 'Abdul Aziz Jodia', 'A A J', '', '', '', '1', '2,17', '', '', '', '2', '3', NULL, NULL, NULL, NULL, 'true', '2022-03-17', '03:55:25 PM', '3', '2022-03-17', '03:55:51 PM', '3'),
(346, '1', '01-05-2022', '', '19817776.71', 'C # NCA-215-21', 'C # NCA-215-21', NULL, NULL, NULL, '1', '1,6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-17', '04:57:27 PM', '4', NULL, NULL, NULL),
(347, '1', NULL, NULL, NULL, 'C # NCA-E08-22[Hor/Mee,KCP Cana@1300, 10FCL, 50Kg, A.S', 'C # NCA-E08-22', NULL, NULL, NULL, '1', '1,6', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-18', '12:42:19 PM', '4', '2022-03-18', '12:45:13 PM', '4'),
(348, '1', NULL, NULL, NULL, 'Taj Corporation', 'Taj corp', '0300-2141886', '', 'Jodia Bazar', '1', '2,17', '', '', '', '2', '1', NULL, NULL, NULL, NULL, 'true', '2022-03-18', '12:58:25 PM', '4', '2022-03-22', '02:12:28 PM', '3'),
(349, '1', NULL, NULL, NULL, 'Ahmed Store Landhi', 'ASL', '', '', 'Landhi', '1', '2,17', '', '', '', '2', '', NULL, NULL, NULL, NULL, 'true', '2022-03-18', '04:08:56 PM', '4', '2022-03-21', '11:28:33 AM', '3'),
(350, '1', NULL, NULL, NULL, 'C # Resource-245-21[Hori/Mee,RSKB@750,2Fcl,25KG', 'C # Resource-245-21', NULL, NULL, NULL, '1', '1,6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-21', '11:14:01 AM', '3', NULL, NULL, NULL),
(351, '1', '01-05-2022', '469116', '', 'Imran Yasir Hyd', 'IY HYD', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-21', '11:25:37 AM', '3', NULL, NULL, NULL),
(352, '1', '01-05-2022', '546442', '', 'Zubair Madni', 'ZM', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-21', '11:26:28 AM', '3', NULL, NULL, NULL),
(353, '1', '01-05-2022', '337177', '', 'Afzal Noor Muhammad', 'ANM', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-21', '11:27:17 AM', '3', NULL, NULL, NULL),
(354, '4', '01-05-2022', '3950000', '', 'Hamza Rafiq', 'HR', NULL, NULL, NULL, '3', '22,29', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-21', '11:28:06 AM', '3', '2022-03-21', '11:30:00 AM', '3'),
(355, '1', '01-05-2022', '992749', '', 'M Yousuf Ziauddin', 'MYZ', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-22', '02:01:50 PM', '3', NULL, NULL, NULL),
(356, '1', '01-05-2022', '354197', '', 'Akhtar New KHI', 'AN khi', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-22', '02:03:29 PM', '3', NULL, NULL, NULL),
(357, '1', '01-05-2022', '224000', '', 'Ibrahim c/o Zeeshan Chakki', 'I c/o zs', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-22', '02:04:27 PM', '3', NULL, NULL, NULL),
(358, '1', NULL, NULL, NULL, 'Zakai & Co', 'Z & co', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-22', '02:05:16 PM', '3', NULL, NULL, NULL),
(359, '1', '01-05-2022', '', '1800', 'Anjum Broker', 'AB', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-22', '02:05:51 PM', '3', NULL, NULL, NULL),
(360, '1', NULL, NULL, NULL, 'Zahid Kemari', 'ZK', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-24', '11:39:42 AM', '3', NULL, NULL, NULL),
(361, '1', '01-05-2022', '', '11000000', 'Agar International Majeed ', 'AIM', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-24', '11:44:10 AM', '3', NULL, NULL, NULL),
(362, '4', NULL, NULL, NULL, 'Saqib Broker', 'S.B', NULL, NULL, NULL, '3', '22,24', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-24', '11:49:04 AM', '3', NULL, NULL, NULL),
(363, '1', NULL, NULL, NULL, 'Yaqoob & Sons', 'Y & S', NULL, NULL, NULL, '1', '2,17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-24', '11:51:15 AM', '3', NULL, NULL, NULL),
(364, '1', NULL, NULL, NULL, 'FM Traders', 'FM T', NULL, NULL, NULL, '1', '2,20,22', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-24', '11:58:28 AM', '3', '2022-05-24', '10:46:02 AM', '4'),
(365, '1', NULL, NULL, NULL, 'Deal-36-22 , Desi Australia 32MT Self', 'Deal-36-22 , Desi Aust', NULL, NULL, NULL, '13', '3,9,38', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-25', '12:20:57 PM', '4', NULL, NULL, NULL),
(367, '1', '01-05-2022', '', '1855933', 'Deal-12-22, KCP Canada 8FCL , 50% Self , 50% Classic', 'Deal-12-22, KCP Canada', NULL, NULL, NULL, '1', '3,9,33', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-25', '12:30:22 PM', '4', '2022-05-09', '11:16:50 AM', '4'),
(368, '1', NULL, NULL, NULL, 'Deal-01-22, KCP Russia 5MT 50% Self, 50% Shahid Lajawab', 'Deal-01-22, KCP Russia', NULL, NULL, NULL, '13', '3,9,18', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-03-25', '12:34:57 PM', '4', NULL, NULL, NULL),
(369, '4', '01-05-2022', '', '638614', 'Bilal Paracha Fsd', 'BPF', '', '', '', '3', '22,18', '', NULL, NULL, '1', '', NULL, NULL, NULL, NULL, 'true', '2022-03-25', '12:36:06 PM', '4', NULL, NULL, NULL),
(370, '1', '01-05-2022', '2086342', '', 'Arham Traders HYD', 'ATH', NULL, NULL, NULL, '1', '39', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-04-08', '12:57:26 PM', '6', NULL, NULL, NULL),
(371, '1', '01-05-2022', '354264', '', 'Iqbal Brothers', 'IB', NULL, NULL, NULL, '1', '17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-04-08', '02:36:07 PM', '6', NULL, NULL, NULL),
(372, '4', NULL, NULL, NULL, 'Iqbal Bolan', 'IB', NULL, NULL, NULL, '3', '39', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2022-04-08', '02:43:54 PM', '6', NULL, NULL, NULL),
(373, '1', NULL, NULL, NULL, 'Burhani Rice', 'BR', NULL, NULL, NULL, '1', '17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-04-08', '03:21:00 PM', '6', NULL, NULL, NULL),
(374, '4', '01-05-2022', '', '350000', 'Umair Jodia  Bazar', 'UMB', NULL, NULL, NULL, '3', '18', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2022-04-08', '03:23:20 PM', '6', NULL, NULL, NULL),
(375, '1', NULL, NULL, NULL, 'Iqbal Makki', 'IM', NULL, NULL, NULL, '1', '17', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-04-08', '03:31:51 PM', '6', NULL, NULL, NULL),
(376, '1', '01-05-2022', '', '1472', 'Purchase Sale Dates', 'P.S.D', NULL, NULL, NULL, '13', '10,9,3,39', '', '', '', '4', NULL, NULL, 'true', NULL, NULL, NULL, '2022-04-27', '11:08:56 AM', '4', NULL, NULL, NULL),
(377, '4', '01-05-2022', '2283921', '', 'Zulfiqar Larakana', 'ZL', '0300-3434955', 'zaidqazi99@gmail.com', 'Jodia bazar', '3', '22,20,2', '', NULL, NULL, '1', '2', NULL, NULL, NULL, NULL, 'true', '2022-04-27', '11:11:44 AM', '4', NULL, NULL, NULL),
(378, '1', '01-05-2022', '1913415.56', '', 'C # PKT-25851-22', 'C # PKT-', NULL, NULL, NULL, '13', '1', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-04-27', '02:24:43 PM', '4', NULL, NULL, NULL),
(379, '1', '01-05-2022', '', '729651.17', 'C # PKT-25852-22', 'C # PKT-2', NULL, NULL, NULL, '13', '1', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-04-27', '02:31:33 PM', '4', NULL, NULL, NULL),
(380, '1', '01-05-2022', '45872.01', '', 'Shares App. Askari Nc', 'S-App Akbl', NULL, NULL, NULL, '1', '12,4', '', '', '', '5', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-07', '10:43:02 AM', '5', NULL, NULL, NULL),
(381, '1', '01-05-2022', '299723', '', 'Khalid & Sons Water Pump', 'K.S.WP', '', '', 'WaterPump', '1', '2', '', NULL, NULL, '2', '', NULL, NULL, NULL, NULL, 'true', '2022-05-07', '10:43:42 AM', '4', NULL, NULL, NULL),
(382, '1', '01-05-2022', '', '2500000', 'Sheikh A Rauf Burewala', 'SARB', NULL, NULL, NULL, '1', '2', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-07', '10:55:15 AM', '4', NULL, NULL, NULL),
(384, '1', '01-05-2022', '327770.91', '', 'Basit Al-Rehman Traders Kohat', 'BARTK', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-07', '11:31:59 AM', '4', NULL, NULL, NULL),
(385, '1', '01-05-2022', '3129694.88', '', 'Taufiq/Alhabib', 'Tau Alhabib', NULL, NULL, NULL, '1', '', '', '', '', '5', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-07', '11:38:02 AM', '5', NULL, NULL, NULL),
(386, '1', '01-05-2022', '', '25264', 'Habib Bhai Usman Godown', 'HBUG', NULL, NULL, NULL, '1', '2', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-07', '11:42:06 AM', '4', NULL, NULL, NULL),
(387, '1', '01-05-2022', '12700800', '', 'Yousuf Bawani', 'YB', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-07', '11:43:57 AM', '4', '2022-05-07', '11:51:58 AM', '4'),
(388, '1', '01-05-2022', '500000', '', 'Junaid Attari', 'J.A', NULL, NULL, NULL, '1', '2', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-07', '11:49:34 AM', '4', NULL, NULL, NULL),
(389, '1', '01-05-2022', '', '2298300', 'Data International (Hussain)', 'D I', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-07', '11:50:58 AM', '4', '2022-05-07', '11:51:45 AM', '4'),
(390, '1', '01-05-2022', '7700790', '', 'Doni & Co', 'D&C', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-07', '11:56:58 AM', '4', NULL, NULL, NULL),
(391, '1', '01-05-2022', '5062080', '', 'AG Dall Mill', 'ADM', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-07', '11:58:36 AM', '4', NULL, NULL, NULL),
(392, '1', '01-05-2022', '357000', '', 'Mariam Trader', 'MT', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-07', '12:01:25 PM', '4', NULL, NULL, NULL),
(393, '1', '01-05-2022', '1', '', 'Farooq Bilal Multan', 'FBM', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-07', '12:09:15 PM', '4', NULL, NULL, NULL),
(394, '1', '01-05-2022', '0', '', 'Shakir Store Landhi', 'SSL', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-07', '12:12:02 PM', '4', NULL, NULL, NULL),
(395, '1', '01-05-2022', '1400000', '', 'Nazir Lodhi Tailor', 'NLT', NULL, NULL, NULL, '1', '2', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-07', '12:15:29 PM', '4', '2022-05-09', '10:23:19 AM', '4'),
(396, '1', '01-05-2022', '36160', '', 'Al Asif FSD', 'ASF', NULL, NULL, NULL, '1', '2', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '10:28:41 AM', '5', NULL, NULL, NULL),
(397, '1', '01-05-2022', '3968000', '', 'Saleem Tasbi', 'ST', '', '', '', '1', '2,18,22', '', '', '', '2', 'buyer,1', NULL, NULL, NULL, NULL, 'true', '2022-05-09', '10:31:18 AM', '5', '2022-05-11', '11:18:23 AM', '4'),
(398, '1', '01-05-2022', '997029', '', 'Main Ledger Rana Fawad', 'MLRF', NULL, NULL, NULL, '1', '2', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '10:31:42 AM', '4', '2022-05-09', '10:32:08 AM', '4'),
(399, '1', '01-05-2022', '257444', '', 'A Rahim Kemari', 'ARK', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '10:35:15 AM', '5', NULL, NULL, NULL),
(400, '4', '01-05-2022', '64300', '', 'Rizwan Johri Broker', 'RJB', NULL, NULL, NULL, '3', '22', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '10:37:19 AM', '4', NULL, NULL, NULL),
(401, '1', '01-05-2022', '711000', '', 'A Majeed Nanakwara', 'AMNK', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '10:39:43 AM', '5', NULL, NULL, NULL),
(402, '1', '01-05-2022', '715740', '', 'Qasim & Sons', 'Qasim&S', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '10:41:01 AM', '5', NULL, NULL, NULL),
(403, '1', '01-05-2022', '108913', '', 'RK Chakki Atta (Rashid Bhai)', 'RCK', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '10:42:28 AM', '4', NULL, NULL, NULL),
(404, '1', '01-05-2022', '', '2989187', 'HM Paracha Multan', 'HPM', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '10:44:17 AM', '4', NULL, NULL, NULL),
(405, '1', '01-05-2022', '38920735', '', 'Tau/Soneri ', 'T/S', NULL, NULL, NULL, '1', '4,12', '', '', '', '5', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '10:44:19 AM', '5', NULL, NULL, NULL),
(406, '1', '01-05-2022', '111924.38', '', 'Samina Askari NC', 'Samina Akbl', NULL, NULL, NULL, '1', '12,4', '', '', '', '5', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '10:45:36 AM', '5', NULL, NULL, NULL),
(407, '1', '01-05-2022', '4709155', '', 'Asfand Yar (Rafi & Co) Peshawar', 'AY(RF)P', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '10:46:06 AM', '4', NULL, NULL, NULL),
(408, '1', '01-05-2022', '25455', '', 'RS Emb. Askari NC', 'R S E Akbl', NULL, NULL, NULL, '1', '4,12', '', '', '', '5', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '10:47:13 AM', '5', NULL, NULL, NULL),
(409, '1', '01-05-2022', '', '8352.8', 'Touseef Brothers Gujjar Khan', 'TBGK', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '10:48:37 AM', '4', NULL, NULL, NULL),
(410, '1', '01-05-2022', '1270231', '', 'Deal-01-21, Desi Burma 1FCL Self', 'Deal-01-21, Desi ', NULL, NULL, NULL, '1', '9', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '10:53:33 AM', '4', NULL, NULL, NULL),
(411, '1', '01-05-2022', '16800', '', 'Deal-03-21 USA KCP 54MT 50% Self, 50% Classic', 'Deal-03-21 USA', NULL, NULL, NULL, '1', '9', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '10:57:24 AM', '4', NULL, NULL, NULL),
(412, '1', '01-05-2022', '0.2', '', 'Zeeshan Trader Malik Wal', 'ZTMW', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '10:57:29 AM', '5', NULL, NULL, NULL),
(413, '1', '01-05-2022', '', '237200', 'Deal-12-21 Masoor 32MT Self', 'Deal-12-21 Masoor', NULL, NULL, NULL, '1', '9', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:02:34 AM', '4', NULL, NULL, NULL),
(414, '1', '01-05-2022', '43328', '', 'Royal Grain (Ashfaq) KHI', 'RG A KHI', NULL, NULL, NULL, '1', '22,20', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:05:00 AM', '5', '2022-05-28', '10:11:10 AM', '4'),
(415, '1', '01-05-2022', '', '96145', 'Deal-13-21, Masoor  29MT 50% Self,50% Zubair Madni', 'Deal-13-21, Masoor ', NULL, NULL, NULL, '1', '9', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:05:09 AM', '4', NULL, NULL, NULL),
(416, '1', '01-05-2022', '', '47430', 'Deal-01-22, Peanut Amin Sattar', 'Deal-01-22, Peanut', NULL, NULL, NULL, '1', '9', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:06:49 AM', '4', NULL, NULL, NULL),
(417, '1', '01-05-2022', '79880', '', 'Nadeem Noorani Nimko ', 'NNN', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:07:34 AM', '5', NULL, NULL, NULL),
(418, '1', '01-05-2022', '', '31988', 'Dates Deal-05-22, Amin Sattar', 'Dates Deal-05', NULL, NULL, NULL, '1', '9', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:08:29 AM', '4', NULL, NULL, NULL),
(419, '1', '01-05-2022', '', '28650', 'Safa Traders', 'S-F', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:10:24 AM', '5', NULL, NULL, NULL),
(420, '1', '01-05-2022', '790749', '', 'Lalri Deal-05-22, Amin Sattar', 'Lalri Deal-05', NULL, NULL, NULL, '1', '9', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:10:27 AM', '4', NULL, NULL, NULL),
(421, '1', '01-05-2022', '', '2976', 'Retalio KHI ', 'R KHI', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:13:19 AM', '5', NULL, NULL, NULL),
(422, '1', '01-05-2022', '', '3899432', 'Deal-04-22 KCP Canada 6FCL 50% Self, 50% Classic', 'Deal-04-22 KCP ', NULL, NULL, NULL, '1', '3,9,33', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:15:10 AM', '4', '2022-05-09', '11:17:18 AM', '4'),
(423, '1', '01-05-2022', '6586080', '', 'Aslam Bawani (Yousuf Dall Mill Hyd)', 'ABY', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:15:16 AM', '5', NULL, NULL, NULL),
(424, '1', '01-05-2022', '2500001', '', 'Shaukat Broker Multan', 'SBM', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:16:42 AM', '5', NULL, NULL, NULL),
(425, '1', '01-05-2022', '7530240', '', 'Super Taj Dall Mill(Jameel)', 'STDMJ', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:18:06 AM', '5', NULL, NULL, NULL),
(426, '1', '01-05-2022', '', '851576.17', 'C # Husfam-347-19[Zee,Mee/CpEtho@515,5FCL50kg,keva', 'C # Husfam-347-19', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:20:46 AM', '5', NULL, NULL, NULL),
(427, '1', '01-05-2022', '55000', '', 'C # NCA-433-21[Tau/Mee,KCP Canada,@650,5Fcl,Bulk', 'C # NCA-433-21', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:23:28 AM', '5', NULL, NULL, NULL),
(428, '1', '01-05-2022', '', '4397', 'Qadir Midtrance (Maroof Broker)', 'QM', NULL, NULL, NULL, '1', '22', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:25:02 AM', '4', NULL, NULL, NULL),
(429, '1', '01-05-2022', '', '6287166.53', 'C # Agromin-21R-21[Tau/Mee,Lentils@730,5+5Fcl,Bulk', 'C # Agromin-21R-21', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:25:42 AM', '5', NULL, NULL, NULL),
(430, '1', '01-05-2022', '', '2', 'Purchase Sale Desi', 'PSD', NULL, NULL, NULL, '1', '3,10', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:28:14 AM', '4', NULL, NULL, NULL),
(431, '1', '01-05-2022', '', '7393478.8', 'C # Marzuk-253-21[Tau/Mee,KCPTurkey@800,4Fcl,25KG', 'C # Marzuk-253-21', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:28:50 AM', '5', NULL, NULL, NULL),
(432, '1', '01-05-2022', '254378', '', 'Dates Deal-06-22, Amin Sattar', 'Dates Deal-06-22', NULL, NULL, NULL, '1', '3,9', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:29:55 AM', '4', NULL, NULL, NULL),
(433, '1', '01-05-2022', '450', '', 'C # Resource-230-21[Hori/Mee,RSKB,@850,2Fcl,25KG', 'C # Resource-230-21', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:31:36 AM', '5', NULL, NULL, NULL),
(434, '1', '01-05-2022', '', '125500', 'Deal-39-22 , Desi Australia 32MT Mushtaq Essani', 'Deal-39-22 , Desi', NULL, NULL, NULL, '1', '3,9,38', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:32:29 AM', '4', NULL, NULL, NULL),
(435, '1', '01-05-2022', '4865', '', 'C # Azacom-840-21[Horiz/Mee,RSKB@795,3Fcl,25KG', 'C # Azacom-840-21', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:33:44 AM', '5', NULL, NULL, NULL),
(436, '1', '01-05-2022', '', '263470', 'Deal-03-22, Yellow Peas 10FCL Self', 'Deal-03-22, Y-P', NULL, NULL, NULL, '1', '3,9,35', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:34:18 AM', '4', NULL, NULL, NULL),
(437, '1', '01-05-2022', '100', '', 'C # RKGlaxy-119-21[Tau/Mee,LemonToor@720,2Fcl,50KG', 'C # RKGlaxy-119-21', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:35:35 AM', '5', NULL, NULL, NULL),
(438, '1', '01-05-2022', '', '4178', 'C # Almasaar-053-21[Horiz/Mee,RSKB@808,4Fcl,25KG', 'C # Almasaar-053-21', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:37:29 AM', '5', NULL, NULL, NULL),
(439, '1', '01-05-2022', '', '2192.6', 'C # Resource-238-21[Horiz/Mee,RSKB,@808,4Fcl,25KG', 'C # Resource-238-21', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:38:51 AM', '5', NULL, NULL, NULL),
(440, '1', '01-05-2022', '', '11687009', 'C # Marzuk-388-21[Hori/Mee,DCP Aust@625,5Fcl,Bulk', 'C # Marzuk-388-21', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:40:52 AM', '5', NULL, NULL, NULL),
(441, '1', '01-05-2022', '3192975', '', 'C # Resource-242-21[Hori/Mee,SRKB,@720,4Fcl,25KG', 'C # Resource-242-21', NULL, NULL, NULL, '1', '6,2', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:42:23 AM', '5', '2022-05-27', '11:23:11 AM', '4'),
(442, '1', '01-05-2022', '', '2212', 'C # Zavery-152-21[Hori/Mee,RSKB@780,2Fcl,25KG', 'C # Zavery-152-21', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:44:12 AM', '5', NULL, NULL, NULL),
(443, '1', '01-05-2022', '3747832.41', '', 'C # NCA-E07-22[Tau/Mee,KCPCana@1300,10Fcl,50KG A.S', 'C # NCA-E07-22', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:45:45 AM', '5', NULL, NULL, NULL),
(444, '1', '01-05-2022', '', '19521905', 'C # Marzuk-390-22[Hori/Mee,DCPAust,@600,10Fcl,Bulk', 'C # Marzuk-390-22', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:49:16 AM', '5', NULL, NULL, NULL),
(445, '1', '01-05-2022', '2018517', '', 'C # AlMasaar-07-22[Tau/Mee,RSKB,@828,2Fcl,25KG', 'C # AlMasaar-07-22', NULL, NULL, NULL, '1', '6,1,18,17', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:51:44 AM', '5', '2022-05-13', '10:32:12 AM', '4'),
(446, '1', '01-05-2022', '2812089.89', '', 'C # Husfam-391-22[Tau/Mee,RKB@605,2Fcl,30KG', 'C # Husfam-391-22', NULL, NULL, NULL, '1', '6,1', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:54:27 AM', '5', '2022-05-27', '10:56:51 AM', '4'),
(447, '1', '01-05-2022', '', '603170', '5 Fcl USA KCP 1.5 & 3.5 Self& Kishan LcBy Ahmed TR', '5 Fcl USA KCP 1.5 & 3.5 Self & Kishan', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:56:25 AM', '5', NULL, NULL, NULL),
(448, '1', '01-05-2022', '20256122', '', '2nd 5FCL USA KCP 1 & 4 self,kishan LC by Ahmed Tr', '2nd 5FCL USA KCP ', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '11:59:31 AM', '5', NULL, NULL, NULL),
(449, '1', '01-05-2022', '50067.99', '', 'LC # 2055-22 [Tau/Al-Habib, RSKB@850,10 FCL   ', 'LC 2055', NULL, NULL, NULL, '1', '7', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '12:00:57 PM', '5', NULL, NULL, NULL),
(450, '1', '01-05-2022', '183888', '', 'Pakistan Broker Khi (Mehboob)', 'PBK', NULL, NULL, NULL, '1', '2', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '12:01:40 PM', '4', NULL, NULL, NULL),
(451, '1', '01-05-2022', '7083994.88', '', 'C # UG-261-22 [Tau/Mee,SRKB,@755,4FCL,25KG M.Ali]', 'C # UG-261-22', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '12:02:26 PM', '5', NULL, NULL, NULL),
(452, '1', '01-05-2022', '902752', '', 'C #Marzuk-Matt-ST-415-22[Tau/Mee,YP@375,10FCL,Sid]', 'C #Marzuk-Matt-ST-415-22', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '12:04:14 PM', '5', NULL, NULL, NULL),
(453, '4', '01-05-2022', '', '79100', 'Imran & Company', 'I&C', NULL, NULL, NULL, '3', '22', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '12:04:18 PM', '4', NULL, NULL, NULL),
(454, '1', '01-05-2022', '7806723', '', 'C #Marzuk-Matt-ST-426-22[Tau/Soneri,Yp@375,10FCl]', 'C #Marzuk-Matt-ST-426-22', NULL, NULL, NULL, '1', '6,18,1', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '12:06:25 PM', '5', '2022-05-12', '11:26:16 AM', '4'),
(455, '1', '01-05-2022', '9303393', '', 'C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl]', 'C #Marzuk-Matt-ST-432-22', NULL, NULL, NULL, '1', '6', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '12:08:18 PM', '5', '2022-05-12', '11:32:35 AM', '4'),
(456, '4', '01-05-2022', '', '1186', 'Hussain Kas Broker', 'HKB', NULL, NULL, NULL, '3', '22', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '12:09:06 PM', '4', NULL, NULL, NULL),
(457, '1', '01-05-2022', '27193993', '', 'C # HGT-394-22[/Tau/Mee,RKB@575,5FCL,30KG]', 'C # HGT-394-22', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '12:09:46 PM', '5', NULL, NULL, NULL),
(458, '1', '01-05-2022', '27288413.04', '', 'C # ISC-PK-44-42B-22[Tau/Mee,KCP,Canada@1090,5FCL]', 'C # ISC-PK-44-42B-22', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '12:11:23 PM', '5', NULL, NULL, NULL),
(459, '4', '01-05-2022', '2784', '', 'Khalid Rehman', 'KR', NULL, NULL, NULL, '3', '22', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '12:11:35 PM', '4', NULL, NULL, NULL),
(460, '4', '01-05-2022', '1033564.8', '', 'Husfam General', 'HG', NULL, NULL, NULL, '3', '22', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '12:13:29 PM', '4', NULL, NULL, NULL),
(461, '1', '01-05-2022', '157240', '', 'Purchase / Sale Peanut (Amin Bhai)', 'P/S P ', NULL, NULL, NULL, '1', '39', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '12:13:40 PM', '5', NULL, NULL, NULL),
(462, '1', '01-05-2022', '', '158509', 'Lalri Deal-02-21 Amin Sattar ', 'Lalri Deal-02-21', NULL, NULL, NULL, '1', '39', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-09', '12:15:36 PM', '5', NULL, NULL, NULL),
(463, '4', '01-05-2022', '', '36399', 'Farukh Broker Sargodha', 'FBS', NULL, NULL, NULL, '3', '29', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-10', '10:18:32 AM', '5', NULL, NULL, NULL),
(464, '4', '01-05-2022', '', '1800', 'Tufail Niazi Broker Sgd', 'T.Niazi', NULL, NULL, NULL, '3', '29', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-10', '10:23:14 AM', '5', NULL, NULL, NULL),
(465, '4', '01-05-2022', '', '7200', 'Waqas Super Taj Khi (Broker)', 'WSTKB', NULL, NULL, NULL, '3', '22', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-10', '10:33:39 AM', '4', NULL, NULL, NULL),
(466, '4', '01-05-2022', '15000', '', 'Saleem City Court', 'SCC', NULL, NULL, NULL, '3', '22', '', '', '', '7', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-10', '10:39:42 AM', '4', NULL, NULL, NULL),
(467, '4', '01-05-2022', '', '1350', 'Somi Broker FSD', 'SBF', NULL, NULL, NULL, '3', '22', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-10', '10:42:30 AM', '4', NULL, NULL, NULL),
(468, '4', '01-05-2022', '', '1800', 'Naveed Umer Broker', 'NU B', NULL, NULL, NULL, '3', '29', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-10', '10:45:41 AM', '5', NULL, NULL, NULL),
(469, '4', '01-05-2022', '', '347544', 'International Khajoor (Merchant)', 'I K ', NULL, NULL, NULL, '3', '22', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-10', '10:47:13 AM', '5', NULL, NULL, NULL),
(470, '4', '01-05-2022', '', '900', 'Irfan Broker Jodia Bazar ', 'IB JB', NULL, NULL, NULL, '3', '29', '', '', '', '3', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-10', '10:49:10 AM', '5', NULL, NULL, NULL),
(471, '4', '01-05-2022', '', '0.5', 'Al-Masaar Agro', 'A-M A', NULL, NULL, NULL, '3', '29', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-10', '10:50:29 AM', '5', NULL, NULL, NULL),
(472, '4', '01-05-2022', '20000', '', 'Hammad Jaan', 'H.J', NULL, NULL, NULL, '3', '23,29', '', '', '', '6', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-10', '10:52:09 AM', '5', NULL, NULL, NULL),
(473, '5', '01-05-2022', '', '3292463.4', 'Profit & Loss Account 2022', 'P/L A/C 2022', NULL, NULL, NULL, '', '', '', '', '', '', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-10', '10:55:59 AM', '5', NULL, NULL, NULL),
(474, '1', NULL, NULL, NULL, 'Deal-15-22, KCP Canada 2FCL Self', 'Deal-15-22, KCP Canada', NULL, NULL, NULL, '13', '3,9,33', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-11', '11:02:54 AM', '4', NULL, NULL, NULL),
(475, '1', NULL, NULL, NULL, 'Purchase Sale Peas', 'PSP', NULL, NULL, NULL, '13', '3,35', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-11', '11:22:12 AM', '4', NULL, NULL, NULL),
(476, '1', NULL, NULL, NULL, 'Deal-04-22, Yellow Peas 2FCL Self', 'Deal-04-22 , YP', NULL, NULL, NULL, '13', '3,9,35', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-12', '11:35:44 AM', '4', NULL, NULL, NULL),
(477, '1', NULL, NULL, NULL, 'C # Adroit-SC-2022/103[LC By N.T, 1FCL Self', 'C # Adroit-SC-2022/103', NULL, NULL, NULL, '1', '6,7', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-12', '11:46:52 AM', '4', '2022-05-13', '10:25:09 AM', '4'),
(478, '1', NULL, NULL, NULL, 'Deal-05-22, Yellow Peas 32MT Self', 'Deal-05-22, YP', NULL, NULL, NULL, '13', '3,9,35', '', '', '', '4', NULL, NULL, 'true', NULL, NULL, NULL, '2022-05-12', '11:49:36 AM', '4', NULL, NULL, NULL),
(479, '1', NULL, NULL, NULL, 'Deal-06-22, Yellow Peas 32MT Self', 'Deal-06-22, YP', NULL, NULL, NULL, '13', '3,9,35', '', '', '', '4', NULL, NULL, 'true', NULL, NULL, NULL, '2022-05-12', '11:51:36 AM', '4', NULL, NULL, NULL),
(480, '1', '01-05-2022', '449', '', 'C # Resource-239-21[Hor/Mee,SRKB,@720, 4FCL,25Kg', 'C # Resource-239-21`', NULL, NULL, NULL, '1', '1,6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-16', '04:39:37 PM', '4', NULL, NULL, NULL),
(481, '1', NULL, NULL, NULL, 'Midtrans', 'M', '', '', 'New Challi , Hussain Trade Center', '1', '2,17', '', NULL, NULL, '2', '', NULL, NULL, NULL, NULL, 'true', '2022-05-20', '11:21:29 AM', '4', NULL, NULL, NULL),
(482, '4', NULL, NULL, NULL, 'Raheel Broker C/O Tahir Broker', 'RB', '', '', '', '3', '2,24,20', '', NULL, NULL, '3', '', NULL, NULL, NULL, NULL, 'true', '2022-05-20', '11:24:36 AM', '4', NULL, NULL, NULL),
(483, '1', NULL, NULL, NULL, 'Sarfaraz Tasbi', 'ST', '0323-2341222', '', '', '1', '17,20,2,22', '', NULL, NULL, '2', '', NULL, NULL, NULL, NULL, 'true', '2022-05-21', '10:15:59 AM', '4', NULL, NULL, NULL),
(484, '1', NULL, NULL, NULL, 'C # NCA-ISC-PK-44-43A-22[Tau/Mee,KCP@1090,5FCL]', 'C # NCA-ISC-PK-44-43A-22', NULL, NULL, NULL, '1', '6,33', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-21', '10:36:42 AM', '4', NULL, NULL, NULL),
(485, '1', NULL, NULL, NULL, 'Local Purchase Tanzania DCP', 'LPT', NULL, NULL, NULL, '13', '3,39', '', '', '', '4', NULL, NULL, 'true', NULL, NULL, NULL, '2022-05-21', '10:51:28 AM', '4', NULL, NULL, NULL),
(486, '1', NULL, NULL, NULL, 'Mast Qalandar', 'MQ', NULL, NULL, NULL, '1', '19', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-21', '11:20:28 AM', '5', NULL, NULL, NULL),
(487, '1', NULL, NULL, NULL, 'Deal-40-22, Desi Australia 32MT Self', 'Deal-40-22, Desi', NULL, NULL, NULL, '13', '39,9', '', '', '', '4', NULL, NULL, 'true', NULL, NULL, NULL, '2022-05-21', '11:44:59 AM', '4', NULL, NULL, NULL),
(488, '1', NULL, NULL, NULL, 'Al Rehmat Tr Karachi ', 'ARTK', NULL, NULL, NULL, '1', '19', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-21', '11:49:25 AM', '5', NULL, NULL, NULL),
(489, '1', NULL, NULL, NULL, 'Abdullah Dall MIll Hyd', 'ADM Hyd', '', '', '', '1', '2', '', NULL, NULL, '2', 'buyer', NULL, NULL, NULL, NULL, 'true', '2022-05-21', '11:50:18 AM', '4', NULL, NULL, NULL),
(490, '1', NULL, NULL, NULL, 'Humair Jabbar Bro ', 'HJB', NULL, NULL, NULL, '1', '19', '', '', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-21', '11:58:10 AM', '5', NULL, NULL, NULL),
(491, '1', NULL, NULL, NULL, 'C # ISC-PK-44-42A-22[Tau/Mee,KCP,Canada@1180,5FCL]', 'C # ISC-PK-44-42A-22', NULL, NULL, NULL, '1', '6,21', '', '', '', '8', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-23', '10:44:52 AM', '5', '2022-05-24', '10:23:39 AM', '5'),
(492, '1', NULL, NULL, NULL, 'C # NCA-ISC-PK44-43B-22[Tau/Mee,KCP@1090,5FCL]', 'C # NCA-ISC-PK44-43B-22', NULL, NULL, NULL, '1', '6', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-23', '10:49:14 AM', '5', NULL, NULL, NULL),
(493, '1', NULL, NULL, NULL, 'Deal-07-22, Yellow Peas 3FCL Self', 'Deal-07-22, YP', NULL, NULL, NULL, '13', '9,3', '', '', '', '4', NULL, NULL, 'true', NULL, NULL, NULL, '2022-05-23', '11:34:03 AM', '4', NULL, NULL, NULL),
(494, '1', NULL, NULL, NULL, 'Deal-41-21 Desi Australia 32MT Self', 'Deal-41-21 Desi', NULL, NULL, NULL, '13', '39,9,3,38', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-24', '10:34:12 AM', '4', NULL, NULL, NULL),
(495, '1', NULL, NULL, NULL, 'Deal-08-22, Yellow Peas 3FCL Self', 'Deal-08-22,', NULL, NULL, NULL, '13', '39,3,9', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-24', '10:38:57 AM', '4', NULL, NULL, NULL),
(496, '1', NULL, NULL, NULL, 'Deal-42-21 Desi Australia 25MT Self', 'Deal-42-21', NULL, NULL, NULL, '13', '39,9,3', '', '', '', '4', NULL, NULL, 'true', NULL, NULL, NULL, '2022-05-24', '10:40:42 AM', '4', NULL, NULL, NULL),
(497, '1', NULL, NULL, NULL, 'C # MRZ-SC-167-22[Tau/Soneri,Yp@400,10FCl,Sedat]', 'C # MRZ-SC-167-22', NULL, NULL, NULL, '1', '6,29', '', '', '', '1', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-25', '10:35:38 AM', '5', '2022-05-27', '10:28:52 AM', '4'),
(498, '1', NULL, NULL, NULL, 'Deal-09-22, Yellow Peas 5FCL Self', 'Deal-09-22', NULL, NULL, NULL, '13', '39,9,3', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-27', '10:26:34 AM', '4', NULL, NULL, NULL),
(499, '1', NULL, NULL, NULL, 'Mustafa Bawany Dall Mill Hyd', 'MBDM Hyd', '', '', 'Hyderabad Mill ', '1', '2', '', NULL, NULL, '2', 'buyer', NULL, NULL, NULL, NULL, 'true', '2022-05-27', '11:10:02 AM', '4', NULL, NULL, NULL),
(500, '1', NULL, NULL, NULL, 'Usman Traders FSD', 'UTS', '', '', 'Faisalabad', '1', '2', '', NULL, NULL, '2', 'buyer', NULL, NULL, NULL, NULL, 'true', '2022-05-27', '12:02:34 PM', '4', NULL, NULL, NULL),
(501, '1', NULL, NULL, NULL, 'Latif Food C/O Habib Bhai', 'LF', '', '', '', '1', '2', '', NULL, NULL, '2', '', NULL, NULL, NULL, NULL, 'true', '2022-05-28', '10:16:15 AM', '4', NULL, NULL, NULL);
INSERT INTO `bi_coa` (`id`, `ac_type_ref_id`, `op_balance_date`, `op_balance_dr`, `op_balance_cr`, `ac_name`, `ac_abbr`, `phone_number`, `email`, `address`, `group_ref_id`, `sub_group_ref_id`, `description`, `is_item_fields`, `item_details`, `ac_category_ref_id`, `ac_category_ref_id_joint`, `default_ac`, `quantity_close`, `company_ref_id`, `exp_cat_dropdown_ref_id`, `insert_by_list`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(502, '1', NULL, NULL, NULL, 'C # MRZ-SC-DCP-168-22[Horizons/mee,DCP@530,5FCL]', 'C # MRZ-SC-DCP-168-22', NULL, NULL, NULL, '1', '6,22', '', '', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, '2022-05-28', '10:26:02 AM', '5', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bi_coa_account_category`
--

CREATE TABLE `bi_coa_account_category` (
  `id` int(11) NOT NULL,
  `category` text DEFAULT NULL,
  `titleForDropdown` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bi_coa_account_category`
--

INSERT INTO `bi_coa_account_category` (`id`, `category`, `titleForDropdown`) VALUES
(1, 'Seller', 'Seller List'),
(2, 'Buyer', 'Buyer List'),
(3, 'Broker', 'Broker List'),
(4, 'Purchase', 'Purchase Accounts'),
(5, 'Bank', 'Bank List'),
(6, 'Employee', 'Employee List'),
(7, 'Expenses', 'Expense Accounts'),
(8, 'Others', 'Other Accounts');

-- --------------------------------------------------------

--
-- Table structure for table `bi_coa_account_type`
--

CREATE TABLE `bi_coa_account_type` (
  `id` int(11) NOT NULL,
  `type` text DEFAULT NULL,
  `nature` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_coa_account_type`
--

INSERT INTO `bi_coa_account_type` (`id`, `type`, `nature`) VALUES
(1, 'Assets', '1'),
(2, 'Equity', '0'),
(3, 'Expense', '1'),
(4, 'Liability', '0'),
(5, 'Revenue', '0');

-- --------------------------------------------------------

--
-- Table structure for table `bi_coa_ac_report_group`
--

CREATE TABLE `bi_coa_ac_report_group` (
  `id` int(11) NOT NULL,
  `group_name` text DEFAULT NULL,
  `group_desc` text DEFAULT NULL,
  `ids_as_sub_group` text DEFAULT NULL,
  `coa_ids` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `bi_coa_group`
--

CREATE TABLE `bi_coa_group` (
  `id` int(11) NOT NULL,
  `group_name` text DEFAULT NULL,
  `group_desc` text DEFAULT NULL,
  `reserve` text DEFAULT NULL,
  `link_type` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_coa_group`
--

INSERT INTO `bi_coa_group` (`id`, `group_name`, `group_desc`, `reserve`, `link_type`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, 'Current Assets', NULL, 'true', '1', '2020-03-19', '03:34:32 PM', '1', NULL, NULL, NULL),
(2, 'Fixed Assets', NULL, 'true', '1', '2020-01-20', '10:52:00 PM', '1', '2020-03-21', '05:23:30 AM', '1'),
(3, 'Current Liability', NULL, 'true', '4', '2020-10-31', '11:52:00 PM', '1', '', '', '1'),
(4, 'Fixed Liability', NULL, 'true', '4', '2020-10-31', '11:52:00 PM', '1', '', '', '1');

-- --------------------------------------------------------

--
-- Table structure for table `bi_coa_sub_group`
--

CREATE TABLE `bi_coa_sub_group` (
  `id` int(11) NOT NULL,
  `sub_group_name` text DEFAULT NULL,
  `group_desc` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bi_coa_sub_group`
--

INSERT INTO `bi_coa_sub_group` (`id`, `sub_group_name`, `group_desc`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, 'Import', '', '2021-06-28', '08:01:51 PM', '1', NULL, NULL, NULL),
(2, 'Receivable', '', '2021-06-29', '04:37:23 PM', '1', NULL, NULL, NULL),
(3, 'Local Purchase Account', '', '2021-06-29', '05:03:55 PM', '1', '2021-06-30', '11:35:57 AM', '1'),
(4, 'Cash Acccount', '', '2021-06-29', '05:04:03 PM', '1', '2021-06-30', '11:39:53 AM', '1'),
(5, 'Contracts By Others', '', '2021-06-30', '11:21:28 AM', '1', '2021-06-30', '11:25:05 AM', '1'),
(6, 'Import Contracts', '', '2021-06-30', '11:23:12 AM', '1', NULL, NULL, NULL),
(7, 'Import By LC', '', '2021-06-30', '11:25:26 AM', '1', NULL, NULL, NULL),
(8, 'Properties', '', '2021-06-30', '11:28:42 AM', '1', NULL, NULL, NULL),
(9, 'Local Purchase Deals', '', '2021-06-30', '11:31:56 AM', '1', NULL, NULL, NULL),
(10, 'Purchase / Sale', '', '2021-06-30', '11:36:14 AM', '1', NULL, NULL, NULL),
(12, 'Bank Accounts', '', '2021-06-30', '11:40:03 AM', '1', NULL, NULL, NULL),
(13, 'Horizons Bank Accounts', '', '2021-06-30', '11:40:25 AM', '1', NULL, NULL, NULL),
(14, 'Gulf Bank Accounts', '', '2021-06-30', '11:40:33 AM', '1', NULL, NULL, NULL),
(15, 'Taufiq Bank Accounts ', '', '2021-06-30', '11:40:49 AM', '1', NULL, NULL, NULL),
(16, 'Others Bank Accounts ', '', '2021-06-30', '11:41:23 AM', '1', NULL, NULL, NULL),
(17, 'Buyers', '', '2021-07-01', '10:59:29 AM', '1', NULL, NULL, NULL),
(18, 'Sellers', '', '2021-07-01', '10:59:35 AM', '1', NULL, NULL, NULL),
(19, 'Buyers Sellers Brokers', '', '2021-07-01', '11:00:25 AM', '1', NULL, NULL, NULL),
(20, 'Buyers Sellers', '', '2021-07-01', '11:00:38 AM', '1', NULL, NULL, NULL),
(21, 'Others Receivable', '', '2021-07-01', '11:08:25 AM', '1', NULL, NULL, NULL),
(22, 'Accounts Payable', '', '2021-07-02', '11:46:44 AM', '1', NULL, NULL, NULL),
(23, 'Employees', '', '2021-07-02', '11:49:03 AM', '1', NULL, NULL, NULL),
(24, 'Brokers', '', '2021-07-02', '11:51:03 AM', '1', NULL, NULL, NULL),
(25, 'Godown Expenses Account', '', '2021-07-03', '12:24:33 PM', '1', NULL, NULL, NULL),
(26, 'Shares Trading', '', '2021-07-03', '04:13:20 PM', '1', NULL, NULL, NULL),
(29, 'Others Payable', '', '2021-07-03', '04:29:59 PM', '1', NULL, NULL, NULL),
(31, 'Investment Account', '', '2021-07-03', '06:37:08 PM', '1', NULL, NULL, NULL),
(32, 'Capital Accounts', '', '2021-07-03', '06:38:47 PM', '1', NULL, NULL, NULL),
(33, 'Kabuli Chick Peas', '', '2021-07-28', '11:12:48 AM', '1', NULL, NULL, NULL),
(34, 'Lentils', '', '2021-07-28', '11:14:27 AM', '1', NULL, NULL, NULL),
(35, 'Yellow Peas', '', '2021-07-28', '11:18:56 AM', '1', NULL, NULL, NULL),
(36, 'Purchase PP Bags', '', '2021-07-28', '11:38:45 AM', '1', NULL, NULL, NULL),
(37, 'Godown Expenses Receivable', '', '2021-07-28', '11:40:40 AM', '1', NULL, NULL, NULL),
(38, 'Desi Australia', '', '2021-07-30', '12:00:43 PM', '1', NULL, NULL, NULL),
(39, 'Local Purchases', '', '2021-07-31', '11:41:48 AM', '1', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bi_companies`
--

CREATE TABLE `bi_companies` (
  `id` int(11) NOT NULL,
  `is_default` text DEFAULT NULL,
  `default_branch_ref_id` text DEFAULT NULL,
  `company_name` text DEFAULT NULL,
  `company_phone` text DEFAULT NULL,
  `company_mobile` text DEFAULT NULL,
  `company_email` text DEFAULT NULL,
  `company_address` text DEFAULT NULL,
  `company_logo` text DEFAULT NULL,
  `branches_data` text DEFAULT NULL,
  `branches_ref_ids` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_companies`
--

INSERT INTO `bi_companies` (`id`, `is_default`, `default_branch_ref_id`, `company_name`, `company_phone`, `company_mobile`, `company_email`, `company_address`, `company_logo`, `branches_data`, `branches_ref_ids`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, 'true', '1', 'Taufiq International', '021-32638991', '0321-8242634', 'zeeshanenterprises2007@gmail.com', 'Burns Road Campbell Road Karachi', 'TaufiqInternational_746c8TaufiqInternational_c394clogo.png', NULL, NULL, NULL, NULL, '1', NULL, NULL, NULL),
(2, '', '', 'Horizons Trading Corporation', '021-32638991', '0332-7998831', 'zeeshanenterprises2007@gmail.com', 'Burns Road Campbell Road Karachi', 'HorizonsTradingCorporation_a3ac8YushinTechnologies_30740logo-Final2.png', NULL, NULL, NULL, NULL, '1', NULL, NULL, NULL),
(3, '', '', 'Gulf Trading Corporation', '021-32638991', '0300-8242634', 'zeeshanenterprises2007@gmail.com', 'Burns Road Campbell Road Karachi', 'GulfTradingCorporation_65f2fMuhammadSaleem_e029ebrand-logo.png', NULL, NULL, NULL, NULL, '1', NULL, NULL, NULL),
(4, '', '', 'Muhammad Amin', '021-32638991', '0308-2983759', 'zeeshanenterprises2007@gmail.com', 'Burns Road Campbell Road Karachi', 'MuhammadAmin_ca6acHorizonsTradingCorporation_11691theGadgeFactory-logo.png', NULL, NULL, NULL, NULL, '1', NULL, NULL, NULL),
(5, '', '', 'Muhammad Saleem', '021-32638991', '0321-8242634', 'zeeshanenterprises2007@gmail.com', 'Burns Road Campbell Road Karachi', 'MuhammadSaleem_8fe17GulfTradingCorporation2_de887elementor.png', NULL, NULL, NULL, NULL, '1', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bi_companies_branches`
--

CREATE TABLE `bi_companies_branches` (
  `id` int(11) NOT NULL,
  `is_default` text DEFAULT NULL,
  `company_ref_id` text DEFAULT NULL,
  `branch` text DEFAULT NULL,
  `phone_number` text DEFAULT NULL,
  `mobile_number` text DEFAULT NULL,
  `email` text DEFAULT NULL,
  `address` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `bi_dropdown_list`
--

CREATE TABLE `bi_dropdown_list` (
  `id` int(11) NOT NULL,
  `name` text DEFAULT NULL,
  `list_name` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bi_dropdown_list`
--

INSERT INTO `bi_dropdown_list` (`id`, `name`, `list_name`) VALUES
(1, 'Per Bags', 'brokery_rate'),
(2, 'Per kg rate', 'brokery_rate'),
(3, 'Percentage', 'brokery_rate'),
(4, 'Fixed Amount', 'brokery_rate'),
(5, 'Advance', 'term'),
(6, 'Soda', 'term'),
(7, 'Delivery', 'term'),
(8, 'Date', 'term'),
(9, 'Percentage', 'on_account'),
(10, 'Quantity', 'on_account'),
(11, 'PO', 'py_ref_list'),
(12, 'IM', 'py_ref_list'),
(37, 'Nett', 'brokery_rate'),
(38, 'SO', 'ch_pay_against_ref'),
(39, 'IM', 'ch_pay_against_ref'),
(41, 'Indenting Expenses', 'exp_cat_list'),
(42, 'General Expenses', 'exp_cat_list'),
(43, 'Godown Expenses', 'exp_cat_list');

-- --------------------------------------------------------

--
-- Table structure for table `bi_gj`
--

CREATE TABLE `bi_gj` (
  `id` int(11) NOT NULL,
  `voucher_no` text DEFAULT NULL,
  `gj_date` text DEFAULT NULL,
  `gj_ref_no` text DEFAULT NULL,
  `gj_cross_ref_no` text DEFAULT NULL,
  `po_ref_id` text DEFAULT NULL,
  `por_ref_id` text DEFAULT NULL,
  `so_ref_no` text DEFAULT NULL,
  `so_ref_id` text DEFAULT NULL,
  `sor_ref_id` text DEFAULT NULL,
  `py_ref_id` text DEFAULT NULL,
  `re_ref_id` text NOT NULL,
  `ex_ref_id` text DEFAULT NULL,
  `ch_ref_id` text NOT NULL,
  `company_ref_id` text DEFAULT NULL,
  `branch_ref_id` text DEFAULT NULL,
  `is_default_company` text DEFAULT NULL,
  `amount` text DEFAULT NULL,
  `fixed_brokery_entry` text DEFAULT NULL,
  `entry_name` text DEFAULT NULL,
  `type` text NOT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_gj`
--

INSERT INTO `bi_gj` (`id`, `voucher_no`, `gj_date`, `gj_ref_no`, `gj_cross_ref_no`, `po_ref_id`, `por_ref_id`, `so_ref_no`, `so_ref_id`, `sor_ref_id`, `py_ref_id`, `re_ref_id`, `ex_ref_id`, `ch_ref_id`, `company_ref_id`, `branch_ref_id`, `is_default_company`, `amount`, `fixed_brokery_entry`, `entry_name`, `type`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, 'JV-0001', '2022-05-09', 'PO-0006-2022', NULL, '6', '1', NULL, NULL, NULL, NULL, '', NULL, '', '', '', NULL, '5280000', NULL, NULL, 'PO', '2022-05-20', '10:21:51 AM', '4', NULL, NULL, NULL),
(2, 'JV-0002', '2022-05-09', 'PO-0002-2022', NULL, '2', '2', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '6787446.6666667', NULL, NULL, 'PO', '2022-05-20', '10:41:55 AM', '4', NULL, NULL, NULL),
(3, 'JV-0003', '2022-05-09', 'SO-0001-2022', NULL, NULL, NULL, NULL, '1', '1', NULL, '', NULL, '', '2', '', NULL, '6839100', NULL, NULL, 'SO', '2022-05-20', '10:41:55 AM', '4', NULL, NULL, NULL),
(4, 'JV-0004', '2022-05-09', 'PO-0002-2022', NULL, '2', '3', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '6793773.5185185', NULL, NULL, 'PO', '2022-05-20', '10:42:55 AM', '4', NULL, NULL, NULL),
(5, 'JV-0005', '2022-05-09', 'SO-0001-2022', NULL, NULL, NULL, NULL, '1', '2', NULL, '', NULL, '', '2', '', NULL, '6845475', NULL, NULL, 'SO', '2022-05-20', '10:42:55 AM', '4', NULL, NULL, NULL),
(6, 'JV-0006', '2022-05-06', 'RE-0001-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '1', NULL, '', '1', '1', 'true', '27000000', NULL, NULL, 'RE', '2022-05-21', '10:12:41 AM', '5', '2022-05-21', '10:14:56 AM', '5'),
(7, 'JV-0007', '2022-05-06', 'RE-0002-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '2', NULL, '', '1', '1', 'true', '1600000', NULL, NULL, 'RE', '2022-05-21', '10:13:56 AM', '5', NULL, NULL, NULL),
(8, 'JV-0008', '2022-05-06', 'RE-0003-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '3', NULL, '', '1', '1', 'true', '1300000', NULL, NULL, 'RE', '2022-05-21', '10:15:48 AM', '5', NULL, NULL, NULL),
(9, 'JV-0009', '2022-05-06', 'RE-0004-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '4', NULL, '', '1', '1', 'true', '3000000', NULL, NULL, 'RE', '2022-05-21', '10:16:55 AM', '5', NULL, NULL, NULL),
(10, 'JV-0010', '2022-05-16', 'PO-0007-2022', NULL, '7', '4', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '1426880', NULL, NULL, 'PO', '2022-05-21', '10:20:54 AM', '4', NULL, NULL, NULL),
(11, 'JV-0011', '2022-05-16', 'SO-0003-2022', NULL, NULL, NULL, NULL, '3', '3', NULL, '', NULL, '', '2', '', NULL, '1456000', NULL, NULL, 'SO', '2022-05-21', '10:20:54 AM', '4', NULL, NULL, NULL),
(12, 'JV-0012', '2022-05-06', 'RE-0005-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '5', NULL, '', '1', '1', 'true', '100000', NULL, NULL, 'RE', '2022-05-21', '10:21:30 AM', '5', NULL, NULL, NULL),
(13, 'JV-0013', '2022-05-06', 'RE-0006-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '6', NULL, '', '1', '1', 'true', '2050000', NULL, NULL, 'RE', '2022-05-21', '10:21:55 AM', '5', NULL, NULL, NULL),
(14, 'JV-0014', '2022-05-06', 'RE-0007-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '7', NULL, '', '1', '1', 'true', '355000', NULL, NULL, 'RE', '2022-05-21', '10:22:16 AM', '5', NULL, NULL, NULL),
(15, 'JV-0015', '2022-05-17', 'PO-0007-2022', NULL, '7', '5', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '1012340', NULL, NULL, 'PO', '2022-05-21', '10:22:28 AM', '4', NULL, NULL, NULL),
(16, 'JV-0016', '2022-05-17', 'SO-0003-2022', NULL, NULL, NULL, NULL, '3', '4', NULL, '', NULL, '', '2', '', NULL, '1033000', NULL, NULL, 'SO', '2022-05-21', '10:22:28 AM', '4', NULL, NULL, NULL),
(17, 'JV-0017', '2022-05-07', 'RE-0008-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '8', NULL, '', '1', '1', 'true', '316691', NULL, NULL, 'RE', '2022-05-21', '10:23:04 AM', '5', NULL, NULL, NULL),
(18, 'JV-0018', '2022-05-07', 'RE-0009-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '9', NULL, '', '1', '1', 'true', '55000', NULL, NULL, 'RE', '2022-05-21', '10:23:42 AM', '5', NULL, NULL, NULL),
(19, 'JV-0019', '2022-05-07', 'RE-0010-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '10', NULL, '', '1', '1', 'true', '3799340', NULL, NULL, 'RE', '2022-05-21', '10:24:26 AM', '5', NULL, NULL, NULL),
(20, 'JV-0020', '2022-05-07', 'RE-0011-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '11', NULL, '', '1', '1', 'true', '70875', NULL, NULL, 'RE', '2022-05-21', '10:24:50 AM', '5', NULL, NULL, NULL),
(21, 'JV-0021', '2022-05-09', 'RE-0012-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '12', NULL, '', '1', '1', 'true', '27170000', NULL, NULL, 'RE', '2022-05-21', '10:25:47 AM', '5', NULL, NULL, NULL),
(22, 'JV-0022', '2022-05-09', 'RE-0013-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '13', NULL, '', '1', '1', 'true', '278000', NULL, NULL, 'RE', '2022-05-21', '10:26:19 AM', '5', NULL, NULL, NULL),
(23, 'JV-0023', '2022-05-09', 'RE-0014-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '14', NULL, '', '1', '1', 'true', '1406720', NULL, NULL, 'RE', '2022-05-21', '10:27:33 AM', '5', NULL, NULL, NULL),
(24, 'JV-0024', '2022-05-09', 'RE-0015-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '15', NULL, '', '1', '1', 'true', '100000', NULL, NULL, 'RE', '2022-05-21', '10:28:07 AM', '5', NULL, NULL, NULL),
(25, 'JV-0025', '2022-05-09', 'RE-0016-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '16', NULL, '', '1', '1', 'true', '209939', NULL, NULL, 'RE', '2022-05-21', '10:28:29 AM', '5', '2022-05-25', '10:28:42 AM', '5'),
(26, 'JV-0026', '2022-05-09', 'RE-0017-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '17', NULL, '', '1', '1', 'true', '1500000', NULL, NULL, 'RE', '2022-05-21', '10:29:07 AM', '5', NULL, NULL, NULL),
(27, 'JV-0027', '2022-05-09', 'RE-0018-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '18', NULL, '', '1', '1', 'true', '1100000', NULL, NULL, 'RE', '2022-05-21', '10:29:34 AM', '5', NULL, NULL, NULL),
(28, 'JV-0028', '2022-05-09', 'RE-0019-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '19', NULL, '', '1', '1', 'true', '900000', NULL, NULL, 'RE', '2022-05-21', '10:29:54 AM', '5', NULL, NULL, NULL),
(29, 'JV-0029', '2022-05-09', 'RE-0020-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '20', NULL, '', '1', '1', 'true', '3369702', NULL, NULL, 'RE', '2022-05-21', '10:30:48 AM', '5', NULL, NULL, NULL),
(30, 'JV-0030', '2022-05-09', 'RE-0021-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '21', NULL, '', '1', '1', 'true', '300000', NULL, NULL, 'RE', '2022-05-21', '10:31:10 AM', '5', NULL, NULL, NULL),
(31, 'JV-0031', '2022-05-09', 'RE-0022-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '22', NULL, '', '1', '1', 'true', '710900', NULL, NULL, 'RE', '2022-05-21', '10:31:33 AM', '5', NULL, NULL, NULL),
(32, 'JV-0032', '2022-05-09', 'RE-0023-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '23', NULL, '', '1', '1', 'true', '200000', NULL, NULL, 'RE', '2022-05-21', '10:31:57 AM', '5', NULL, NULL, NULL),
(33, 'JV-0033', '2022-05-09', 'RE-0024-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '24', NULL, '', '1', '1', 'true', '104000', NULL, NULL, 'RE', '2022-05-21', '10:32:22 AM', '5', NULL, NULL, NULL),
(34, 'JV-0034', '2022-05-09', 'RE-0025-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '25', NULL, '', '1', '1', 'true', '300000', NULL, NULL, 'RE', '2022-05-21', '10:32:39 AM', '5', NULL, NULL, NULL),
(35, 'JV-0035', '2022-05-09', 'RE-0026-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '26', NULL, '', '1', '1', 'true', '100000', NULL, NULL, 'RE', '2022-05-21', '10:32:59 AM', '5', NULL, NULL, NULL),
(36, 'JV-0036', '2022-05-09', 'RE-0027-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '27', NULL, '', '1', '1', 'true', '3328', NULL, NULL, 'RE', '2022-05-21', '10:33:15 AM', '5', NULL, NULL, NULL),
(37, 'JV-0037', '2022-05-09', 'RE-0028-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '28', NULL, '', '1', '1', 'true', '74913', NULL, NULL, 'RE', '2022-05-21', '10:36:35 AM', '5', NULL, NULL, NULL),
(38, 'JV-0038', '2022-05-09', 'RE-0029-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '29', NULL, '', '1', '1', 'true', '50000', NULL, NULL, 'RE', '2022-05-21', '10:36:53 AM', '5', NULL, NULL, NULL),
(39, 'JV-0039', '2022-05-09', 'RE-0030-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '30', NULL, '', '1', '1', 'true', '6000', NULL, NULL, 'RE', '2022-05-21', '10:37:24 AM', '5', NULL, NULL, NULL),
(40, 'JV-0040', '2022-05-09', 'RE-0031-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '31', NULL, '', '1', '1', 'true', '2000', NULL, NULL, 'RE', '2022-05-21', '10:38:32 AM', '5', NULL, NULL, NULL),
(41, 'JV-0041', '2022-05-09', 'RE-0032-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '32', NULL, '', '1', '1', 'true', '17500', NULL, NULL, 'RE', '2022-05-21', '10:39:48 AM', '5', NULL, NULL, NULL),
(42, 'JV-0042', '2022-05-10', 'RE-0033-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '33', NULL, '', '1', '1', 'true', '4000000', NULL, NULL, 'RE', '2022-05-21', '10:40:31 AM', '5', NULL, NULL, NULL),
(43, 'JV-0043', '2022-05-09', 'PO-0010-2022', NULL, '10', '6', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '29575950', NULL, NULL, 'PO', '2022-05-21', '10:43:50 AM', '4', NULL, NULL, NULL),
(44, 'JV-0044', '2022-05-10', 'RE-0034-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '34', NULL, '', '1', '1', 'true', '700000', NULL, NULL, 'RE', '2022-05-21', '10:45:45 AM', '5', NULL, NULL, NULL),
(45, 'JV-0045', '2022-05-10', 'RE-0035-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '35', NULL, '', '1', '1', 'true', '2134000', NULL, NULL, 'RE', '2022-05-21', '10:46:49 AM', '5', NULL, NULL, NULL),
(46, 'JV-0046', '2022-05-10', 'RE-0036-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '36', NULL, '', '1', '1', 'true', '340000', NULL, NULL, 'RE', '2022-05-21', '10:47:25 AM', '5', NULL, NULL, NULL),
(47, 'JV-0047', '2022-05-10', 'RE-0037-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '37', NULL, '', '1', '1', 'true', '86100', NULL, NULL, 'RE', '2022-05-21', '10:48:20 AM', '5', NULL, NULL, NULL),
(48, 'JV-0048', '2022-05-10', 'RE-0038-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '38', NULL, '', '1', '1', 'true', '100000', NULL, NULL, 'RE', '2022-05-21', '10:48:46 AM', '5', NULL, NULL, NULL),
(49, 'JV-0049', '2022-05-12', 'PO-0008-2022', NULL, '8', '7', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '3211460', NULL, NULL, 'PO', '2022-05-21', '10:49:18 AM', '4', NULL, NULL, NULL),
(50, 'JV-0050', '2022-05-12', 'SO-0004-2022', NULL, NULL, NULL, NULL, '4', '5', NULL, '', NULL, '', '2', '', NULL, '3342540', NULL, NULL, 'SO', '2022-05-21', '10:49:18 AM', '4', NULL, NULL, NULL),
(51, 'JV-0051', '2022-05-10', 'RE-0039-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '39', NULL, '', '1', '1', 'true', '640000', NULL, NULL, 'RE', '2022-05-21', '10:49:45 AM', '5', NULL, NULL, NULL),
(52, 'JV-0052', '2022-05-10', 'RE-0040-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '40', NULL, '', '1', '1', 'true', '354000', NULL, NULL, 'RE', '2022-05-21', '10:50:16 AM', '5', NULL, NULL, NULL),
(53, 'JV-0053', '2022-05-10', 'RE-0041-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '41', NULL, '', '1', '1', 'true', '250000', NULL, NULL, 'RE', '2022-05-21', '10:50:40 AM', '5', NULL, NULL, NULL),
(54, 'JV-0054', '2022-05-10', 'RE-0042-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '42', NULL, '', '1', '1', 'true', '182400', NULL, NULL, 'RE', '2022-05-21', '10:51:17 AM', '5', NULL, NULL, NULL),
(55, 'JV-0055', '2022-05-10', 'RE-0043-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '43', NULL, '', '1', '1', 'true', '1000000', NULL, NULL, 'RE', '2022-05-21', '10:51:43 AM', '5', NULL, NULL, NULL),
(56, 'JV-0056', '2022-05-10', 'RE-0044-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '44', NULL, '', '1', '1', 'true', '500000', NULL, NULL, 'RE', '2022-05-21', '10:52:11 AM', '5', NULL, NULL, NULL),
(57, 'JV-0057', '2022-05-11', 'RE-0045-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '45', NULL, '', '1', '1', 'true', '700000', NULL, NULL, 'RE', '2022-05-21', '10:52:39 AM', '5', NULL, NULL, NULL),
(58, 'JV-0058', '2022-05-11', 'RE-0046-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '46', NULL, '', '1', '1', 'true', '1800000', NULL, NULL, 'RE', '2022-05-21', '10:53:17 AM', '5', NULL, NULL, NULL),
(59, 'JV-0059', '2022-05-11', 'RE-0047-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '47', NULL, '', '1', '1', 'true', '76900', NULL, NULL, 'RE', '2022-05-21', '10:53:46 AM', '5', NULL, NULL, NULL),
(60, 'JV-0060', '2022-05-11', 'RE-0048-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '48', NULL, '', '1', '1', 'true', '123900', NULL, NULL, 'RE', '2022-05-21', '10:54:23 AM', '5', NULL, NULL, NULL),
(61, 'JV-0061', '2022-05-11', 'RE-0049-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '49', NULL, '', '1', '1', 'true', '225000', NULL, NULL, 'RE', '2022-05-21', '10:54:57 AM', '5', NULL, NULL, NULL),
(62, 'JV-0062', '2022-05-11', 'RE-0050-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '50', NULL, '', '1', '1', 'true', '500000', NULL, NULL, 'RE', '2022-05-21', '10:55:38 AM', '5', NULL, NULL, NULL),
(63, 'JV-0063', '2022-05-12', 'PO-0011-2022', NULL, '11', '8', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '760000', NULL, NULL, 'PO', '2022-05-21', '10:56:08 AM', '4', NULL, NULL, NULL),
(64, 'JV-0064', '2022-05-12', 'SO-0005-2022', NULL, NULL, NULL, NULL, '5', '6', NULL, '', NULL, '', '2', '', NULL, '790000', NULL, NULL, 'SO', '2022-05-21', '10:56:08 AM', '4', NULL, NULL, NULL),
(65, 'JV-0065', '2022-05-11', 'RE-0051-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '51', NULL, '', '1', '1', 'true', '500000', NULL, NULL, 'RE', '2022-05-21', '10:56:11 AM', '5', NULL, NULL, NULL),
(66, 'JV-0066', '2022-05-11', 'RE-0052-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '52', NULL, '', '1', '1', 'true', '517000', NULL, NULL, 'RE', '2022-05-21', '10:57:02 AM', '5', NULL, NULL, NULL),
(67, 'JV-0067', '2022-05-11', 'RE-0053-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '53', NULL, '', '1', '1', 'true', '1000000', NULL, NULL, 'RE', '2022-05-21', '10:57:44 AM', '5', NULL, NULL, NULL),
(68, 'JV-0068', '2022-05-11', 'RE-0054-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '54', NULL, '', '1', '1', 'true', '500000', NULL, NULL, 'RE', '2022-05-21', '10:58:16 AM', '5', NULL, NULL, NULL),
(69, 'JV-0069', '2022-05-11', 'RE-0055-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '55', NULL, '', '1', '1', 'true', '1450000', NULL, NULL, 'RE', '2022-05-21', '10:59:04 AM', '5', '2022-05-25', '10:31:17 AM', '5'),
(70, 'JV-0070', '2022-05-11', 'RE-0056-2022', 'REP-0056-2022', NULL, NULL, NULL, NULL, NULL, NULL, '56', NULL, '', '1', '1', 'true', '500000', NULL, NULL, 'RE', '2022-05-21', '10:59:40 AM', '5', NULL, NULL, NULL),
(71, 'JV-0071', '2022-05-12', 'RE-0057-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '57', NULL, '', '1', '1', 'true', '2060400', NULL, NULL, 'RE', '2022-05-21', '11:02:52 AM', '5', NULL, NULL, NULL),
(72, 'JV-0072', '2022-05-12', 'RE-0058-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '58', NULL, '', '1', '1', 'true', '2500000', NULL, NULL, 'RE', '2022-05-21', '11:05:14 AM', '5', '2022-05-23', '10:12:47 AM', '5'),
(73, 'JV-0073', '2022-05-10', 'RE-0059-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '59', NULL, '', '1', '1', 'true', '1380000', NULL, NULL, 'RE', '2022-05-21', '11:06:07 AM', '5', '2022-05-23', '10:12:23 AM', '5'),
(74, 'JV-0074', '2022-05-10', 'RE-0060-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '60', NULL, '', '1', '1', 'true', '88975', NULL, NULL, 'RE', '2022-05-21', '11:06:34 AM', '5', '2022-05-23', '10:12:04 AM', '5'),
(75, 'JV-0075', '2022-05-12', 'RE-0061-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '61', NULL, '', '1', '1', 'true', '2000000', NULL, NULL, 'RE', '2022-05-21', '11:07:45 AM', '5', '2022-05-23', '10:11:50 AM', '5'),
(76, 'JV-0076', '2022-05-12', 'RE-0062-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '62', NULL, '', '1', '1', 'true', '50000', NULL, NULL, 'RE', '2022-05-21', '11:08:14 AM', '5', NULL, NULL, NULL),
(77, 'JV-0077', '2022-05-12', 'RE-0063-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '63', NULL, '', '1', '1', 'true', '1500000', NULL, NULL, 'RE', '2022-05-21', '11:08:56 AM', '5', NULL, NULL, NULL),
(78, 'JV-0078', '2022-05-12', 'RE-0064-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '64', NULL, '', '1', '1', 'true', '207770', NULL, NULL, 'RE', '2022-05-21', '11:09:18 AM', '5', NULL, NULL, NULL),
(79, 'JV-0079', '2022-05-12', 'RE-0065-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '65', NULL, '', '1', '1', 'true', '359500', NULL, NULL, 'RE', '2022-05-21', '11:09:39 AM', '5', NULL, NULL, NULL),
(80, 'JV-0080', '2022-05-12', 'RE-0066-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '66', NULL, '', '1', '1', 'true', '1500000', NULL, NULL, 'RE', '2022-05-21', '11:10:04 AM', '5', NULL, NULL, NULL),
(81, 'JV-0081', '2022-05-12', 'RE-0067-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '67', NULL, '', '2', '0', '', '270000', NULL, NULL, 'RE', '2022-05-21', '11:10:47 AM', '5', NULL, NULL, NULL),
(82, 'JV-0082', '2022-05-12', 'RE-0068-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '68', NULL, '', '1', '1', 'true', '20000', NULL, NULL, 'RE', '2022-05-21', '11:11:34 AM', '5', NULL, NULL, NULL),
(83, 'JV-0083', '2022-05-12', 'RE-0069-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '69', NULL, '', '1', '1', 'true', '10900', NULL, NULL, 'RE', '2022-05-21', '11:11:51 AM', '5', NULL, NULL, NULL),
(84, 'JV-0084', '2022-05-13', 'RE-0070-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '70', NULL, '', '1', '1', 'true', '106446', NULL, NULL, 'RE', '2022-05-21', '11:12:24 AM', '5', NULL, NULL, NULL),
(85, 'JV-0085', '2022-05-13', 'RE-0071-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '71', NULL, '', '1', '1', 'true', '500000', NULL, NULL, 'RE', '2022-05-21', '11:12:55 AM', '5', NULL, NULL, NULL),
(86, 'JV-0086', '2022-05-12', 'PO-0012-2022', NULL, '12', '9', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '308070', NULL, NULL, 'PO', '2022-05-21', '11:13:25 AM', '4', NULL, NULL, NULL),
(87, 'JV-0087', '2022-05-13', 'RE-0072-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '72', NULL, '', '1', '1', 'true', '1000000', NULL, NULL, 'RE', '2022-05-21', '11:14:01 AM', '5', NULL, NULL, NULL),
(88, 'JV-0088', '2022-05-13', 'RE-0073-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '73', NULL, '', '1', '1', 'true', '500000', NULL, NULL, 'RE', '2022-05-21', '11:14:31 AM', '5', '2022-05-23', '10:11:24 AM', '5'),
(89, 'JV-0089', '2022-05-13', 'RE-0074-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '74', NULL, '', '1', '1', 'true', '10000', NULL, NULL, 'RE', '2022-05-21', '11:14:56 AM', '5', NULL, NULL, NULL),
(90, 'JV-0090', '2022-05-13', 'RE-0075-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '75', NULL, '', '1', '1', 'true', '3900', NULL, NULL, 'RE', '2022-05-21', '11:15:19 AM', '5', NULL, NULL, NULL),
(91, 'JV-0091', '2022-05-13', 'RE-0076-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '76', NULL, '', '1', '1', 'true', '207870', NULL, NULL, 'RE', '2022-05-21', '11:15:44 AM', '5', NULL, NULL, NULL),
(92, 'JV-0092', '2022-05-13', 'RE-0077-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '77', NULL, '', '1', '1', 'true', '1000000', NULL, NULL, 'RE', '2022-05-21', '11:16:10 AM', '5', NULL, NULL, NULL),
(93, 'JV-0093', '2022-05-13', 'RE-0078-2022', 'REP-0078-2022', NULL, NULL, NULL, NULL, NULL, NULL, '78', NULL, '', '1', '1', 'true', '257344', NULL, NULL, 'RE', '2022-05-21', '11:16:45 AM', '5', NULL, NULL, NULL),
(94, 'JV-0094', '2022-05-12', 'SO-0006-2022', NULL, NULL, NULL, NULL, '6', '7', NULL, '', NULL, '', '2', '', NULL, '109313', NULL, NULL, 'SO', '2022-05-21', '11:17:20 AM', '4', NULL, NULL, NULL),
(95, 'JV-0095', '2022-05-12', 'PO-0013-2022', NULL, '13', '10', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '101362.5', NULL, NULL, 'PO', '2022-05-21', '11:17:20 AM', '4', NULL, NULL, NULL),
(96, 'JV-0096', '2022-05-13', 'RE-0079-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '79', NULL, '', '1', '1', 'true', '100000', NULL, NULL, 'RE', '2022-05-21', '11:17:24 AM', '5', NULL, NULL, NULL),
(97, 'JV-0097', '2022-05-13', 'RE-0080-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '80', NULL, '', '1', '1', 'true', '170000', NULL, NULL, 'RE', '2022-05-21', '11:21:06 AM', '5', NULL, NULL, NULL),
(98, 'JV-0098', '2022-05-13', 'RE-0081-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '81', NULL, '', '1', '1', 'true', '100000', NULL, NULL, 'RE', '2022-05-21', '11:21:32 AM', '5', NULL, NULL, NULL),
(99, 'JV-0099', '2022-05-13', 'RE-0082-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '82', NULL, '', '1', '1', 'true', '50000', NULL, NULL, 'RE', '2022-05-21', '11:22:02 AM', '5', NULL, NULL, NULL),
(100, 'JV-0100', '2022-05-16', 'RE-0083-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '83', NULL, '', '1', '1', 'true', '2000000', NULL, NULL, 'RE', '2022-05-21', '11:22:49 AM', '5', NULL, NULL, NULL),
(101, 'JV-0101', '2022-05-16', 'RE-0084-2022', 'REP-0084-2022', NULL, NULL, NULL, NULL, NULL, NULL, '84', NULL, '', '1', '1', 'true', '701380', NULL, NULL, 'RE', '2022-05-21', '11:23:32 AM', '5', NULL, NULL, NULL),
(102, 'JV-0102', '2022-05-16', 'RE-0085-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '85', NULL, '', '1', '1', 'true', '1250000', NULL, NULL, 'RE', '2022-05-21', '11:24:25 AM', '5', NULL, NULL, NULL),
(103, 'JV-0103', '2022-05-16', 'RE-0086-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '86', NULL, '', '1', '1', 'true', '1850000', NULL, NULL, 'RE', '2022-05-21', '11:25:33 AM', '5', '2022-05-23', '10:11:04 AM', '5'),
(104, 'JV-0104', '2022-05-16', 'RE-0087-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '87', NULL, '', '1', '1', 'true', '1500000', NULL, NULL, 'RE', '2022-05-21', '11:26:26 AM', '5', '2022-05-23', '10:10:48 AM', '5'),
(105, 'JV-0105', '2022-05-16', 'RE-0088-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '88', NULL, '', '1', '1', 'true', '408450', NULL, NULL, 'RE', '2022-05-21', '11:27:58 AM', '5', '2022-05-21', '05:02:09 PM', '5'),
(106, 'JV-0106', '2022-05-16', 'RE-0089-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '89', NULL, '', '1', '1', 'true', '990000', NULL, NULL, 'RE', '2022-05-21', '11:28:28 AM', '5', NULL, NULL, NULL),
(107, 'JV-0107', '2022-05-16', 'RE-0090-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '90', NULL, '', '1', '1', 'true', '990000', NULL, NULL, 'RE', '2022-05-21', '11:29:03 AM', '5', NULL, NULL, NULL),
(108, 'JV-0108', '2022-05-16', 'RE-0091-2022', 'REP-0091-2022', NULL, NULL, NULL, NULL, NULL, NULL, '91', NULL, '', '1', '1', 'true', '1122915', NULL, NULL, 'RE', '2022-05-21', '11:29:38 AM', '5', NULL, NULL, NULL),
(109, 'JV-0109', '2022-05-14', 'PO-0014-2022', NULL, '14', '11', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '145800', NULL, NULL, 'PO', '2022-05-21', '11:30:03 AM', '4', NULL, NULL, NULL),
(110, 'JV-0110', '2022-05-16', 'RE-0092-2022', 'REP-0092-2022', NULL, NULL, NULL, NULL, NULL, NULL, '92', NULL, '', '2', '0', '', '2500000', NULL, NULL, 'RE', '2022-05-21', '11:30:28 AM', '5', NULL, NULL, NULL),
(111, 'JV-0111', '2022-05-16', 'RE-0093-2022', 'REP-0093-2022', NULL, NULL, NULL, NULL, NULL, NULL, '93', NULL, '', '2', '0', '', '2500000', NULL, NULL, 'RE', '2022-05-21', '11:31:26 AM', '5', NULL, NULL, NULL),
(112, 'JV-0112', '2022-05-16', 'RE-0094-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '94', NULL, '', '2', '0', '', '70310', NULL, NULL, 'RE', '2022-05-21', '11:32:19 AM', '5', NULL, NULL, NULL),
(113, 'JV-0113', '2022-05-16', 'RE-0095-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '95', NULL, '', '1', '1', 'true', '86000', NULL, NULL, 'RE', '2022-05-21', '11:32:49 AM', '5', NULL, NULL, NULL),
(114, 'JV-0114', '2022-05-16', 'RE-0096-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '96', NULL, '', '1', '1', 'true', '50150', NULL, NULL, 'RE', '2022-05-21', '11:33:11 AM', '5', NULL, NULL, NULL),
(115, 'JV-0115', '2022-05-16', 'RE-0097-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '97', NULL, '', '1', '1', 'true', '2300000', NULL, NULL, 'RE', '2022-05-21', '11:33:54 AM', '5', NULL, NULL, NULL),
(116, 'JV-0116', '2022-05-17', 'RE-0098-2022', 'REP-0098-2022', NULL, NULL, NULL, NULL, NULL, NULL, '98', NULL, '', '1', '1', 'true', '1980000', NULL, NULL, 'RE', '2022-05-21', '11:35:15 AM', '5', NULL, NULL, NULL),
(117, 'JV-0117', '2022-05-16', 'SO-0007-2022', NULL, NULL, NULL, NULL, '7', '8', NULL, '', NULL, '', '2', '', NULL, '86000', NULL, NULL, 'SO', '2022-05-21', '11:35:58 AM', '4', NULL, NULL, NULL),
(118, 'JV-0118', '2022-05-16', 'PO-0015-2022', NULL, '15', '12', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '81500', NULL, NULL, 'PO', '2022-05-21', '11:35:58 AM', '4', NULL, NULL, NULL),
(119, 'JV-0119', '2022-05-17', 'RE-0099-2022', 'REP-0099-2022', NULL, NULL, NULL, NULL, NULL, NULL, '99', NULL, '', '1', '1', 'true', '1740000', NULL, NULL, 'RE', '2022-05-21', '11:36:27 AM', '5', '2022-05-24', '10:47:50 AM', '5'),
(120, 'JV-0120', '2022-05-17', 'RE-0100-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '100', NULL, '', '1', '1', 'true', '1000000', NULL, NULL, 'RE', '2022-05-21', '11:38:17 AM', '5', NULL, NULL, NULL),
(121, 'JV-0121', '2022-05-17', 'RE-0101-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '101', NULL, '', '1', '1', 'true', '100000', NULL, NULL, 'RE', '2022-05-21', '11:39:07 AM', '5', NULL, NULL, NULL),
(122, 'JV-0122', '2022-05-17', 'RE-0102-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '102', NULL, '', '1', '1', 'true', '279897', NULL, NULL, 'RE', '2022-05-21', '11:43:05 AM', '5', NULL, NULL, NULL),
(123, 'JV-0123', '2022-05-17', 'RE-0103-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '103', NULL, '', '1', '1', 'true', '364400', NULL, NULL, 'RE', '2022-05-21', '11:43:31 AM', '5', NULL, NULL, NULL),
(124, 'JV-0124', '2022-05-17', 'RE-0104-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '104', NULL, '', '1', '1', 'true', '400000', NULL, NULL, 'RE', '2022-05-21', '11:43:51 AM', '5', NULL, NULL, NULL),
(125, 'JV-0125', '2022-05-18', 'RE-0105-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '105', NULL, '', '1', '1', 'true', '100000', NULL, NULL, 'RE', '2022-05-21', '11:44:21 AM', '5', NULL, NULL, NULL),
(126, 'JV-0126', '2022-05-18', 'RE-0106-2022', 'REP-0106-2022', NULL, NULL, NULL, NULL, NULL, NULL, '106', NULL, '', '1', '1', 'true', '1000000', NULL, NULL, 'RE', '2022-05-21', '11:44:57 AM', '5', NULL, NULL, NULL),
(127, 'JV-0127', '2022-05-18', 'RE-0107-2022', 'REP-0107-2022', NULL, NULL, NULL, NULL, NULL, NULL, '107', NULL, '', '1', '1', 'true', '1000000', NULL, NULL, 'RE', '2022-05-21', '11:46:17 AM', '5', NULL, NULL, NULL),
(128, 'JV-0128', '2022-05-18', 'RE-0108-2022', 'REP-0108-2022', NULL, NULL, NULL, NULL, NULL, NULL, '108', NULL, '', '1', '1', 'true', '1500000', NULL, NULL, 'RE', '2022-05-21', '11:49:59 AM', '5', NULL, NULL, NULL),
(129, 'JV-0129', '2022-05-18', 'RE-0109-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '109', NULL, '', '1', '1', 'true', '9042', NULL, NULL, 'RE', '2022-05-21', '11:50:40 AM', '5', NULL, NULL, NULL),
(130, 'JV-0130', '2022-05-18', 'RE-0110-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '110', NULL, '', '1', '1', 'true', '103191', NULL, NULL, 'RE', '2022-05-21', '11:52:09 AM', '5', NULL, NULL, NULL),
(131, 'JV-0131', '2022-05-19', 'RE-0111-2022', 'REP-0111-2022', NULL, NULL, NULL, NULL, NULL, NULL, '111', NULL, '', '1', '1', 'true', '1926388', NULL, NULL, 'RE', '2022-05-21', '11:53:09 AM', '5', NULL, NULL, NULL),
(132, 'JV-0132', '2022-05-18', 'PO-0016-2022', NULL, '16', '13', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '4554555', NULL, NULL, 'PO', '2022-05-21', '11:53:13 AM', '4', NULL, NULL, NULL),
(133, 'JV-0133', '2022-05-18', 'SO-0008-2022', NULL, NULL, NULL, NULL, '8', '9', NULL, '', NULL, '', '2', '', NULL, '4664650', NULL, NULL, 'SO', '2022-05-21', '11:53:13 AM', '4', NULL, NULL, NULL),
(134, 'JV-0134', '2022-05-19', 'RE-0112-2022', 'REP-0112-2022', NULL, NULL, NULL, NULL, NULL, NULL, '112', NULL, '', '1', '1', 'true', '220000', NULL, NULL, 'RE', '2022-05-21', '11:53:56 AM', '5', NULL, NULL, NULL),
(135, 'JV-0135', '2022-05-19', 'RE-0113-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '113', NULL, '', '1', '1', 'true', '500000', NULL, NULL, 'RE', '2022-05-21', '11:54:25 AM', '5', NULL, NULL, NULL),
(136, 'JV-0136', '2022-05-19', 'RE-0114-2022', 'REP-0114-2022', NULL, NULL, NULL, NULL, NULL, NULL, '114', NULL, '', '1', '1', 'true', '2298300', NULL, NULL, 'RE', '2022-05-21', '11:54:50 AM', '5', NULL, NULL, NULL),
(137, 'JV-0137', '2022-05-19', 'RE-0115-2022', 'REP-0115-2022', NULL, NULL, NULL, NULL, NULL, NULL, '115', NULL, '', '1', '1', 'true', '1000000', NULL, NULL, 'RE', '2022-05-21', '11:55:18 AM', '5', NULL, NULL, NULL),
(138, 'JV-0138', '2022-05-19', 'RE-0116-2022', 'REP-0116-2022', NULL, NULL, NULL, NULL, NULL, NULL, '116', NULL, '', '1', '1', 'true', '400000', NULL, NULL, 'RE', '2022-05-21', '11:56:05 AM', '5', NULL, NULL, NULL),
(139, 'JV-0139', '2022-05-19', 'RE-0117-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '117', NULL, '', '1', '1', 'true', '125000', NULL, NULL, 'RE', '2022-05-21', '11:56:28 AM', '5', NULL, NULL, NULL),
(140, 'JV-0140', '2022-05-19', 'RE-0118-2022', 'REP-0118-2022', NULL, NULL, NULL, NULL, NULL, NULL, '118', NULL, '', '1', '1', 'true', '1289470', NULL, NULL, 'RE', '2022-05-21', '12:00:04 PM', '5', NULL, NULL, NULL),
(141, 'JV-0141', '2022-05-19', 'RE-0119-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '119', NULL, '', '1', '1', 'true', '339470', NULL, NULL, 'RE', '2022-05-21', '12:00:29 PM', '5', NULL, NULL, NULL),
(142, 'JV-0142', '2022-05-19', 'RE-0120-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '120', NULL, '', '1', '1', 'true', '24050', NULL, NULL, 'RE', '2022-05-21', '12:01:07 PM', '5', NULL, NULL, NULL),
(143, 'JV-0143', '2022-05-19', 'RE-0121-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '121', NULL, '', '1', '1', 'true', '91950', NULL, NULL, 'RE', '2022-05-21', '12:01:27 PM', '5', NULL, NULL, NULL),
(144, 'JV-0144', '2022-05-19', 'RE-0122-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '122', NULL, '', '1', '1', 'true', '411280', NULL, NULL, 'RE', '2022-05-21', '12:01:49 PM', '5', NULL, NULL, NULL),
(145, 'JV-0145', '2022-05-19', 'RE-0123-2022', 'REP-0123-2022', NULL, NULL, NULL, NULL, NULL, NULL, '123', NULL, '', '1', '1', 'true', '950000', NULL, NULL, 'RE', '2022-05-21', '12:02:22 PM', '5', NULL, NULL, NULL),
(146, 'JV-0146', '2022-05-20', 'RE-0124-2022', 'REP-0124-2022', NULL, NULL, NULL, NULL, NULL, NULL, '124', NULL, '', '1', '1', 'true', '990000', NULL, NULL, 'RE', '2022-05-21', '12:03:21 PM', '5', NULL, NULL, NULL),
(147, 'JV-0147', '2022-05-20', 'RE-0125-2022', 'REP-0125-2022', NULL, NULL, NULL, NULL, NULL, NULL, '125', NULL, '', '1', '1', 'true', '294000', NULL, NULL, 'RE', '2022-05-21', '12:03:53 PM', '5', NULL, NULL, NULL),
(148, 'JV-0148', '2022-05-21', 'RE-0126-2022', 'REP-0126-2022', NULL, NULL, NULL, NULL, NULL, NULL, '126', NULL, '', '1', '1', 'true', '2000000', NULL, NULL, 'RE', '2022-05-21', '05:00:21 PM', '5', '2022-05-24', '10:15:17 AM', '5'),
(149, 'JV-0149', '2022-05-08', 'PO-0004-2022', NULL, '4', '14', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '2496053.8641544', NULL, NULL, 'PO', '2022-05-21', '05:33:46 PM', '5', NULL, NULL, NULL),
(150, 'JV-0150', '2022-05-08', 'SO-0002-2022', NULL, NULL, NULL, NULL, '2', '10', NULL, '', NULL, '', '2', '', NULL, '2494080', NULL, NULL, 'SO', '2022-05-21', '05:33:46 PM', '5', NULL, NULL, NULL),
(153, 'JV-0153', '2022-05-06', 'PY-0001-2022', NULL, NULL, NULL, NULL, NULL, NULL, '1', '', NULL, '', '1', '1', 'true', '50000', NULL, NULL, 'PY', '2022-05-23', '10:16:32 AM', '5', '2022-05-23', '10:18:02 AM', '5'),
(154, 'JV-0154', '2022-05-06', 'PY-0002-2022', NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '', '1', '1', 'true', '90000', NULL, NULL, 'PY', '2022-05-23', '10:17:27 AM', '5', '2022-05-23', '10:17:55 AM', '5'),
(155, 'JV-0155', '2022-05-06', 'PY-0003-2022', NULL, NULL, NULL, NULL, NULL, NULL, '3', '', NULL, '', '1', '1', 'true', '250000', NULL, NULL, 'PY', '2022-05-23', '10:18:40 AM', '5', NULL, NULL, NULL),
(156, 'JV-0156', '2022-05-06', 'PY-0004-2022', NULL, NULL, NULL, NULL, NULL, NULL, '4', '', NULL, '', '1', '1', 'true', '30000', NULL, NULL, 'PY', '2022-05-23', '10:19:35 AM', '5', NULL, NULL, NULL),
(157, 'JV-0157', '2022-05-06', 'PY-0005-2022', NULL, NULL, NULL, NULL, NULL, NULL, '5', '', NULL, '', '1', '1', 'true', '25000', NULL, NULL, 'PY', '2022-05-23', '10:22:13 AM', '5', NULL, NULL, NULL),
(158, 'JV-0158', '2022-05-06', 'PY-0006-2022', NULL, NULL, NULL, NULL, NULL, NULL, '6', '', NULL, '', '1', '1', 'true', '150000', NULL, NULL, 'PY', '2022-05-23', '10:23:09 AM', '5', NULL, NULL, NULL),
(159, 'JV-0159', '2022-05-06', 'PY-0007-2022', NULL, NULL, NULL, NULL, NULL, NULL, '7', '', NULL, '', '1', '1', 'true', '12200', NULL, NULL, 'PY', '2022-05-23', '10:24:11 AM', '5', NULL, NULL, NULL),
(160, 'JV-0160', '2022-05-06', 'PY-0008-2022', NULL, NULL, NULL, NULL, NULL, NULL, '8', '', NULL, '', '1', '1', 'true', '15000', NULL, NULL, 'PY', '2022-05-23', '10:25:11 AM', '5', NULL, NULL, NULL),
(161, 'JV-0161', '2022-05-06', 'PY-0009-2022', NULL, NULL, NULL, NULL, NULL, NULL, '9', '', NULL, '', '1', '1', 'true', '5000', NULL, NULL, 'PY', '2022-05-23', '10:25:40 AM', '5', NULL, NULL, NULL),
(162, 'JV-0162', '2022-05-06', 'PY-0010-2022', NULL, NULL, NULL, NULL, NULL, NULL, '10', '', NULL, '', '1', '1', 'true', '5000', NULL, NULL, 'PY', '2022-05-23', '10:26:24 AM', '5', NULL, NULL, NULL),
(163, 'JV-0163', '2022-05-06', 'PY-0011-2022', NULL, NULL, NULL, NULL, NULL, NULL, '11', '', NULL, '', '1', '1', 'true', '363000', NULL, NULL, 'PY', '2022-05-23', '10:27:51 AM', '5', NULL, NULL, NULL),
(164, 'JV-0164', '2022-05-06', 'PY-0012-2022', NULL, NULL, NULL, NULL, NULL, NULL, '12', '', NULL, '', '1', '1', 'true', '76000', NULL, NULL, 'PY', '2022-05-23', '10:28:31 AM', '5', NULL, NULL, NULL),
(165, 'JV-0165', '2022-05-06', 'PY-0013-2022', NULL, NULL, NULL, NULL, NULL, NULL, '13', '', NULL, '', '1', '1', 'true', '68000', NULL, NULL, 'PY', '2022-05-23', '10:31:17 AM', '5', NULL, NULL, NULL),
(166, 'JV-0166', '2022-05-06', 'PY-0014-2022', NULL, NULL, NULL, NULL, NULL, NULL, '14', '', NULL, '', '1', '1', 'true', '50000', NULL, NULL, 'PY', '2022-05-23', '10:31:43 AM', '5', NULL, NULL, NULL),
(167, 'JV-0167', '2022-05-06', 'PY-0015-2022', NULL, NULL, NULL, NULL, NULL, NULL, '15', '', NULL, '', '1', '1', 'true', '33000', NULL, NULL, 'PY', '2022-05-23', '10:32:21 AM', '5', NULL, NULL, NULL),
(168, 'JV-0168', '2022-05-06', 'PY-0016-2022', NULL, NULL, NULL, NULL, NULL, NULL, '16', '', NULL, '', '1', '1', 'true', '3000', NULL, NULL, 'PY', '2022-05-23', '10:33:02 AM', '5', NULL, NULL, NULL),
(169, 'JV-0169', '2022-05-06', 'PY-0017-2022', NULL, NULL, NULL, NULL, NULL, NULL, '17', '', NULL, '', '1', '1', 'true', '27500', NULL, NULL, 'PY', '2022-05-23', '10:33:49 AM', '5', NULL, NULL, NULL),
(170, 'JV-0170', '2022-05-06', 'PY-0018-2022', NULL, NULL, NULL, NULL, NULL, NULL, '18', '', NULL, '', '1', '1', 'true', '24500', NULL, NULL, 'PY', '2022-05-23', '10:34:31 AM', '5', NULL, NULL, NULL),
(171, 'JV-0171', '2022-05-06', 'PY-0019-2022', NULL, NULL, NULL, NULL, NULL, NULL, '19', '', NULL, '', '1', '1', 'true', '28000', NULL, NULL, 'PY', '2022-05-23', '10:35:27 AM', '5', NULL, NULL, NULL),
(172, 'JV-0172', '2022-05-08', 'PO-0004-2022', NULL, '4', '16', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '2610384.2759459', NULL, NULL, 'PO', '2022-05-23', '10:42:22 AM', '4', NULL, NULL, NULL),
(173, 'JV-0173', '2022-05-08', 'SO-0002-2022', NULL, NULL, NULL, NULL, '2', '12', NULL, '', NULL, '', '2', '', NULL, '2608320', NULL, NULL, 'SO', '2022-05-23', '10:42:22 AM', '4', NULL, NULL, NULL),
(174, 'JV-0174', '2022-05-08', 'PO-0004-2022', NULL, '4', '17', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '2457623.4736362', NULL, NULL, 'PO', '2022-05-23', '10:43:03 AM', '4', NULL, NULL, NULL),
(175, 'JV-0175', '2022-05-08', 'SO-0002-2022', NULL, NULL, NULL, NULL, '2', '13', NULL, '', NULL, '', '2', '', NULL, '2455680', NULL, NULL, 'SO', '2022-05-23', '10:43:03 AM', '4', NULL, NULL, NULL),
(176, 'JV-0176', '2022-05-06', 'PY-0020-2022', NULL, NULL, NULL, NULL, NULL, NULL, '20', '', NULL, '', '1', '1', 'true', '1172336', NULL, NULL, 'PY', '2022-05-23', '10:45:59 AM', '5', '2022-05-23', '10:47:12 AM', '5'),
(177, 'JV-0177', '2022-05-08', 'PO-0004-2022', NULL, '4', '18', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '2576757.6842425', NULL, NULL, 'PO', '2022-05-23', '10:46:25 AM', '4', NULL, NULL, NULL),
(178, 'JV-0178', '2022-05-08', 'SO-0002-2022', NULL, NULL, NULL, NULL, '2', '14', NULL, '', NULL, '', '2', '', NULL, '2574720', NULL, NULL, 'SO', '2022-05-23', '10:46:25 AM', '4', NULL, NULL, NULL),
(179, 'JV-0179', '2022-05-08', 'PO-0004-2022', NULL, '4', '19', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '2504700.702021', NULL, NULL, 'PO', '2022-05-23', '10:47:36 AM', '4', NULL, NULL, NULL),
(180, 'JV-0180', '2022-05-08', 'SO-0002-2022', NULL, NULL, NULL, NULL, '2', '15', NULL, '', NULL, '', '2', '', NULL, '2502720', NULL, NULL, 'SO', '2022-05-23', '10:47:36 AM', '4', NULL, NULL, NULL),
(181, 'JV-0181', '2022-05-06', 'PY-0021-2022', NULL, NULL, NULL, NULL, NULL, NULL, '21', '', NULL, '', '1', '1', 'true', '175000', NULL, NULL, 'PY', '2022-05-23', '10:47:42 AM', '5', NULL, NULL, NULL),
(182, 'JV-0182', '2022-05-06', 'PY-0022-2022', NULL, NULL, NULL, NULL, NULL, NULL, '22', '', NULL, '', '1', '1', 'true', '1152584', NULL, NULL, 'PY', '2022-05-23', '10:50:35 AM', '5', NULL, NULL, NULL),
(183, 'JV-0183', '2022-05-06', 'PY-0023-2022', NULL, NULL, NULL, NULL, NULL, NULL, '23', '', NULL, '', '1', '1', 'true', '175000', NULL, NULL, 'PY', '2022-05-23', '10:51:01 AM', '5', NULL, NULL, NULL),
(184, 'JV-0184', '2022-05-06', 'PY-0024-2022', NULL, NULL, NULL, NULL, NULL, NULL, '24', '', NULL, '', '1', '1', 'true', '211480', NULL, NULL, 'PY', '2022-05-23', '10:52:09 AM', '5', NULL, NULL, NULL),
(185, 'JV-0185', '2022-05-06', 'PY-0025-2022', NULL, NULL, NULL, NULL, NULL, NULL, '25', '', NULL, '', '1', '1', 'true', '261800', NULL, NULL, 'PY', '2022-05-23', '10:52:58 AM', '5', NULL, NULL, NULL),
(186, 'JV-0186', '2022-05-06', 'PY-0026-2022', NULL, NULL, NULL, NULL, NULL, NULL, '26', '', NULL, '', '1', '1', 'true', '35000', NULL, NULL, 'PY', '2022-05-23', '10:53:39 AM', '5', NULL, NULL, NULL),
(187, 'JV-0187', '2022-05-07', 'PY-0027-2022', NULL, NULL, NULL, NULL, NULL, NULL, '27', '', NULL, '', '1', '1', 'true', '567', NULL, NULL, 'PY', '2022-05-23', '10:54:16 AM', '5', NULL, NULL, NULL),
(188, 'JV-0188', '2022-05-09', 'PY-0028-2022', NULL, NULL, NULL, NULL, NULL, NULL, '28', '', NULL, '', '1', '1', 'true', '1148558', NULL, NULL, 'PY', '2022-05-23', '10:55:25 AM', '5', '2022-05-23', '10:56:56 AM', '5'),
(189, 'JV-0189', '2022-05-09', 'PY-0029-2022', NULL, NULL, NULL, NULL, NULL, NULL, '29', '', NULL, '', '1', '1', 'true', '175000', NULL, NULL, 'PY', '2022-05-23', '10:55:53 AM', '5', '2022-05-23', '10:57:25 AM', '5'),
(190, 'JV-0190', '2022-05-09', 'PY-0030-2022', NULL, NULL, NULL, NULL, NULL, NULL, '30', '', NULL, '', '1', '1', 'true', '50000', NULL, NULL, 'PY', '2022-05-23', '10:56:20 AM', '5', '2022-05-23', '10:57:34 AM', '5'),
(191, 'JV-0191', '2022-05-09', 'PY-0031-2022', NULL, NULL, NULL, NULL, NULL, NULL, '31', '', NULL, '', '1', '1', 'true', '10000', NULL, NULL, 'PY', '2022-05-23', '10:58:07 AM', '5', NULL, NULL, NULL),
(192, 'JV-0192', '2022-05-09', 'PY-0032-2022', NULL, NULL, NULL, NULL, NULL, NULL, '32', '', NULL, '', '1', '1', 'true', '1134000', NULL, NULL, 'PY', '2022-05-23', '10:59:04 AM', '5', NULL, NULL, NULL),
(193, 'JV-0193', '2022-05-09', 'PY-0033-2022', NULL, NULL, NULL, NULL, NULL, NULL, '33', '', NULL, '', '1', '1', 'true', '5500', NULL, NULL, 'PY', '2022-05-23', '10:59:32 AM', '5', NULL, NULL, NULL),
(194, 'JV-0194', '2022-05-09', 'PY-0034-2022', NULL, NULL, NULL, NULL, NULL, NULL, '34', '', NULL, '', '1', '1', 'true', '5500', NULL, NULL, 'PY', '2022-05-23', '11:00:00 AM', '5', NULL, NULL, NULL),
(195, 'JV-0195', '2022-05-09', 'PY-0035-2022', NULL, NULL, NULL, NULL, NULL, NULL, '35', '', NULL, '', '1', '1', 'true', '3000', NULL, NULL, 'PY', '2022-05-23', '11:01:26 AM', '5', NULL, NULL, NULL),
(196, 'JV-0196', '2022-05-09', 'PY-0036-2022', NULL, NULL, NULL, NULL, NULL, NULL, '36', '', NULL, '', '1', '1', 'true', '45050', NULL, NULL, 'PY', '2022-05-23', '11:03:23 AM', '5', NULL, NULL, NULL),
(197, 'JV-0197', '2022-05-10', 'PY-0037-2022', NULL, NULL, NULL, NULL, NULL, NULL, '37', '', NULL, '', '1', '1', 'true', '1196663', NULL, NULL, 'PY', '2022-05-23', '11:04:43 AM', '5', NULL, NULL, NULL),
(198, 'JV-0198', '2022-05-10', 'PY-0038-2022', NULL, NULL, NULL, NULL, NULL, NULL, '38', '', NULL, '', '1', '1', 'true', '175000', NULL, NULL, 'PY', '2022-05-23', '11:05:16 AM', '5', NULL, NULL, NULL),
(199, 'JV-0199', '2022-05-10', 'PY-0039-2022', NULL, NULL, NULL, NULL, NULL, NULL, '39', '', NULL, '', '1', '1', 'true', '22000', NULL, NULL, 'PY', '2022-05-23', '11:05:53 AM', '5', NULL, NULL, NULL),
(200, 'JV-0200', '2022-05-10', 'PY-0040-2022', NULL, NULL, NULL, NULL, NULL, NULL, '40', '', NULL, '', '1', '1', 'true', '7000', NULL, NULL, 'PY', '2022-05-23', '11:06:37 AM', '5', NULL, NULL, NULL),
(201, 'JV-0201', '2022-05-10', 'PY-0041-2022', NULL, NULL, NULL, NULL, NULL, NULL, '41', '', NULL, '', '1', '1', 'true', '9000', NULL, NULL, 'PY', '2022-05-23', '11:06:56 AM', '5', NULL, NULL, NULL),
(202, 'JV-0202', '2022-05-10', 'PY-0042-2022', NULL, NULL, NULL, NULL, NULL, NULL, '42', '', NULL, '', '1', '1', 'true', '2300000', NULL, NULL, 'PY', '2022-05-23', '11:07:39 AM', '5', NULL, NULL, NULL),
(203, 'JV-0203', '2022-05-11', 'PY-0043-2022', NULL, NULL, NULL, NULL, NULL, NULL, '43', '', NULL, '', '1', '1', 'true', '100000', NULL, NULL, 'PY', '2022-05-23', '11:08:56 AM', '5', NULL, NULL, NULL),
(204, 'JV-0204', '2022-05-11', 'PY-0044-2022', NULL, NULL, NULL, NULL, NULL, NULL, '44', '', NULL, '', '1', '1', 'true', '46000', NULL, NULL, 'PY', '2022-05-23', '11:09:37 AM', '5', NULL, NULL, NULL),
(205, 'JV-0205', '2022-05-11', 'PY-0045-2022', NULL, NULL, NULL, NULL, NULL, NULL, '45', '', NULL, '', '1', '1', 'true', '8000', NULL, NULL, 'PY', '2022-05-23', '11:09:59 AM', '5', NULL, NULL, NULL),
(206, 'JV-0206', '2022-05-11', 'PY-0046-2022', NULL, NULL, NULL, NULL, NULL, NULL, '46', '', NULL, '', '1', '1', 'true', '25000', NULL, NULL, 'PY', '2022-05-23', '11:10:24 AM', '5', NULL, NULL, NULL),
(207, 'JV-0207', '2022-05-11', 'PY-0047-2022', NULL, NULL, NULL, NULL, NULL, NULL, '47', '', NULL, '', '1', '1', 'true', '300000', NULL, NULL, 'PY', '2022-05-23', '11:11:01 AM', '5', NULL, NULL, NULL),
(208, 'JV-0208', '2022-05-12', 'PY-0048-2022', NULL, NULL, NULL, NULL, NULL, NULL, '48', '', NULL, '', '1', '1', 'true', '59000', NULL, NULL, 'PY', '2022-05-23', '11:11:29 AM', '5', NULL, NULL, NULL),
(209, 'JV-0209', '2022-05-13', 'PY-0049-2022', NULL, NULL, NULL, NULL, NULL, NULL, '49', '', NULL, '', '1', '1', 'true', '50000', NULL, NULL, 'PY', '2022-05-23', '11:12:03 AM', '5', NULL, NULL, NULL),
(210, 'JV-0210', '2022-05-13', 'PY-0050-2022', NULL, NULL, NULL, NULL, NULL, NULL, '50', '', NULL, '', '1', '1', 'true', '2200000', NULL, NULL, 'PY', '2022-05-23', '11:12:47 AM', '5', NULL, NULL, NULL),
(211, 'JV-0211', '2022-05-13', 'PY-0051-2022', NULL, NULL, NULL, NULL, NULL, NULL, '51', '', NULL, '', '1', '1', 'true', '6100', NULL, NULL, 'PY', '2022-05-23', '11:13:29 AM', '5', NULL, NULL, NULL),
(212, 'JV-0212', '2022-05-13', 'PY-0052-2022', NULL, NULL, NULL, NULL, NULL, NULL, '52', '', NULL, '', '1', '1', 'true', '5900', NULL, NULL, 'PY', '2022-05-23', '11:14:20 AM', '5', NULL, NULL, NULL),
(213, 'JV-0213', '2022-05-14', 'PY-0053-2022', NULL, NULL, NULL, NULL, NULL, NULL, '53', '', NULL, '', '1', '1', 'true', '12550', NULL, NULL, 'PY', '2022-05-23', '11:14:55 AM', '5', NULL, NULL, NULL),
(214, 'JV-0214', '2022-05-14', 'PY-0054-2022', NULL, NULL, NULL, NULL, NULL, NULL, '54', '', NULL, '', '1', '1', 'true', '9433', NULL, NULL, 'PY', '2022-05-23', '11:15:24 AM', '5', NULL, NULL, NULL),
(215, 'JV-0215', '2022-05-16', 'PY-0055-2022', NULL, NULL, NULL, NULL, NULL, NULL, '55', '', NULL, '', '1', '1', 'true', '9700', NULL, NULL, 'PY', '2022-05-23', '11:16:22 AM', '5', NULL, NULL, NULL),
(216, 'JV-0216', '2022-05-16', 'PY-0056-2022', NULL, NULL, NULL, NULL, NULL, NULL, '56', '', NULL, '', '1', '1', 'true', '4100', NULL, NULL, 'PY', '2022-05-23', '11:17:01 AM', '5', NULL, NULL, NULL),
(217, 'JV-0217', '2022-05-17', 'PY-0057-2022', NULL, NULL, NULL, NULL, NULL, NULL, '57', '', NULL, '', '1', '1', 'true', '50000', NULL, NULL, 'PY', '2022-05-23', '11:17:31 AM', '5', NULL, NULL, NULL),
(218, 'JV-0218', '2022-05-18', 'PY-0058-2022', NULL, NULL, NULL, NULL, NULL, NULL, '58', '', NULL, '', '1', '1', 'true', '2310', NULL, NULL, 'PY', '2022-05-23', '11:17:58 AM', '5', NULL, NULL, NULL),
(219, 'JV-0219', '2022-05-19', 'PY-0059-2022', NULL, NULL, NULL, NULL, NULL, NULL, '59', '', NULL, '', '1', '1', 'true', '86720', NULL, NULL, 'PY', '2022-05-23', '11:18:42 AM', '5', '2022-05-23', '11:19:06 AM', '5'),
(220, 'JV-0220', '2022-05-19', 'PY-0060-2022', NULL, NULL, NULL, NULL, NULL, NULL, '60', '', NULL, '', '1', '1', 'true', '91950', NULL, NULL, 'PY', '2022-05-23', '11:20:06 AM', '5', NULL, NULL, NULL),
(221, 'JV-0221', '2022-05-19', 'PY-0061-2022', NULL, NULL, NULL, NULL, NULL, NULL, '61', '', NULL, '', '1', '1', 'true', '25000', NULL, NULL, 'PY', '2022-05-23', '11:20:45 AM', '5', NULL, NULL, NULL),
(222, 'JV-0222', '2022-05-19', 'PY-0062-2022', NULL, NULL, NULL, NULL, NULL, NULL, '62', '', NULL, '', '1', '1', 'true', '406000', NULL, NULL, 'PY', '2022-05-23', '11:21:31 AM', '5', NULL, NULL, NULL),
(223, 'JV-0223', '2022-05-19', 'PY-0063-2022', NULL, NULL, NULL, NULL, NULL, NULL, '63', '', NULL, '', '1', '1', 'true', '8160', NULL, NULL, 'PY', '2022-05-23', '11:22:00 AM', '5', NULL, NULL, NULL),
(224, 'JV-0224', '2022-05-19', 'PY-0064-2022', NULL, NULL, NULL, NULL, NULL, NULL, '64', '', NULL, '', '1', '1', 'true', '6310', NULL, NULL, 'PY', '2022-05-23', '11:23:04 AM', '5', NULL, NULL, NULL),
(225, 'JV-0225', '2022-05-19', 'PY-0065-2022', NULL, NULL, NULL, NULL, NULL, NULL, '65', '', NULL, '', '1', '1', 'true', '2570', NULL, NULL, 'PY', '2022-05-23', '11:24:06 AM', '5', NULL, NULL, NULL),
(226, 'JV-0226', '2022-05-20', 'PY-0066-2022', NULL, NULL, NULL, NULL, NULL, NULL, '66', '', NULL, '', '1', '1', 'true', '360', NULL, NULL, 'PY', '2022-05-23', '11:24:32 AM', '5', NULL, NULL, NULL),
(227, 'JV-0227', '2022-05-20', 'PY-0067-2022', NULL, NULL, NULL, NULL, NULL, NULL, '67', '', NULL, '', '1', '1', 'true', '42941', NULL, NULL, 'PY', '2022-05-23', '11:25:15 AM', '5', NULL, NULL, NULL),
(228, 'JV-0228', '2022-05-20', 'PY-0068-2022', NULL, NULL, NULL, NULL, NULL, NULL, '68', '', NULL, '', '1', '1', 'true', '20000', NULL, NULL, 'PY', '2022-05-23', '11:25:52 AM', '5', NULL, NULL, NULL),
(229, 'JV-0229', '2022-05-21', 'RE-0127-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '127', NULL, '', '1', '1', 'true', '5500', NULL, NULL, 'RE', '2022-05-24', '10:24:08 AM', '5', NULL, NULL, NULL),
(230, 'JV-0230', '2022-05-21', 'RE-0128-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '128', NULL, '', '1', '1', 'true', '125000', NULL, NULL, 'RE', '2022-05-24', '10:25:06 AM', '5', NULL, NULL, NULL),
(231, 'JV-0231', '2022-05-23', 'RE-0129-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '129', NULL, '', '1', '1', 'true', '7500000', NULL, NULL, 'RE', '2022-05-24', '10:26:02 AM', '5', NULL, NULL, NULL),
(232, 'JV-0232', '2022-05-23', 'RE-0130-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '130', NULL, '', '1', '1', 'true', '1128500', NULL, NULL, 'RE', '2022-05-24', '10:27:04 AM', '5', NULL, NULL, NULL),
(233, 'JV-0233', '2022-05-23', 'RE-0131-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '131', NULL, '', '1', '1', 'true', '3000000', NULL, NULL, 'RE', '2022-05-24', '10:27:49 AM', '5', NULL, NULL, NULL),
(234, 'JV-0234', '2022-05-23', 'RE-0132-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '132', NULL, '', '1', '1', 'true', '600000', NULL, NULL, 'RE', '2022-05-24', '10:28:28 AM', '5', NULL, NULL, NULL),
(235, 'JV-0235', '2022-05-23', 'RE-0133-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '133', NULL, '', '1', '1', 'true', '1500000', NULL, NULL, 'RE', '2022-05-24', '10:28:51 AM', '5', NULL, NULL, NULL),
(236, 'JV-0236', '2022-05-23', 'RE-0134-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '134', NULL, '', '1', '1', 'true', '288415', NULL, NULL, 'RE', '2022-05-24', '10:29:20 AM', '5', NULL, NULL, NULL),
(237, 'JV-0237', '2022-05-23', 'RE-0135-2022', 'REP-0135-2022', NULL, NULL, NULL, NULL, NULL, NULL, '135', NULL, '', '1', '1', 'true', '500000', NULL, NULL, 'RE', '2022-05-24', '10:30:03 AM', '5', NULL, NULL, NULL),
(238, 'JV-0238', '2022-05-23', 'RE-0136-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '136', NULL, '', '1', '1', 'true', '1500000', NULL, NULL, 'RE', '2022-05-24', '10:30:23 AM', '5', NULL, NULL, NULL),
(239, 'JV-0239', '2022-05-23', 'RE-0137-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '137', NULL, '', '1', '1', 'true', '1980000', NULL, NULL, 'RE', '2022-05-24', '10:30:52 AM', '5', NULL, NULL, NULL),
(240, 'JV-0240', '2022-05-23', 'RE-0138-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '138', NULL, '', '1', '1', 'true', '100000', NULL, NULL, 'RE', '2022-05-24', '10:31:11 AM', '5', NULL, NULL, NULL),
(241, 'JV-0241', '2022-05-23', 'RE-0139-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '139', NULL, '', '1', '1', 'true', '50000', NULL, NULL, 'RE', '2022-05-24', '10:31:34 AM', '5', NULL, NULL, NULL),
(242, 'JV-0242', '2022-05-23', 'RE-0140-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '140', NULL, '', '1', '1', 'true', '30000', NULL, NULL, 'RE', '2022-05-24', '10:32:07 AM', '5', NULL, NULL, NULL),
(243, 'JV-0243', '2022-05-21', 'PY-0069-2022', NULL, NULL, NULL, NULL, NULL, NULL, '69', '', NULL, '', '1', '1', 'true', '9549', NULL, NULL, 'PY', '2022-05-24', '10:33:34 AM', '5', NULL, NULL, NULL),
(244, 'JV-0244', '2022-05-21', 'PY-0070-2022', NULL, NULL, NULL, NULL, NULL, NULL, '70', '', NULL, '', '1', '1', 'true', '35000', NULL, NULL, 'PY', '2022-05-24', '10:34:02 AM', '5', NULL, NULL, NULL),
(245, 'JV-0245', '2022-05-23', 'PY-0071-2022', NULL, NULL, NULL, NULL, NULL, NULL, '71', '', NULL, '', '1', '1', 'true', '5000', NULL, NULL, 'PY', '2022-05-24', '10:34:24 AM', '5', NULL, NULL, NULL),
(246, 'JV-0246', '2022-05-23', 'PY-0072-2022', NULL, NULL, NULL, NULL, NULL, NULL, '72', '', NULL, '', '1', '1', 'true', '360000', NULL, NULL, 'PY', '2022-05-24', '10:34:59 AM', '5', NULL, NULL, NULL),
(247, 'JV-0247', '2022-05-23', 'RE-0141-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '141', NULL, '', '1', '1', 'true', '760000', NULL, NULL, 'RE', '2022-05-25', '10:16:53 AM', '5', NULL, NULL, NULL);
INSERT INTO `bi_gj` (`id`, `voucher_no`, `gj_date`, `gj_ref_no`, `gj_cross_ref_no`, `po_ref_id`, `por_ref_id`, `so_ref_no`, `so_ref_id`, `sor_ref_id`, `py_ref_id`, `re_ref_id`, `ex_ref_id`, `ch_ref_id`, `company_ref_id`, `branch_ref_id`, `is_default_company`, `amount`, `fixed_brokery_entry`, `entry_name`, `type`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(248, 'JV-0248', '2022-05-23', 'RE-0142-2022', 'REP-0142-2022', NULL, NULL, NULL, NULL, NULL, NULL, '142', NULL, '', '1', '1', 'true', '990000', NULL, NULL, 'RE', '2022-05-25', '10:17:57 AM', '5', NULL, NULL, NULL),
(249, 'JV-0249', '2022-05-23', 'RE-0143-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '143', NULL, '', '1', '1', 'true', '136600', NULL, NULL, 'RE', '2022-05-25', '10:18:34 AM', '5', NULL, NULL, NULL),
(250, 'JV-0250', '2022-05-24', 'RE-0144-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '144', NULL, '', '1', '1', 'true', '2270000', NULL, NULL, 'RE', '2022-05-25', '10:21:16 AM', '5', NULL, NULL, NULL),
(251, 'JV-0251', '2022-05-24', 'RE-0145-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '145', NULL, '', '1', '1', 'true', '1333900', NULL, NULL, 'RE', '2022-05-25', '10:22:25 AM', '5', NULL, NULL, NULL),
(252, 'JV-0252', '2022-05-24', 'RE-0146-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '146', NULL, '', '1', '1', 'true', '1900000', NULL, NULL, 'RE', '2022-05-25', '10:23:10 AM', '5', NULL, NULL, NULL),
(253, 'JV-0253', '2022-05-24', 'RE-0147-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '147', NULL, '', '1', '1', 'true', '980000', NULL, NULL, 'RE', '2022-05-25', '10:23:51 AM', '5', NULL, NULL, NULL),
(254, 'JV-0254', '2022-05-24', 'RE-0148-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '148', NULL, '', '1', '1', 'true', '400000', NULL, NULL, 'RE', '2022-05-25', '10:24:16 AM', '5', NULL, NULL, NULL),
(255, 'JV-0255', '2022-05-24', 'RE-0149-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '149', NULL, '', '1', '1', 'true', '366000', NULL, NULL, 'RE', '2022-05-25', '10:24:50 AM', '5', NULL, NULL, NULL),
(256, 'JV-0256', '2022-05-24', 'RE-0150-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '150', NULL, '', '1', '1', 'true', '1800', NULL, NULL, 'RE', '2022-05-25', '10:25:17 AM', '5', NULL, NULL, NULL),
(257, 'JV-0257', '2022-05-24', 'RE-0151-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '151', NULL, '', '1', '1', 'true', '4000', NULL, NULL, 'RE', '2022-05-25', '10:25:49 AM', '5', NULL, NULL, NULL),
(258, 'JV-0258', '2022-05-24', 'RE-0152-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '152', NULL, '', '1', '1', 'true', '30000', NULL, NULL, 'RE', '2022-05-25', '10:26:10 AM', '5', NULL, NULL, NULL),
(259, 'JV-0259', '2022-05-24', 'RE-0153-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '153', NULL, '', '1', '1', 'true', '10700', NULL, NULL, 'RE', '2022-05-25', '10:26:31 AM', '5', NULL, NULL, NULL),
(260, 'JV-0260', '2022-05-23', 'PY-0073-2022', NULL, NULL, NULL, NULL, NULL, NULL, '73', '', NULL, '', '1', '1', 'true', '10000', NULL, NULL, 'PY', '2022-05-25', '10:33:03 AM', '5', NULL, NULL, NULL),
(261, 'JV-0261', '2022-05-24', 'PY-0074-2022', NULL, NULL, NULL, NULL, NULL, NULL, '74', '', NULL, '', '1', '1', 'true', '2560555', NULL, NULL, 'PY', '2022-05-25', '10:37:39 AM', '5', NULL, NULL, NULL),
(262, 'JV-0262', '2022-05-24', 'PY-0075-2022', NULL, NULL, NULL, NULL, NULL, NULL, '75', '', NULL, '', '1', '1', 'true', '377662', NULL, NULL, 'PY', '2022-05-25', '10:38:08 AM', '5', NULL, NULL, NULL),
(263, 'JV-0263', '2022-05-24', 'PY-0076-2022', NULL, NULL, NULL, NULL, NULL, NULL, '76', '', NULL, '', '1', '1', 'true', '8006995', NULL, NULL, 'PY', '2022-05-25', '10:38:53 AM', '5', NULL, NULL, NULL),
(264, 'JV-0264', '2022-05-24', 'PY-0077-2022', NULL, NULL, NULL, NULL, NULL, NULL, '77', '', NULL, '', '1', '1', 'true', '59500', NULL, NULL, 'PY', '2022-05-25', '10:41:41 AM', '5', NULL, NULL, NULL),
(265, 'JV-0265', '2022-05-24', 'PY-0078-2022', NULL, NULL, NULL, NULL, NULL, NULL, '78', '', NULL, '', '1', '1', 'true', '3000', NULL, NULL, 'PY', '2022-05-25', '10:42:16 AM', '5', NULL, NULL, NULL),
(266, 'JV-0266', '2022-05-24', 'PY-0079-2022', NULL, NULL, NULL, NULL, NULL, NULL, '79', '', NULL, '', '1', '1', 'true', '11880', NULL, NULL, 'PY', '2022-05-25', '10:43:33 AM', '5', NULL, NULL, NULL),
(267, 'JV-0267', '2022-05-09', 'CH-0001-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '1', '1', '1', 'true', '100000', NULL, NULL, 'CH', '2022-05-25', '11:02:15 AM', '5', NULL, NULL, NULL),
(268, 'JV-0268', '2022-05-09', 'CH-0003-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '3', '1', '1', 'true', '4600000', NULL, NULL, 'CH', '2022-05-25', '11:06:41 AM', '5', NULL, NULL, NULL),
(269, 'JV-0269', '2022-05-09', 'CH-0004-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '4', '1', '1', 'true', '4600000', NULL, NULL, 'CH', '2022-05-25', '11:08:00 AM', '5', NULL, NULL, NULL),
(270, 'JV-0270', '2022-05-10', 'CH-0005-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '5', '1', '1', 'true', '14000', NULL, NULL, 'CH', '2022-05-25', '11:09:21 AM', '5', NULL, NULL, NULL),
(271, 'JV-0271', '2022-05-11', 'CH-0006-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '6', '1', '1', 'true', '100000', NULL, NULL, 'CH', '2022-05-25', '11:10:37 AM', '5', NULL, NULL, NULL),
(272, 'JV-0272', '2022-05-12', 'CH-0007-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '7', '1', '1', 'true', '4000', NULL, NULL, 'CH', '2022-05-25', '11:11:36 AM', '5', NULL, NULL, NULL),
(273, 'JV-0273', '2022-05-10', 'CH-0008-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '8', '1', '1', 'true', '450000', NULL, NULL, 'CH', '2022-05-25', '11:13:00 AM', '5', NULL, NULL, NULL),
(274, 'JV-0274', '2022-05-11', 'CH-0009-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '9', '1', '1', 'true', '60000', NULL, NULL, 'CH', '2022-05-25', '11:14:23 AM', '5', NULL, NULL, NULL),
(275, 'JV-0275', '2022-05-10', 'CH-0010-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '10', '1', '1', 'true', '700000', NULL, NULL, 'CH', '2022-05-25', '11:15:38 AM', '5', NULL, NULL, NULL),
(276, 'JV-0276', '2022-05-10', 'CH-0011-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '11', '1', '1', 'true', '600000', NULL, NULL, 'CH', '2022-05-25', '11:16:51 AM', '5', NULL, NULL, NULL),
(277, 'JV-0277', '2022-05-10', 'CH-0012-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '12', '1', '1', 'true', '200000', NULL, NULL, 'CH', '2022-05-25', '11:18:34 AM', '5', NULL, NULL, NULL),
(278, 'JV-0278', '2022-05-10', 'CH-0013-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '13', '1', '1', 'true', '500000', NULL, NULL, 'CH', '2022-05-25', '11:19:50 AM', '5', NULL, NULL, NULL),
(279, 'JV-0279', '2022-05-10', 'CH-0014-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '14', '1', '1', 'true', '700000', NULL, NULL, 'CH', '2022-05-25', '11:20:52 AM', '5', NULL, NULL, NULL),
(280, 'JV-0280', '2022-05-10', 'CH-0015-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '15', '1', '1', 'true', '100000', NULL, NULL, 'CH', '2022-05-25', '11:21:40 AM', '5', NULL, NULL, NULL),
(281, 'JV-0281', '2022-05-13', 'CH-0016-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '16', '1', '1', 'true', '300000', NULL, NULL, 'CH', '2022-05-25', '11:27:39 AM', '5', NULL, NULL, NULL),
(282, 'JV-0282', '2022-05-12', 'CH-0017-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '17', '1', '1', 'true', '125750', NULL, NULL, 'CH', '2022-05-25', '11:28:53 AM', '5', NULL, NULL, NULL),
(283, 'JV-0283', '2022-05-12', 'CH-0019-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '19', '1', '1', 'true', '134000', NULL, NULL, 'CH', '2022-05-25', '11:31:38 AM', '5', NULL, NULL, NULL),
(284, 'JV-0284', '2022-05-13', 'CH-0020-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '20', '1', '1', 'true', '100000', NULL, NULL, 'CH', '2022-05-25', '11:32:32 AM', '5', NULL, NULL, NULL),
(285, 'JV-0285', '2022-05-25', 'RE-0154-2022', 'REP-0154-2022', NULL, NULL, NULL, NULL, NULL, NULL, '154', NULL, '', '1', '1', 'true', '1000000', NULL, NULL, 'RE', '2022-05-26', '10:19:57 AM', '5', NULL, NULL, NULL),
(286, 'JV-0286', '2022-05-25', 'RE-0155-2022', 'REP-0155-2022', NULL, NULL, NULL, NULL, NULL, NULL, '155', NULL, '', '1', '1', 'true', '500000', NULL, NULL, 'RE', '2022-05-26', '10:21:34 AM', '5', NULL, NULL, NULL),
(287, 'JV-0287', '2022-05-25', 'RE-0156-2022', 'REP-0156-2022', NULL, NULL, NULL, NULL, NULL, NULL, '156', NULL, '', '1', '1', 'true', '1100000', NULL, NULL, 'RE', '2022-05-26', '10:22:50 AM', '5', NULL, NULL, NULL),
(288, 'JV-0288', '2022-05-25', 'RE-0157-2022', 'REP-0157-2022', NULL, NULL, NULL, NULL, NULL, NULL, '157', NULL, '', '1', '1', 'true', '1500000', NULL, NULL, 'RE', '2022-05-26', '10:23:29 AM', '5', NULL, NULL, NULL),
(289, 'JV-0289', '2022-05-25', 'RE-0158-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '158', NULL, '', '1', '1', 'true', '300000', NULL, NULL, 'RE', '2022-05-26', '10:24:08 AM', '5', NULL, NULL, NULL),
(290, 'JV-0290', '2022-05-25', 'RE-0159-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '159', NULL, '', '1', '1', 'true', '384000', NULL, NULL, 'RE', '2022-05-26', '10:24:33 AM', '5', NULL, NULL, NULL),
(291, 'JV-0291', '2022-05-25', 'RE-0160-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '160', NULL, '', '1', '1', 'true', '122230', NULL, NULL, 'RE', '2022-05-26', '10:25:18 AM', '5', NULL, NULL, NULL),
(292, 'JV-0292', '2022-05-25', 'PY-0080-2022', NULL, NULL, NULL, NULL, NULL, NULL, '80', '', NULL, '', '1', '1', 'true', '50000', NULL, NULL, 'PY', '2022-05-26', '10:26:45 AM', '5', NULL, NULL, NULL),
(293, 'JV-0293', '2022-05-25', 'PY-0081-2022', NULL, NULL, NULL, NULL, NULL, NULL, '81', '', NULL, '', '1', '1', 'true', '205880', NULL, NULL, 'PY', '2022-05-26', '10:29:00 AM', '5', NULL, NULL, NULL),
(294, 'JV-0294', '2022-05-25', 'PY-0082-2022', NULL, NULL, NULL, NULL, NULL, NULL, '82', '', NULL, '', '1', '1', 'true', '23000', NULL, NULL, 'PY', '2022-05-26', '10:29:40 AM', '5', NULL, NULL, NULL),
(295, 'JV-0295', '2022-05-17', 'PO-0140-2022', NULL, '7', '20', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '704620', NULL, NULL, 'PO', '2022-05-26', '10:39:17 AM', '4', NULL, NULL, NULL),
(296, 'JV-0296', '2022-05-17', 'SO-0387-2022', NULL, NULL, NULL, NULL, '3', '16', NULL, '', NULL, '', '2', '', NULL, '719000', NULL, NULL, 'SO', '2022-05-26', '10:39:17 AM', '4', NULL, NULL, NULL),
(297, 'JV-0297', '2022-05-12', 'PO-0139-2022', NULL, '9', '21', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '3154125', NULL, NULL, 'PO', '2022-05-26', '10:45:30 AM', '4', NULL, NULL, NULL),
(298, 'JV-0298', '2022-05-12', 'SO-0386-2022', NULL, NULL, NULL, NULL, '15', '17', NULL, '', NULL, '', '2', '', NULL, '3137950', NULL, NULL, 'SO', '2022-05-26', '10:45:30 AM', '4', NULL, NULL, NULL),
(299, 'JV-0299', '2022-05-10', 'SO-0379-2022', NULL, NULL, NULL, NULL, '10', '18', NULL, '', NULL, '', '2', '', NULL, '6856760', NULL, NULL, 'SO', '2022-05-26', '11:12:10 AM', '4', NULL, NULL, NULL),
(300, 'JV-0300', '2022-05-09', 'SO-0385-2022', NULL, NULL, NULL, NULL, '13', '19', NULL, '', NULL, '', '2', '', NULL, '166005', NULL, NULL, 'SO', '2022-05-26', '11:13:53 AM', '4', NULL, NULL, NULL),
(301, 'JV-0301', '2022-05-12', 'CH-0021-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '21', '1', '1', 'true', '203000', NULL, NULL, 'CH', '2022-05-27', '10:27:55 AM', '5', NULL, NULL, NULL),
(302, 'JV-0302', '2022-05-16', 'CH-0022-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '22', '1', '1', 'true', '100000', NULL, NULL, 'CH', '2022-05-27', '10:29:11 AM', '5', NULL, NULL, NULL),
(303, 'JV-0303', '2022-05-17', 'CH-0023-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '23', '1', '1', 'true', '100000', NULL, NULL, 'CH', '2022-05-27', '10:30:42 AM', '5', NULL, NULL, NULL),
(304, 'JV-0304', '2022-05-12', 'SO-0384-2022', NULL, NULL, NULL, NULL, '14', '20', NULL, '', NULL, '', '2', '', NULL, '6029100', NULL, NULL, 'SO', '2022-05-27', '10:49:45 AM', '4', NULL, NULL, NULL),
(305, 'JV-0305', '2022-05-18', 'PO-0151-2022', NULL, '20', '22', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '7848000', NULL, NULL, 'PO', '2022-05-27', '11:18:28 AM', '4', NULL, NULL, NULL),
(306, 'JV-0306', '2022-05-18', 'SO-0397-2022', NULL, NULL, NULL, NULL, '18', '21', NULL, '', NULL, '', '2', '', NULL, '8064000', NULL, NULL, 'SO', '2022-05-27', '11:18:28 AM', '4', NULL, NULL, NULL),
(307, 'JV-0307', '2022-05-20', 'SO-0395-2022', NULL, NULL, NULL, NULL, '17', '22', NULL, '', NULL, '', '2', '', NULL, '4536950', NULL, NULL, 'SO', '2022-05-27', '11:20:20 AM', '4', NULL, NULL, NULL),
(308, 'JV-0308', '2022-05-20', 'PO-0150-2022', NULL, '19', '23', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '4415150', NULL, NULL, 'PO', '2022-05-27', '11:20:20 AM', '4', NULL, NULL, NULL),
(309, 'JV-0309', '2022-03-16', 'PO-0084-2022', NULL, '25', '24', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '23920', NULL, NULL, 'PO', '2022-05-27', '11:37:01 AM', '4', NULL, NULL, NULL),
(310, 'JV-0310', '2022-05-06', 'GJ-0001-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '', '1', '1', 'true', '23920.00', NULL, '', 'GJ', '2022-05-27', '11:44:17 AM', '4', '2022-05-28', '11:23:22 AM', '5'),
(311, 'JV-0311', '2022-05-13', 'SO-0391-2022', NULL, NULL, NULL, NULL, '19', '23', NULL, '', NULL, '', '1', '', NULL, '961700', NULL, NULL, 'SO', '2022-05-27', '11:47:13 AM', '4', NULL, NULL, NULL),
(312, 'JV-0312', '2022-03-22', 'PO-0096-2022', NULL, '26', '25', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '20880', NULL, NULL, 'PO', '2022-05-27', '11:58:44 AM', '4', NULL, NULL, NULL),
(313, 'JV-0313', '2022-05-06', 'GJ-0002-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '', '1', '1', 'true', '20880.00', NULL, '', 'GJ', '2022-05-27', '12:00:22 PM', '4', '2022-05-28', '11:23:15 AM', '5'),
(314, 'JV-0314', '2022-05-25', 'RE-0161-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '161', NULL, '', '1', '1', 'true', '100000', NULL, NULL, 'RE', '2022-05-28', '10:14:33 AM', '5', NULL, NULL, NULL),
(315, 'JV-0315', '2022-05-25', 'RE-0162-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '162', NULL, '', '1', '1', 'true', '500000', NULL, NULL, 'RE', '2022-05-28', '10:15:01 AM', '5', NULL, NULL, NULL),
(316, 'JV-0316', '2022-05-25', 'RE-0163-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '163', NULL, '', '1', '1', 'true', '1000000', NULL, NULL, 'RE', '2022-05-28', '10:15:21 AM', '5', NULL, NULL, NULL),
(317, 'JV-0317', '2022-05-26', 'RE-0164-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '164', NULL, '', '1', '1', 'true', '444640', NULL, NULL, 'RE', '2022-05-28', '10:16:11 AM', '5', NULL, NULL, NULL),
(318, 'JV-0318', '2022-05-26', 'RE-0165-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '165', NULL, '', '1', '1', 'true', '4000000', NULL, NULL, 'RE', '2022-05-28', '10:16:38 AM', '5', NULL, NULL, NULL),
(319, 'JV-0319', '2022-05-27', 'RE-0166-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '166', NULL, '', '1', '1', 'true', '100000', NULL, NULL, 'RE', '2022-05-28', '10:17:07 AM', '5', NULL, NULL, NULL),
(320, 'JV-0320', '2022-05-27', 'RE-0167-2022', 'REP-0167-2022', NULL, NULL, NULL, NULL, NULL, NULL, '167', NULL, '', '1', '1', 'true', '258922', NULL, NULL, 'RE', '2022-05-28', '10:18:19 AM', '5', NULL, NULL, NULL),
(321, 'JV-0321', '2022-05-27', 'RE-0168-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '168', NULL, '', '1', '1', 'true', '30000', NULL, NULL, 'RE', '2022-05-28', '10:19:16 AM', '5', NULL, NULL, NULL),
(322, 'JV-0322', '2022-05-27', 'RE-0169-2022', '', NULL, NULL, NULL, NULL, NULL, NULL, '169', NULL, '', '1', '1', 'true', '5000', NULL, NULL, 'RE', '2022-05-28', '10:19:30 AM', '5', NULL, NULL, NULL),
(323, 'JV-0323', '2022-05-25', 'PY-0083-2022', NULL, NULL, NULL, NULL, NULL, NULL, '83', '', NULL, '', '1', '1', 'true', '1241119', NULL, NULL, 'PY', '2022-05-28', '10:28:07 AM', '5', '2022-05-28', '10:30:51 AM', '5'),
(324, 'JV-0324', '2022-05-25', 'PY-0084-2022', NULL, NULL, NULL, NULL, NULL, NULL, '84', '', NULL, '', '1', '1', 'true', '2493200', NULL, NULL, 'PY', '2022-05-28', '10:30:18 AM', '5', NULL, NULL, NULL),
(325, 'JV-0325', '2022-03-18', 'PO-0093-2022', NULL, '27', '26', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '190', NULL, NULL, 'PO', '2022-05-28', '10:38:49 AM', '4', NULL, NULL, NULL),
(326, 'JV-0326', '2022-05-06', 'GJ-0003-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '', '1', '1', 'true', '2800000.00', NULL, '', 'GJ', '2022-05-28', '11:02:22 AM', '5', '2022-05-28', '11:23:05 AM', '5'),
(327, 'JV-0327', '2022-05-06', 'GJ-0004-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '', '1', '1', 'true', '5900000.00', NULL, '', 'GJ', '2022-05-28', '11:08:08 AM', '5', '2022-05-28', '11:22:53 AM', '5'),
(328, 'JV-0328', '2022-05-17', 'SO-0396-2022', NULL, NULL, NULL, NULL, '24', '24', NULL, '', NULL, '', '1', '', NULL, '21969', NULL, NULL, 'SO', '2022-05-28', '11:11:51 AM', '4', NULL, NULL, NULL),
(329, 'JV-0329', '2022-05-06', 'GJ-0005-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '', '1', '1', 'true', '28192136.45', NULL, '', 'GJ', '2022-05-28', '11:14:05 AM', '5', '2022-05-28', '11:22:35 AM', '5'),
(330, 'JV-0330', '2022-05-06', 'GJ-0006-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '', '1', '1', 'true', '8456.00', NULL, '', 'GJ', '2022-05-28', '11:20:22 AM', '5', '2022-05-28', '11:22:26 AM', '5'),
(331, 'JV-0331', '2022-05-06', 'GJ-0007-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '', '1', '1', 'true', '13869.00', NULL, '', 'GJ', '2022-05-28', '11:21:52 AM', '5', '2022-05-28', '11:22:16 AM', '5'),
(332, 'JV-0332', '2022-05-06', 'GJ-0008-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '', '1', '1', 'true', '2500.00', NULL, '', 'GJ', '2022-05-28', '11:24:26 AM', '5', NULL, NULL, NULL),
(333, 'JV-0333', '2022-05-21', 'PO-0153-2022', NULL, '22', '27', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '3489390', NULL, NULL, 'PO', '2022-05-28', '11:25:52 AM', '4', NULL, NULL, NULL),
(334, 'JV-0334', '2022-05-21', 'SO-0401-2022', NULL, NULL, NULL, NULL, '23', '25', NULL, '', NULL, '', '2', '', NULL, '3551040', NULL, NULL, 'SO', '2022-05-28', '11:25:52 AM', '4', NULL, NULL, NULL),
(335, 'JV-0335', '2022-05-09', 'GJ-0009-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '', '1', '1', 'true', '27681806.23', NULL, '', 'GJ', '2022-05-28', '11:25:59 AM', '5', NULL, NULL, NULL),
(336, 'JV-0336', '2022-05-09', 'GJ-0010-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '', '1', '1', 'true', '2057.00', NULL, '', 'GJ', '2022-05-28', '11:26:29 AM', '5', NULL, NULL, NULL),
(337, 'JV-0337', '2022-05-24', 'PO-0154-2022', NULL, '23', '28', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '496875', NULL, NULL, 'PO', '2022-05-28', '11:26:37 AM', '4', NULL, NULL, NULL),
(338, 'JV-0338', '2022-05-24', 'SO-0403-2022', NULL, NULL, NULL, NULL, '26', '26', NULL, '', NULL, '', '1', '', NULL, '495550', NULL, NULL, 'SO', '2022-05-28', '11:26:37 AM', '4', NULL, NULL, NULL),
(339, 'JV-0339', '2022-05-21', 'SO-0398-2022', NULL, NULL, NULL, NULL, '20', '27', NULL, '', NULL, '', '2', '', NULL, '1819170', NULL, NULL, 'SO', '2022-05-28', '12:05:25 PM', '4', NULL, NULL, NULL),
(340, 'JV-0340', '2022-05-25', 'SO-0409-2022', NULL, NULL, NULL, NULL, '32', '28', NULL, '', NULL, '', '1', '', NULL, '141600', NULL, NULL, 'SO', '2022-05-28', '12:06:40 PM', '4', NULL, NULL, NULL),
(341, 'JV-0341', '2022-06-03', 'PO-0094-2022', NULL, '28', '29', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '142312.5', NULL, NULL, 'PO', '2022-06-03', '04:43:44 PM', '1', '2022-06-03', '04:44:11 PM', '1'),
(342, 'JV-0342', '2022-06-03', 'PO-0094-2022', NULL, '28', '29', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '187.5', 'true', NULL, 'PO', '2022-06-03', '04:44:34 PM', '1', NULL, NULL, NULL),
(343, 'JV-0343', '2022-06-03', 'PO-0095-2022', NULL, '29', '30', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '652500', NULL, NULL, 'PO', '2022-06-03', '05:16:26 PM', '1', NULL, NULL, NULL),
(344, 'JV-0344', '2022-06-03', 'PO-0097-2022', NULL, '30', '31', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '412500', NULL, NULL, 'PO', '2022-06-03', '05:20:51 PM', '1', NULL, NULL, NULL),
(345, 'JV-0345', '2022-06-03', 'PO-0098-2022', NULL, '31', '32', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '408000', NULL, NULL, 'PO', '2022-06-03', '05:22:45 PM', '1', '2022-06-03', '07:00:59 PM', '1'),
(346, 'JV-0346', '2022-06-03', 'PO-0155-2022', NULL, '24', '33', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '13253250', NULL, NULL, 'PO', '2022-06-03', '05:45:30 PM', '1', NULL, NULL, NULL),
(347, 'JV-0347', '2022-06-03', 'SO-0410-2022', NULL, NULL, NULL, NULL, '33', '29', NULL, '', NULL, '', '1', '', NULL, '540000', NULL, NULL, 'SO', '2022-06-03', '05:46:03 PM', '1', '2022-06-03', '05:49:12 PM', '1'),
(348, 'JV-0348', '2022-06-03', 'SO-0411-2022', NULL, NULL, NULL, NULL, '34', '30', NULL, '', NULL, '', '1', '', NULL, '535500', NULL, NULL, 'SO', '2022-06-03', '05:46:31 PM', '1', '2022-06-03', '07:02:08 PM', '1'),
(349, 'JV-0349', '2022-06-04', 'SO-0412-2022', NULL, NULL, NULL, NULL, '35', '31', NULL, '', NULL, '', '2', '', NULL, '517069', NULL, NULL, 'SO', '2022-06-04', '02:28:41 PM', '1', NULL, NULL, NULL),
(353, 'JV-0350', '2022-06-04', 'SO-0412-2022', NULL, NULL, NULL, NULL, '35', '31', NULL, '', NULL, '', '2', '', NULL, '187.5', 'true', NULL, 'SO', '2022-06-04', '03:39:40 PM', '1', NULL, NULL, NULL),
(354, 'JV-0351', '2022-05-09', 'PO-0132-2022', NULL, '2', '3', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '24.814814814815', 'true', NULL, 'PO', '2022-06-04', '03:43:20 PM', '1', NULL, NULL, NULL),
(355, 'JV-0352', '2022-06-05', 'PO-0099-2022', NULL, '32', '34', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '141881.5', NULL, NULL, 'PO', '2022-06-05', '04:05:41 PM', '1', NULL, NULL, NULL),
(356, 'JV-0353', '2022-06-05', 'PO-0100-2022', NULL, '33', '35', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '138000.25', NULL, NULL, 'PO', '2022-06-05', '04:06:19 PM', '1', NULL, NULL, NULL),
(357, 'JV-0354', '2022-06-05', 'PO-0099-2022', NULL, '32', '34', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '187.5', 'true', NULL, 'PO', '2022-06-05', '04:14:33 PM', '1', NULL, NULL, NULL),
(358, 'JV-0355', '2022-06-05', 'PO-0100-2022', NULL, '33', '35', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '187.5', 'true', NULL, 'PO', '2022-06-05', '04:14:39 PM', '1', NULL, NULL, NULL),
(359, 'JV-0356', '2022-06-05', 'PO-0101-2022', NULL, '34', '36', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '144000', NULL, NULL, 'PO', '2022-06-05', '11:29:46 PM', '1', NULL, NULL, NULL),
(360, 'JV-0357', '2022-06-05', 'PO-0102-2022', NULL, '35', '37', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '138000.25', NULL, NULL, 'PO', '2022-06-05', '11:30:44 PM', '1', NULL, NULL, NULL),
(361, 'JV-0358', '2022-06-07', 'GJ-0011-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '', '1', '1', 'true', '6000.00', NULL, '', 'GJ', '2022-06-07', '09:03:38 PM', '1', NULL, NULL, NULL),
(362, 'JV-0359', '2022-06-07', 'GJ-0012-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '', '1', '1', 'true', '11000.00', NULL, '', 'GJ', '2022-06-07', '09:32:42 PM', '1', NULL, NULL, NULL),
(363, 'JV-0360', '2022-06-07', 'GJ-0013-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '', '1', '1', 'true', '8000.00', NULL, '', 'GJ', '2022-06-07', '09:36:03 PM', '1', NULL, NULL, NULL),
(364, 'JV-0361', '2022-06-07', 'GJ-0014-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '', '1', '1', 'true', '6000.00', NULL, '', 'GJ', '2022-06-07', '09:36:59 PM', '1', NULL, NULL, NULL),
(365, 'JV-0362', '2022-06-07', 'GJ-0015-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '', '1', '1', 'true', '80000.67', NULL, '', 'GJ', '2022-06-07', '09:37:41 PM', '1', NULL, NULL, NULL),
(366, 'JV-0363', '2022-06-09', 'PO-0103-2022', NULL, '36', '38', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '54270', NULL, NULL, 'PO', '2022-06-09', '08:56:19 PM', '1', NULL, NULL, NULL),
(367, 'JV-0364', '2022-07-05', 'PO-0102-2022', NULL, '35', '39', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '6000.75', NULL, NULL, 'PO', '2022-06-09', '08:57:34 PM', '1', '2022-06-10', '12:37:13 PM', '1'),
(368, 'JV-0365', '2022-06-10', 'PO-0104-2022', NULL, '37', '40', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '54000', NULL, NULL, 'PO', '2022-06-10', '12:38:44 PM', '1', '2022-06-10', '12:39:00 PM', '1'),
(369, 'JV-0366', '2022-06-10', 'PO-0152-2022', NULL, '21', '41', NULL, NULL, NULL, NULL, '', NULL, '', '2', '', NULL, '53512.888888889', NULL, NULL, 'PO', '2022-06-10', '12:40:26 PM', '1', '2022-06-10', '12:40:46 PM', '1'),
(370, 'JV-0367', '2022-06-12', 'PO-0105-2022', NULL, '38', '42', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '49400', NULL, NULL, 'PO', '2022-06-12', '11:27:31 PM', '1', '2022-06-13', '12:15:05 AM', '1'),
(371, 'JV-0368', '2022-06-01', 'PO-0106-2022', NULL, '39', '43', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '75348', NULL, NULL, 'PO', '2022-06-29', '11:57:58 PM', '1', NULL, NULL, NULL),
(372, 'JV-0369', '2022-06-01', 'PO-0106-2022', NULL, '39', '44', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '75348', NULL, NULL, 'PO', '2022-06-29', '11:58:39 PM', '1', NULL, NULL, NULL),
(373, 'JV-0370', '2022-06-01', 'PO-0107-2022', NULL, '40', '45', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '144000', NULL, NULL, 'PO', '2022-06-30', '12:07:35 AM', '1', NULL, NULL, NULL),
(374, 'JV-0371', '2022-06-01', 'PO-0108-2022', NULL, '41', '46', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '132000', NULL, NULL, 'PO', '2022-06-30', '12:08:52 AM', '1', NULL, NULL, NULL),
(377, 'JV-0373', '2022-06-30', 'PY-0085-2022', NULL, NULL, NULL, NULL, NULL, NULL, '85', '', NULL, '', '1', '0', '', '12000', NULL, NULL, 'PY', '2022-06-30', '05:41:36 PM', '1', NULL, NULL, NULL),
(378, 'JV-0374', '2022-06-30', 'RE-0170-2022', 'REP-0170-2022', NULL, NULL, NULL, NULL, NULL, NULL, '170', NULL, '', '1,2', '0,0', '', '6000', NULL, NULL, 'RE', '2022-06-30', '05:47:35 PM', '1', NULL, NULL, NULL),
(380, 'JV-0375', '2022-06-30', 'SO-0413-2022', NULL, NULL, NULL, NULL, '36', '34', NULL, '', NULL, '', '1', '', NULL, '127417', NULL, NULL, 'SO', '2022-06-30', '08:59:58 PM', '1', '2022-06-30', '09:24:41 PM', '1'),
(381, 'JV-0376', '2022-06-30', 'PO-0110-2022', NULL, '43', '48', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '25000', NULL, NULL, 'PO', '2022-06-30', '10:43:07 PM', '1', '2022-06-30', '11:06:15 PM', '1'),
(382, 'JV-0377', '2022-06-30', 'PO-0111-2022', NULL, '44', '49', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '12500', NULL, NULL, 'PO', '2022-06-30', '10:45:39 PM', '1', '2022-06-30', '11:12:40 PM', '1'),
(383, 'JV-0378', '2022-06-30', 'PO-0112-2022', NULL, '45', '50', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '20000', NULL, NULL, 'PO', '2022-06-30', '11:17:54 PM', '1', NULL, NULL, NULL),
(384, 'JV-0379', '2022-06-30', 'PO-0113-2022', NULL, '46', '51', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '10000', NULL, NULL, 'PO', '2022-06-30', '11:20:25 PM', '1', NULL, NULL, NULL),
(385, 'JV-0380', '2022-06-30', 'SO-0414-2022', NULL, NULL, NULL, NULL, '37', '35', NULL, '', NULL, '', '1', '', NULL, '20000', NULL, NULL, 'SO', '2022-06-30', '11:32:30 PM', '1', NULL, NULL, NULL),
(386, 'JV-0381', '2022-06-30', 'SO-0415-2022', NULL, NULL, NULL, NULL, '38', '36', NULL, '', NULL, '', '1', '', NULL, '10000', NULL, NULL, 'SO', '2022-06-30', '11:38:08 PM', '1', NULL, NULL, NULL),
(387, 'JV-0382', '2022-07-01', 'SO-0416-2022', NULL, NULL, NULL, NULL, '39', '37', NULL, '', NULL, '', '1', '', NULL, '15000', NULL, NULL, 'SO', '2022-07-01', '12:24:17 AM', '1', NULL, NULL, NULL),
(388, 'JV-0383', '2022-07-01', 'SO-0417-2022', NULL, NULL, NULL, NULL, '40', '38', NULL, '', NULL, '', '1', '', NULL, '7500', NULL, NULL, 'SO', '2022-07-01', '12:25:02 AM', '1', NULL, NULL, NULL),
(389, 'JV-0384', '2022-06-30', 'PO-0113-2022', NULL, '46', '51', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '2500', 'true', NULL, 'PO', '2022-07-01', '01:14:37 AM', '1', NULL, NULL, NULL),
(390, 'JV-0385', '2022-07-01', 'SO-0417-2022', NULL, NULL, NULL, NULL, '40', '38', NULL, '', NULL, '', '1', '', NULL, '2500', 'true', NULL, 'SO', '2022-07-01', '01:15:00 AM', '1', NULL, NULL, NULL),
(391, 'JV-0386', '2022-07-01', 'PO-0114-2022', NULL, '47', '52', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '10045', NULL, NULL, 'PO', '2022-07-01', '01:17:42 AM', '1', NULL, NULL, NULL),
(393, 'JV-0388', '2022-07-01', 'PO-0114-2022', NULL, '47', '52', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '2500', 'true', NULL, 'PO', '2022-07-01', '01:27:29 AM', '1', NULL, NULL, NULL),
(394, 'JV-0389', '2022-07-01', 'PO-0115-2022', NULL, '48', '53', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '14545', NULL, NULL, 'PO', '2022-07-01', '01:30:42 AM', '1', NULL, NULL, NULL),
(395, 'JV-0390', '2022-07-01', 'PO-0115-2022', NULL, '48', '53', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '7500', 'true', NULL, 'PO', '2022-07-01', '01:50:47 AM', '1', NULL, NULL, NULL),
(396, 'JV-0391', '2022-07-01', 'PO-0116-2022', NULL, '49', '54', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '10000', NULL, NULL, 'PO', '2022-07-01', '01:54:30 AM', '1', NULL, NULL, NULL),
(397, 'JV-0392', '2022-07-01', 'PO-0116-2022', NULL, '49', '54', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '2500', 'true', NULL, 'PO', '2022-07-01', '01:55:30 AM', '1', NULL, NULL, NULL),
(398, 'JV-0393', '2022-07-01', 'PO-0117-2022', NULL, '50', '55', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '10000', NULL, NULL, 'PO', '2022-07-01', '01:57:48 AM', '1', NULL, NULL, NULL),
(399, 'JV-0394', '2022-07-01', 'PO-0117-2022', NULL, '50', '56', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '5000', NULL, NULL, 'PO', '2022-07-01', '02:22:43 AM', '1', '2022-07-01', '02:23:43 AM', '1'),
(401, 'JV-0395', '2022-07-01', 'PO-0117-2022', NULL, '50', '58', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '2000', NULL, NULL, 'PO', '2022-07-01', '02:47:22 AM', '1', NULL, NULL, NULL),
(405, 'JV-0396', '2022-07-05', 'PO-0117-2022', NULL, '50', '60', NULL, NULL, NULL, NULL, '', NULL, '', '1', '', NULL, '3100', NULL, NULL, 'PO', '2022-07-05', '11:31:53 PM', '1', '2022-07-05', '11:54:45 PM', '1');

-- --------------------------------------------------------

--
-- Table structure for table `bi_gj_entries`
--

CREATE TABLE `bi_gj_entries` (
  `id` int(255) NOT NULL,
  `gj_ref_id` text DEFAULT NULL,
  `gj_date` text DEFAULT NULL,
  `gj_ref_no` text DEFAULT NULL,
  `gj_cross_ref_no` text DEFAULT NULL,
  `po_ref_id` text DEFAULT NULL,
  `por_ref_id` text DEFAULT NULL,
  `so_ref_no` text DEFAULT NULL,
  `so_ref_id` text DEFAULT NULL,
  `sor_ref_id` text DEFAULT NULL,
  `py_ref_id` text DEFAULT NULL,
  `re_ref_id` text DEFAULT NULL,
  `ex_ref_id` text DEFAULT NULL,
  `ch_ref_id` text DEFAULT NULL,
  `company_ref_id` text DEFAULT NULL,
  `branch_ref_id` text DEFAULT NULL,
  `is_default_company` text DEFAULT NULL,
  `account_ref_id` text DEFAULT NULL,
  `debit` text DEFAULT NULL,
  `credit` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `remarks` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_gj_entries`
--

INSERT INTO `bi_gj_entries` (`id`, `gj_ref_id`, `gj_date`, `gj_ref_no`, `gj_cross_ref_no`, `po_ref_id`, `por_ref_id`, `so_ref_no`, `so_ref_id`, `sor_ref_id`, `py_ref_id`, `re_ref_id`, `ex_ref_id`, `ch_ref_id`, `company_ref_id`, `branch_ref_id`, `is_default_company`, `account_ref_id`, `debit`, `credit`, `description`, `remarks`) VALUES
(1, '1', '2022-05-09', 'PO-0006-2022', '', '6', '1', '', '', '', '', '', NULL, '', '', '', '', '477', '5280000', NULL, 'Purchased from Suspense Account Kabuli Chick Peas, 940 Bags, WT-24000, @220, Term 0-Days', NULL),
(2, '1', '2022-05-09', 'PO-0006-2022', '', '6', '1', '', '', '', '', '', NULL, '', '', '', '', '302', NULL, '5280000', 'Purchased from Suspense Account Kabuli Chick Peas, 940 Bags, WT-24000, @220, Term 0-Days', NULL),
(3, '2', '2022-05-09', 'PO-0002-2022', '', '2', '2', '', '', '', '', '', NULL, '', '2', '', '', '474', '6787446.6666667', NULL, 'Purchased from Saleem Tasbi Kabuli Chick Peas, {{no_of_bags}} Bags, WT-26820, @253, Term 0-Days', NULL),
(4, '2', '2022-05-09', 'PO-0002-2022', '', '2', '2', '', '', '', '', '', NULL, '', '2', '', '', '3', NULL, '198.66666666667', 'Purchased from Saleem Tasbi Kabuli Chick Peas, {{no_of_bags}} Bags, WT-26820, @253, Term 0-Days', NULL),
(5, '2', '2022-05-09', 'PO-0002-2022', '', '2', '2', '', '', '', '', '', NULL, '', '2', '', '', '2', NULL, '1788', 'Purchased from Saleem Tasbi, Kabuli Chick Peas, {{no_of_bags}} Bags, WT-26820, @253, Term 0-Days', NULL),
(6, '2', '2022-05-09', 'PO-0002-2022', '', '2', '2', '', '', '', '', '', NULL, '', '2', '', '', '397', NULL, '6785460', 'Purchased from Saleem Tasbi Kabuli Chick Peas, {{no_of_bags}} Bags, WT-26820, @253, Term 0-Days', NULL),
(7, '3', '2022-05-09', 'SO-0001-2022', '', '', '', '', '1', '1', '', '', NULL, '', '2', '', '', '34', '6839100', NULL, 'Sold to {{buyer}}, Kabuli Chick Peas, {{no_of_bags}} Bags, Bulk, WT-26820, @255, Terms 0-Days', NULL),
(8, '3', '2022-05-09', 'SO-0001-2022', '', '', '', '', '1', '1', '', '', NULL, '', '2', '', '', '474', NULL, '6839100', 'Sold to {{buyer}}, Kabuli Chick Peas, {{no_of_bags}} Bags, Bulk, WT-26820, @255, Terms 0-Days', NULL),
(9, '4', '2022-05-09', 'PO-0002-2022', '', '2', '3', '', '', '', '', '', NULL, '', '2', '', '', '474', '6793773.5185185', NULL, 'Purchased from Saleem Tasbi Kabuli Chick Peas, {{no_of_bags}} Bags, WT-26845, @253, Term 0-Days', NULL),
(10, '4', '2022-05-09', 'PO-0002-2022', '', '2', '3', '', '', '', '', '', NULL, '', '2', '', '', '3', NULL, '198.85185185185', 'Purchased from Saleem Tasbi Kabuli Chick Peas, {{no_of_bags}} Bags, WT-26845, @253, Term 0-Days', NULL),
(11, '4', '2022-05-09', 'PO-0002-2022', '', '2', '3', '', '', '', '', '', NULL, '', '2', '', '', '2', NULL, '1789.6666666667', 'Purchased from Saleem Tasbi, Kabuli Chick Peas, {{no_of_bags}} Bags, WT-26845, @253, Term 0-Days', NULL),
(12, '4', '2022-05-09', 'PO-0002-2022', '', '2', '3', '', '', '', '', '', NULL, '', '2', '', '', '397', NULL, '6791785', 'Purchased from Saleem Tasbi Kabuli Chick Peas, {{no_of_bags}} Bags, WT-26845, @253, Term 0-Days', NULL),
(13, '5', '2022-05-09', 'SO-0001-2022', '', '', '', '', '1', '2', '', '', NULL, '', '2', '', '', '34', '6845475', NULL, 'Sold to {{buyer}}, Kabuli Chick Peas, {{no_of_bags}} Bags, Bulk, WT-26845, @255, Terms 0-Days', NULL),
(14, '5', '2022-05-09', 'SO-0001-2022', '', '', '', '', '1', '2', '', '', NULL, '', '2', '', '', '474', NULL, '6845475', 'Sold to {{buyer}}, Kabuli Chick Peas, {{no_of_bags}} Bags, Bulk, WT-26845, @255, Terms 0-Days', NULL),
(17, '7', '2022-05-06', 'RE-0002-2022', '', '', '', '', '', '', '', '2', NULL, '', '1', '1', 'true', '41', '1600000', NULL, 'Rec from Agar International Majeed , , 800000*2', NULL),
(18, '7', '2022-05-06', 'RE-0002-2022', '', '', '', '', '', '', '', '2', NULL, '', '1', '1', 'true', '361', NULL, '1600000', 'Rec in Taufiq/Meezan, , 800000*2', NULL),
(19, '6', '2022-05-06', 'RE-0001-2022', '', '', '', '', '', '', '', '1', NULL, '', '1', '1', 'true', '41', '27000000', NULL, 'Rec from Agar International Majeed , , 900000*30', NULL),
(20, '6', '2022-05-06', 'RE-0001-2022', '', '', '', '', '', '', '', '1', NULL, '', '1', '1', 'true', '361', NULL, '27000000', 'Rec in Taufiq/Meezan, , 900000*30', NULL),
(21, '8', '2022-05-06', 'RE-0003-2022', '', '', '', '', '', '', '', '3', NULL, '', '1', '1', 'true', '41', '1300000', NULL, 'Rec from Agar International Majeed , , 700000+600000', NULL),
(22, '8', '2022-05-06', 'RE-0003-2022', '', '', '', '', '', '', '', '3', NULL, '', '1', '1', 'true', '361', NULL, '1300000', 'Rec in Taufiq/Meezan, , 700000+600000', NULL),
(23, '9', '2022-05-06', 'RE-0004-2022', '', '', '', '', '', '', '', '4', NULL, '', '1', '1', 'true', '41', '3000000', NULL, 'Rec from Super Taj Dall Mill(Jameel), , 1000000*3', NULL),
(24, '9', '2022-05-06', 'RE-0004-2022', '', '', '', '', '', '', '', '4', NULL, '', '1', '1', 'true', '425', NULL, '3000000', 'Rec in Taufiq/Meezan, , 1000000*3', NULL),
(25, '10', '2022-05-16', 'PO-0007-2022', '', '7', '4', '', '', '', '', '', NULL, '', '2', '', '', '478', '1426880', NULL, 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas, 300 Bags, WT-14560, @98, Term 0-Days', NULL),
(26, '10', '2022-05-16', 'PO-0007-2022', '', '7', '4', '', '', '', '', '', NULL, '', '2', '', '', '455', NULL, '1426880', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas, 300 Bags, WT-14560, @98, Term 0-Days', NULL),
(27, '11', '2022-05-16', 'SO-0003-2022', '', '', '', '', '3', '3', '', '', NULL, '', '2', '', '', '483', '1456000', NULL, 'Sold to {{buyer}}, Yellow Peas, 300 Bags, Bulk, WT-14560, @100, Terms 0-Days', NULL),
(28, '11', '2022-05-16', 'SO-0003-2022', '', '', '', '', '3', '3', '', '', NULL, '', '2', '', '', '3', NULL, '113.75', 'Sold to {{buyer}}, Yellow Peas, 300 Bags, Bulk, WT-14560, @100, Terms 0-Days', NULL),
(29, '11', '2022-05-16', 'SO-0003-2022', '', '', '', '', '3', '3', '', '', NULL, '', '2', '', '', '35', NULL, '1023.75', 'Sold to {{buyer}}, Yellow Peas, 300 Bags, Bulk, WT-14560, @100, Terms 0-Days', NULL),
(30, '11', '2022-05-16', 'SO-0003-2022', '', '', '', '', '3', '3', '', '', NULL, '', '2', '', '', '478', NULL, '1454862.5', 'Sold to {{buyer}}, Yellow Peas, 300 Bags, Bulk, WT-14560, @100, Terms 0-Days', NULL),
(31, '12', '2022-05-06', 'RE-0005-2022', '', '', '', '', '', '', '', '5', NULL, '', '1', '1', 'true', '1', '100000', NULL, 'Rec from Ahmed Din Nimko Aligarh,', NULL),
(32, '12', '2022-05-06', 'RE-0005-2022', '', '', '', '', '', '', '', '5', NULL, '', '1', '1', 'true', '216', NULL, '100000', 'Rec Cash,', NULL),
(33, '13', '2022-05-06', 'RE-0006-2022', '', '', '', '', '', '', '', '6', NULL, '', '1', '1', 'true', '46', '2050000', NULL, 'Rec from Sadaf Traders HYD,', NULL),
(34, '13', '2022-05-06', 'RE-0006-2022', '', '', '', '', '', '', '', '6', NULL, '', '1', '1', 'true', '108', NULL, '2050000', 'Rec in Taufiq/MCB,', NULL),
(35, '14', '2022-05-06', 'RE-0007-2022', '', '', '', '', '', '', '', '7', NULL, '', '1', '1', 'true', '45', '355000', NULL, 'Rec from Sadaf Traders HYD,', NULL),
(36, '14', '2022-05-06', 'RE-0007-2022', '', '', '', '', '', '', '', '7', NULL, '', '1', '1', 'true', '108', NULL, '355000', 'Rec in Taufiq/JS,', NULL),
(37, '15', '2022-05-17', 'PO-0007-2022', '', '7', '5', '', '', '', '', '', NULL, '', '2', '', '', '478', '1012340', NULL, 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas, 220 Bags, WT-10330, @98, Term 0-Days', NULL),
(38, '15', '2022-05-17', 'PO-0007-2022', '', '7', '5', '', '', '', '', '', NULL, '', '2', '', '', '455', NULL, '1012340', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas, 220 Bags, WT-10330, @98, Term 0-Days', NULL),
(39, '16', '2022-05-17', 'SO-0003-2022', '', '', '', '', '3', '4', '', '', NULL, '', '2', '', '', '483', '1033000', NULL, 'Sold to {{buyer}}, Yellow Peas, 220 Bags, Bulk, WT-10330, @100, Terms 0-Days', NULL),
(40, '16', '2022-05-17', 'SO-0003-2022', '', '', '', '', '3', '4', '', '', NULL, '', '2', '', '', '3', NULL, '80.703125', 'Sold to {{buyer}}, Yellow Peas, 220 Bags, Bulk, WT-10330, @100, Terms 0-Days', NULL),
(41, '16', '2022-05-17', 'SO-0003-2022', '', '', '', '', '3', '4', '', '', NULL, '', '2', '', '', '35', NULL, '726.328125', 'Sold to {{buyer}}, Yellow Peas, 220 Bags, Bulk, WT-10330, @100, Terms 0-Days', NULL),
(42, '16', '2022-05-17', 'SO-0003-2022', '', '', '', '', '3', '4', '', '', NULL, '', '2', '', '', '478', NULL, '1032192.96875', 'Sold to {{buyer}}, Yellow Peas, 220 Bags, Bulk, WT-10330, @100, Terms 0-Days', NULL),
(43, '17', '2022-05-07', 'RE-0008-2022', '', '', '', '', '', '', '', '8', NULL, '', '1', '1', 'true', '41', '316691', NULL, 'Rec from Classic Broker, , 64800+251891', NULL),
(44, '17', '2022-05-07', 'RE-0008-2022', '', '', '', '', '', '', '', '8', NULL, '', '1', '1', 'true', '38', NULL, '316691', 'Rec in Taufiq/Meezan, , 64800+251891', NULL),
(45, '18', '2022-05-07', 'RE-0009-2022', '', '', '', '', '', '', '', '9', NULL, '', '1', '1', 'true', '385', '55000', NULL, 'Rec from Classic Broker,', NULL),
(46, '18', '2022-05-07', 'RE-0009-2022', '', '', '', '', '', '', '', '9', NULL, '', '1', '1', 'true', '38', NULL, '55000', 'Rec in Taufiq/Alhabib,', NULL),
(47, '19', '2022-05-07', 'RE-0010-2022', '', '', '', '', '', '', '', '10', NULL, '', '1', '1', 'true', '385', '3799340', NULL, 'Rec from Ahmed Trading Pindi, , 1659340+2140000', NULL),
(48, '19', '2022-05-07', 'RE-0010-2022', '', '', '', '', '', '', '', '10', NULL, '', '1', '1', 'true', '102', NULL, '3799340', 'Rec in Taufiq/Alhabib, , 1659340+2140000', NULL),
(49, '20', '2022-05-07', 'RE-0011-2022', '', '', '', '', '', '', '', '11', NULL, '', '1', '1', 'true', '1', '70875', NULL, 'Rec from Nadeem Noorani Nimko ,', NULL),
(50, '20', '2022-05-07', 'RE-0011-2022', '', '', '', '', '', '', '', '11', NULL, '', '1', '1', 'true', '417', NULL, '70875', 'Rec Cash,', NULL),
(51, '21', '2022-05-09', 'RE-0012-2022', '', '', '', '', '', '', '', '12', NULL, '', '1', '1', 'true', '385', '27170000', NULL, 'Rec from Ahmed Trading Pindi, , 1000000+1000000+4100000+3070000', NULL),
(52, '21', '2022-05-09', 'RE-0012-2022', '', '', '', '', '', '', '', '12', NULL, '', '1', '1', 'true', '102', NULL, '27170000', 'Rec in Taufiq/Alhabib, , 1000000+1000000+4100000+3070000', NULL),
(53, '22', '2022-05-09', 'RE-0013-2022', '', '', '', '', '', '', '', '13', NULL, '', '1', '1', 'true', '385', '278000', NULL, 'Rec from Classic Broker, , 150000*128000', NULL),
(54, '22', '2022-05-09', 'RE-0013-2022', '', '', '', '', '', '', '', '13', NULL, '', '1', '1', 'true', '38', NULL, '278000', 'Rec in Taufiq/Alhabib, , 150000*128000', NULL),
(55, '23', '2022-05-09', 'RE-0014-2022', '', '', '', '', '', '', '', '14', NULL, '', '1', '1', 'true', '385', '1406720', NULL, 'Rec from Afzal Noor Muhammad,', NULL),
(56, '23', '2022-05-09', 'RE-0014-2022', '', '', '', '', '', '', '', '14', NULL, '', '1', '1', 'true', '353', NULL, '1406720', 'Rec in Taufiq/Alhabib,', NULL),
(57, '24', '2022-05-09', 'RE-0015-2022', '', '', '', '', '', '', '', '15', NULL, '', '1', '1', 'true', '385', '100000', NULL, 'Rec from Ibrahim c/o Zeeshan Chakki,', NULL),
(58, '24', '2022-05-09', 'RE-0015-2022', '', '', '', '', '', '', '', '15', NULL, '', '1', '1', 'true', '357', NULL, '100000', 'Rec in Taufiq/Alhabib,', NULL),
(61, '26', '2022-05-09', 'RE-0017-2022', '', '', '', '', '', '', '', '17', NULL, '', '1', '1', 'true', '41', '1500000', NULL, 'Rec from Super Taj Dall Mill(Jameel),', NULL),
(62, '26', '2022-05-09', 'RE-0017-2022', '', '', '', '', '', '', '', '17', NULL, '', '1', '1', 'true', '425', NULL, '1500000', 'Rec in Taufiq/Meezan,', NULL),
(63, '27', '2022-05-09', 'RE-0018-2022', '', '', '', '', '', '', '', '18', NULL, '', '1', '1', 'true', '46', '1100000', NULL, 'Rec from Sadaf Traders HYD,', NULL),
(64, '27', '2022-05-09', 'RE-0018-2022', '', '', '', '', '', '', '', '18', NULL, '', '1', '1', 'true', '108', NULL, '1100000', 'Rec in Taufiq/MCB,', NULL),
(65, '28', '2022-05-09', 'RE-0019-2022', '', '', '', '', '', '', '', '19', NULL, '', '1', '1', 'true', '45', '900000', NULL, 'Rec from Sadaf Traders HYD,', NULL),
(66, '28', '2022-05-09', 'RE-0019-2022', '', '', '', '', '', '', '', '19', NULL, '', '1', '1', 'true', '108', NULL, '900000', 'Rec in Taufiq/JS,', NULL),
(67, '29', '2022-05-09', 'RE-0020-2022', '', '', '', '', '', '', '', '20', NULL, '', '1', '1', 'true', '41', '3369702', NULL, 'Rec from HM Paracha Multan, , 995000+950000+618600+806102', NULL),
(68, '29', '2022-05-09', 'RE-0020-2022', '', '', '', '', '', '', '', '20', NULL, '', '1', '1', 'true', '404', NULL, '3369702', 'Rec in Taufiq/Meezan, , 995000+950000+618600+806102', NULL),
(69, '30', '2022-05-09', 'RE-0021-2022', '', '', '', '', '', '', '', '21', NULL, '', '1', '1', 'true', '43', '300000', NULL, 'Rec from HM Paracha Multan,', NULL),
(70, '30', '2022-05-09', 'RE-0021-2022', '', '', '', '', '', '', '', '21', NULL, '', '1', '1', 'true', '404', NULL, '300000', 'Rec in Taufiq/Alfalah,', NULL),
(71, '31', '2022-05-09', 'RE-0022-2022', '', '', '', '', '', '', '', '22', NULL, '', '1', '1', 'true', '1', '710900', NULL, 'Rec from A Majeed Nanakwara,', NULL),
(72, '31', '2022-05-09', 'RE-0022-2022', '', '', '', '', '', '', '', '22', NULL, '', '1', '1', 'true', '401', NULL, '710900', 'Rec Cash,', NULL),
(73, '32', '2022-05-09', 'RE-0023-2022', '', '', '', '', '', '', '', '23', NULL, '', '1', '1', 'true', '1', '200000', NULL, 'Rec from Ahmed Din Nimko Aligarh,', NULL),
(74, '32', '2022-05-09', 'RE-0023-2022', '', '', '', '', '', '', '', '23', NULL, '', '1', '1', 'true', '216', NULL, '200000', 'Rec Cash,', NULL),
(75, '33', '2022-05-09', 'RE-0024-2022', '', '', '', '', '', '', '', '24', NULL, '', '1', '1', 'true', '1', '104000', NULL, 'Rec from Anwer Bhai Ali Garh,', NULL),
(76, '33', '2022-05-09', 'RE-0024-2022', '', '', '', '', '', '', '', '24', NULL, '', '1', '1', 'true', '207', NULL, '104000', 'Rec Cash,', NULL),
(77, '34', '2022-05-09', 'RE-0025-2022', '', '', '', '', '', '', '', '25', NULL, '', '1', '1', 'true', '1', '300000', NULL, 'Rec from Qasim & Sons,', NULL),
(78, '34', '2022-05-09', 'RE-0025-2022', '', '', '', '', '', '', '', '25', NULL, '', '1', '1', 'true', '402', NULL, '300000', 'Rec Cash,', NULL),
(79, '35', '2022-05-09', 'RE-0026-2022', '', '', '', '', '', '', '', '26', NULL, '', '1', '1', 'true', '1', '100000', NULL, 'Rec from Mariam Trader,', NULL),
(80, '35', '2022-05-09', 'RE-0026-2022', '', '', '', '', '', '', '', '26', NULL, '', '1', '1', 'true', '392', NULL, '100000', 'Rec Cash,', NULL),
(81, '36', '2022-05-09', 'RE-0027-2022', '', '', '', '', '', '', '', '27', NULL, '', '1', '1', 'true', '1', '3328', NULL, 'Rec from Royal Grain (Ashfaq) KHI,', NULL),
(82, '36', '2022-05-09', 'RE-0027-2022', '', '', '', '', '', '', '', '27', NULL, '', '1', '1', 'true', '414', NULL, '3328', 'Rec Cash,', NULL),
(83, '37', '2022-05-09', 'RE-0028-2022', '', '', '', '', '', '', '', '28', NULL, '', '1', '1', 'true', '1', '74913', NULL, 'Rec from RK Chakki Atta (Rashid Bhai),', NULL),
(84, '37', '2022-05-09', 'RE-0028-2022', '', '', '', '', '', '', '', '28', NULL, '', '1', '1', 'true', '403', NULL, '74913', 'Rec Cash,', NULL),
(85, '38', '2022-05-09', 'RE-0029-2022', '', '', '', '', '', '', '', '29', NULL, '', '1', '1', 'true', '1', '50000', NULL, 'Rec from M Yousuf Ziauddin,', NULL),
(86, '38', '2022-05-09', 'RE-0029-2022', '', '', '', '', '', '', '', '29', NULL, '', '1', '1', 'true', '355', NULL, '50000', 'Rec Cash,', NULL),
(87, '39', '2022-05-09', 'RE-0030-2022', '', '', '', '', '', '', '', '30', NULL, '', '1', '1', 'true', '1', '6000', NULL, 'Rec from Akhtar New KHI,', NULL),
(88, '39', '2022-05-09', 'RE-0030-2022', '', '', '', '', '', '', '', '30', NULL, '', '1', '1', 'true', '356', NULL, '6000', 'Rec Cash,', NULL),
(89, '40', '2022-05-09', 'RE-0031-2022', '', '', '', '', '', '', '', '31', NULL, '', '1', '1', 'true', '1', '2000', NULL, 'Rec from Akhtar New KHI,', NULL),
(90, '40', '2022-05-09', 'RE-0031-2022', '', '', '', '', '', '', '', '31', NULL, '', '1', '1', 'true', '356', NULL, '2000', 'Rec Cash,', NULL),
(91, '41', '2022-05-09', 'RE-0032-2022', '', '', '', '', '', '', '', '32', NULL, '', '1', '1', 'true', '1', '17500', NULL, 'Rec from Madina Height Rent A/c, , Jan-22 3500, Feb-22 14000, Flat # 703', NULL),
(92, '41', '2022-05-09', 'RE-0032-2022', '', '', '', '', '', '', '', '32', NULL, '', '1', '1', 'true', '127', NULL, '17500', 'Rec Cash, , Jan-22 3500, Feb-22 14000, Flat # 703', NULL),
(93, '42', '2022-05-10', 'RE-0033-2022', '', '', '', '', '', '', '', '33', NULL, '', '1', '1', 'true', '41', '4000000', NULL, 'Rec from Madina Traders Pindi, , 2000000+2000000', NULL),
(94, '42', '2022-05-10', 'RE-0033-2022', '', '', '', '', '', '', '', '33', NULL, '', '1', '1', 'true', '101', NULL, '4000000', 'Rec in Taufiq/Meezan, , 2000000+2000000', NULL),
(95, '43', '2022-05-09', 'PO-0010-2022', '', '10', '6', '', '', '', '', '', NULL, '', '2', '', '', '484', '29575950', NULL, 'Purchased from Suspense Account Kabuli Chick Peas Bags, WT-135050, @219, Term 0-Days', NULL),
(96, '43', '2022-05-09', 'PO-0010-2022', '', '10', '6', '', '', '', '', '', NULL, '', '2', '', '', '302', NULL, '29575950', 'Purchased from Suspense Account Kabuli Chick Peas Bags, WT-135050, @219, Term 0-Days', NULL),
(97, '44', '2022-05-10', 'RE-0034-2022', '', '', '', '', '', '', '', '34', NULL, '', '1', '1', 'true', '41', '700000', NULL, 'Rec from Yousuf Bawani,', NULL),
(98, '44', '2022-05-10', 'RE-0034-2022', '', '', '', '', '', '', '', '34', NULL, '', '1', '1', 'true', '387', NULL, '700000', 'Rec in Taufiq/Meezan,', NULL),
(99, '45', '2022-05-10', 'RE-0035-2022', '', '', '', '', '', '', '', '35', NULL, '', '1', '1', 'true', '40', '2134000', NULL, 'Rec from Yousuf Bawani, , 734000+800000+600000', NULL),
(100, '45', '2022-05-10', 'RE-0035-2022', '', '', '', '', '', '', '', '35', NULL, '', '1', '1', 'true', '387', NULL, '2134000', 'Rec in Taufiq/UBL, , 734000+800000+600000', NULL),
(101, '46', '2022-05-10', 'RE-0036-2022', '', '', '', '', '', '', '', '36', NULL, '', '1', '1', 'true', '40', '340000', NULL, 'Rec from Mukhtiar Peshawar,', NULL),
(102, '46', '2022-05-10', 'RE-0036-2022', '', '', '', '', '', '', '', '36', NULL, '', '1', '1', 'true', '124', NULL, '340000', 'Rec in Taufiq/UBL,', NULL),
(103, '47', '2022-05-10', 'RE-0037-2022', '', '', '', '', '', '', '', '37', NULL, '', '1', '1', 'true', '40', '86100', NULL, 'Rec from Classic Broker,', NULL),
(104, '47', '2022-05-10', 'RE-0037-2022', '', '', '', '', '', '', '', '37', NULL, '', '1', '1', 'true', '38', NULL, '86100', 'Rec in Taufiq/UBL,', NULL),
(105, '48', '2022-05-10', 'RE-0038-2022', '', '', '', '', '', '', '', '38', NULL, '', '1', '1', 'true', '45', '100000', NULL, 'Rec from Classic Broker,', NULL),
(106, '48', '2022-05-10', 'RE-0038-2022', '', '', '', '', '', '', '', '38', NULL, '', '1', '1', 'true', '38', NULL, '100000', 'Rec in Taufiq/JS,', NULL),
(107, '49', '2022-05-12', 'PO-0008-2022', '', '8', '7', '', '', '', '', '', NULL, '', '2', '', '', '479', '3211460', NULL, 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas, 670 Bags, WT-32770, @98, Term 0-Days', NULL),
(108, '49', '2022-05-12', 'PO-0008-2022', '', '8', '7', '', '', '', '', '', NULL, '', '2', '', '', '455', NULL, '3211460', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas, 670 Bags, WT-32770, @98, Term 0-Days', NULL),
(109, '50', '2022-05-12', 'SO-0004-2022', '', '', '', '', '4', '5', '', '', NULL, '', '2', '', '', '393', '3342540', NULL, 'Sold to {{buyer}}, Yellow Peas, 670 Bags, Bulk, WT-32770, @102, Terms 0-Days', NULL),
(110, '50', '2022-05-12', 'SO-0004-2022', '', '', '', '', '4', '5', '', '', NULL, '', '2', '', '', '3', NULL, '250', 'Sold to {{buyer}}, Yellow Peas, 670 Bags, Bulk, WT-32770, @102, Terms 0-Days', NULL),
(111, '50', '2022-05-12', 'SO-0004-2022', '', '', '', '', '4', '5', '', '', NULL, '', '2', '', '', '159', NULL, '2250', 'Sold to {{buyer}}, Yellow Peas, 670 Bags, Bulk, WT-32770, @102, Terms 0-Days', NULL),
(112, '50', '2022-05-12', 'SO-0004-2022', '', '', '', '', '4', '5', '', '', NULL, '', '2', '', '', '479', NULL, '3340040', 'Sold to {{buyer}}, Yellow Peas, 670 Bags, Bulk, WT-32770, @102, Terms 0-Days', NULL),
(113, '51', '2022-05-10', 'RE-0039-2022', '', '', '', '', '', '', '', '39', NULL, '', '1', '1', 'true', '1', '640000', NULL, 'Rec from Umair Paracha Quetta , , 190000+450000 Rec Tasnum Jodia', NULL),
(114, '51', '2022-05-10', 'RE-0039-2022', '', '', '', '', '', '', '', '39', NULL, '', '1', '1', 'true', '278', NULL, '640000', 'Rec Cash, , 190000+450000 Rec Tasnum Jodia', NULL),
(115, '52', '2022-05-10', 'RE-0040-2022', '', '', '', '', '', '', '', '40', NULL, '', '1', '1', 'true', '1', '354000', NULL, 'Rec from Saleem Moulana,', NULL),
(116, '52', '2022-05-10', 'RE-0040-2022', '', '', '', '', '', '', '', '40', NULL, '', '1', '1', 'true', '78', NULL, '354000', 'Rec Cash,', NULL),
(117, '53', '2022-05-10', 'RE-0041-2022', '', '', '', '', '', '', '', '41', NULL, '', '1', '1', 'true', '1', '250000', NULL, 'Rec from Iqra Traders,', NULL),
(118, '53', '2022-05-10', 'RE-0041-2022', '', '', '', '', '', '', '', '41', NULL, '', '1', '1', 'true', '340', NULL, '250000', 'Rec Cash,', NULL),
(119, '54', '2022-05-10', 'RE-0042-2022', '', '', '', '', '', '', '', '42', NULL, '', '1', '1', 'true', '1', '182400', NULL, 'Rec from Pakistan Broker Khi (Mehboob),', NULL),
(120, '54', '2022-05-10', 'RE-0042-2022', '', '', '', '', '', '', '', '42', NULL, '', '1', '1', 'true', '450', NULL, '182400', 'Rec Cash,', NULL),
(121, '55', '2022-05-10', 'RE-0043-2022', '', '', '', '', '', '', '', '43', NULL, '', '1', '1', 'true', '41', '1000000', NULL, 'Rec from Super Taj Dall Mill(Jameel),', NULL),
(122, '55', '2022-05-10', 'RE-0043-2022', '', '', '', '', '', '', '', '43', NULL, '', '1', '1', 'true', '425', NULL, '1000000', 'Rec in Taufiq/Meezan,', NULL),
(123, '56', '2022-05-10', 'RE-0044-2022', '', '', '', '', '', '', '', '44', NULL, '', '1', '1', 'true', '43', '500000', NULL, 'Rec from Afzal Noor Muhammad,', NULL),
(124, '56', '2022-05-10', 'RE-0044-2022', '', '', '', '', '', '', '', '44', NULL, '', '1', '1', 'true', '353', NULL, '500000', 'Rec in Taufiq/Alfalah,', NULL),
(125, '57', '2022-05-11', 'RE-0045-2022', '', '', '', '', '', '', '', '45', NULL, '', '1', '1', 'true', '41', '700000', NULL, 'Rec from AG Dall Mill,', NULL),
(126, '57', '2022-05-11', 'RE-0045-2022', '', '', '', '', '', '', '', '45', NULL, '', '1', '1', 'true', '391', NULL, '700000', 'Rec in Taufiq/Meezan,', NULL),
(127, '58', '2022-05-11', 'RE-0046-2022', '', '', '', '', '', '', '', '46', NULL, '', '1', '1', 'true', '43', '1800000', NULL, 'Rec from AG Dall Mill, , 950000*2', NULL),
(128, '58', '2022-05-11', 'RE-0046-2022', '', '', '', '', '', '', '', '46', NULL, '', '1', '1', 'true', '391', NULL, '1800000', 'Rec in Taufiq/Alfalah, , 950000*2', NULL),
(129, '59', '2022-05-11', 'RE-0047-2022', '', '', '', '', '', '', '', '47', NULL, '', '1', '1', 'true', '1', '76900', NULL, 'Rec from Mariam Trader,', NULL),
(130, '59', '2022-05-11', 'RE-0047-2022', '', '', '', '', '', '', '', '47', NULL, '', '1', '1', 'true', '392', NULL, '76900', 'Rec Cash,', NULL),
(131, '60', '2022-05-11', 'RE-0048-2022', '', '', '', '', '', '', '', '48', NULL, '', '1', '1', 'true', '1', '123900', NULL, 'Rec from Ibrahim c/o Zeeshan Chakki,', NULL),
(132, '60', '2022-05-11', 'RE-0048-2022', '', '', '', '', '', '', '', '48', NULL, '', '1', '1', 'true', '357', NULL, '123900', 'Rec Cash,', NULL),
(133, '61', '2022-05-11', 'RE-0049-2022', '', '', '', '', '', '', '', '49', NULL, '', '1', '1', 'true', '1', '225000', NULL, 'Rec from Qadir Midtrance (Maroof Broker), , A/C Hm Paracha', NULL),
(134, '61', '2022-05-11', 'RE-0049-2022', '', '', '', '', '', '', '', '49', NULL, '', '1', '1', 'true', '428', NULL, '225000', 'Rec Cash, , A/C Hm Paracha', NULL),
(135, '62', '2022-05-11', 'RE-0050-2022', '', '', '', '', '', '', '', '50', NULL, '', '1', '1', 'true', '1', '500000', NULL, 'Rec from Taufiq/Meezan, , Cash Draw', NULL),
(136, '62', '2022-05-11', 'RE-0050-2022', '', '', '', '', '', '', '', '50', NULL, '', '1', '1', 'true', '41', NULL, '500000', 'Rec Cash, , Cash Draw', NULL),
(137, '63', '2022-05-12', 'PO-0011-2022', '', '11', '8', '', '', '', '', '', NULL, '', '2', '', '', '485', '760000', NULL, 'Purchased from Umair Jodia Bazar Desi Chick Peas, 100 Bags, WT-5000, @152, Term 0-Days', NULL),
(138, '63', '2022-05-12', 'PO-0011-2022', '', '11', '8', '', '', '', '', '', NULL, '', '2', '', '', '374', NULL, '760000', 'Purchased from Umair Jodia Bazar Desi Chick Peas, 100 Bags, WT-5000, @152, Term 0-Days', NULL),
(139, '64', '2022-05-12', 'SO-0005-2022', '', '', '', '', '5', '6', '', '', NULL, '', '2', '', '', '344', '790000', NULL, 'Sold to {{buyer}}, Desi Chick Peas, 100 Bags, 50KG, WT-5000, @158.5, Terms 0-Days', NULL),
(140, '64', '2022-05-12', 'SO-0005-2022', '', '', '', '', '5', '6', '', '', NULL, '', '2', '', '', '3', NULL, '3250', 'Sold to {{buyer}}, Desi Chick Peas, 100 Bags, 50KG, WT-5000, @158.5, Terms 0-Days', NULL),
(141, '64', '2022-05-12', 'SO-0005-2022', '', '', '', '', '5', '6', '', '', NULL, '', '2', '', '', '172', NULL, '29250', 'Sold to {{buyer}}, Desi Chick Peas, 100 Bags, 50KG, WT-5000, @158.5, Terms 0-Days', NULL),
(142, '64', '2022-05-12', 'SO-0005-2022', '', '', '', '', '5', '6', '', '', NULL, '', '2', '', '', '485', NULL, '757500', 'Sold to {{buyer}}, Desi Chick Peas, 100 Bags, 50KG, WT-5000, @158.5, Terms 0-Days', NULL),
(143, '65', '2022-05-11', 'RE-0051-2022', '', '', '', '', '', '', '', '51', NULL, '', '1', '1', 'true', '1', '500000', NULL, 'Rec from Horizons/Meezan, , Cash Draw', NULL),
(144, '65', '2022-05-11', 'RE-0051-2022', '', '', '', '', '', '', '', '51', NULL, '', '1', '1', 'true', '59', NULL, '500000', 'Rec Cash, , Cash Draw', NULL),
(145, '66', '2022-05-11', 'RE-0052-2022', '', '', '', '', '', '', '', '52', NULL, '', '1', '1', 'true', '58', '517000', NULL, 'Rec from Umair Paracha Quetta , , 299500+217000', NULL),
(146, '66', '2022-05-11', 'RE-0052-2022', '', '', '', '', '', '', '', '52', NULL, '', '1', '1', 'true', '278', NULL, '517000', 'Rec in Horizons/Faysal, , 299500+217000', NULL),
(147, '67', '2022-05-11', 'RE-0053-2022', '', '', '', '', '', '', '', '53', NULL, '', '1', '1', 'true', '40', '1000000', NULL, 'Rec from HM Paracha Multan,', NULL),
(148, '67', '2022-05-11', 'RE-0053-2022', '', '', '', '', '', '', '', '53', NULL, '', '1', '1', 'true', '404', NULL, '1000000', 'Rec in Taufiq/UBL,', NULL),
(149, '68', '2022-05-11', 'RE-0054-2022', '', '', '', '', '', '', '', '54', NULL, '', '1', '1', 'true', '385', '500000', NULL, 'Rec from HM Paracha Multan,', NULL),
(150, '68', '2022-05-11', 'RE-0054-2022', '', '', '', '', '', '', '', '54', NULL, '', '1', '1', 'true', '404', NULL, '500000', 'Rec in Taufiq/Alhabib,', NULL),
(153, '70', '2022-05-11', 'RE-0056-2022', 'REP-0056-2022', '', '', '', '', '', '', '56', NULL, '', '1', '1', 'true', '428', '500000', NULL, 'Paid to HM Paracha Multan, , Hawala', NULL),
(154, '70', '2022-05-11', 'RE-0056-2022', 'REP-0056-2022', '', '', '', '', '', '', '56', NULL, '', '1', '1', 'true', '404', NULL, '500000', 'Rec in Qadir Midtrance (Maroof Broker), , Hawala', NULL),
(155, '71', '2022-05-12', 'RE-0057-2022', '', '', '', '', '', '', '', '57', NULL, '', '1', '1', 'true', '55', '2060400', NULL, 'Rec from Madina Traders Pindi,', NULL),
(156, '71', '2022-05-12', 'RE-0057-2022', '', '', '', '', '', '', '', '57', NULL, '', '1', '1', 'true', '101', NULL, '2060400', 'Rec in Horizons/Alfalah,', NULL),
(165, '76', '2022-05-12', 'RE-0062-2022', '', '', '', '', '', '', '', '62', NULL, '', '1', '1', 'true', '41', '50000', NULL, 'Rec from Ghani Mamoo,', NULL),
(166, '76', '2022-05-12', 'RE-0062-2022', '', '', '', '', '', '', '', '62', NULL, '', '1', '1', 'true', '120', NULL, '50000', 'Rec in Taufiq/Meezan,', NULL),
(167, '77', '2022-05-12', 'RE-0063-2022', '', '', '', '', '', '', '', '63', NULL, '', '1', '1', 'true', '43', '1500000', NULL, 'Rec from Super Taj Dall Mill(Jameel), , 800000+700000', NULL),
(168, '77', '2022-05-12', 'RE-0063-2022', '', '', '', '', '', '', '', '63', NULL, '', '1', '1', 'true', '425', NULL, '1500000', 'Rec in Taufiq/Alfalah, , 800000+700000', NULL),
(169, '78', '2022-05-12', 'RE-0064-2022', '', '', '', '', '', '', '', '64', NULL, '', '1', '1', 'true', '1', '207770', NULL, 'Rec from Qasim & Sons,', NULL),
(170, '78', '2022-05-12', 'RE-0064-2022', '', '', '', '', '', '', '', '64', NULL, '', '1', '1', 'true', '402', NULL, '207770', 'Rec Cash,', NULL),
(171, '79', '2022-05-12', 'RE-0065-2022', '', '', '', '', '', '', '', '65', NULL, '', '1', '1', 'true', '40', '359500', NULL, 'Rec from Classic Broker,', NULL),
(172, '79', '2022-05-12', 'RE-0065-2022', '', '', '', '', '', '', '', '65', NULL, '', '1', '1', 'true', '38', NULL, '359500', 'Rec in Taufiq/UBL,', NULL),
(173, '80', '2022-05-12', 'RE-0066-2022', '', '', '', '', '', '', '', '66', NULL, '', '1', '1', 'true', '41', '1500000', NULL, 'Rec from Yousuf Bawani,', NULL),
(174, '80', '2022-05-12', 'RE-0066-2022', '', '', '', '', '', '', '', '66', NULL, '', '1', '1', 'true', '387', NULL, '1500000', 'Rec in Taufiq/Meezan,', NULL),
(175, '81', '2022-05-12', 'RE-0067-2022', '', '', '', '', '', '', '', '67', NULL, '', '2', '0', '', '43', '270000', NULL, 'Rec from Nafees Traders Local Purchase / Sale, SO-0001-2022,Kabuli Chick Peas', NULL),
(176, '81', '2022-05-12', 'RE-0067-2022', '', '', '', '', '', '', '', '67', NULL, '', '2', '0', '', '34', NULL, '270000', 'Rec in Taufiq/Alfalah, SO-0001-2022, Kabuli Chick Peas', NULL),
(177, '82', '2022-05-12', 'RE-0068-2022', '', '', '', '', '', '', '', '68', NULL, '', '1', '1', 'true', '1', '20000', NULL, 'Rec from Saleem Capital Account, , Rent poona Wala 802 May-22', NULL),
(178, '82', '2022-05-12', 'RE-0068-2022', '', '', '', '', '', '', '', '68', NULL, '', '1', '1', 'true', '76', NULL, '20000', 'Rec Cash, , Rent poona Wala 802 May-22', NULL),
(179, '83', '2022-05-12', 'RE-0069-2022', '', '', '', '', '', '', '', '69', NULL, '', '1', '1', 'true', '1', '10900', NULL, 'Rec from Iqra Traders,', NULL),
(180, '83', '2022-05-12', 'RE-0069-2022', '', '', '', '', '', '', '', '69', NULL, '', '1', '1', 'true', '340', NULL, '10900', 'Rec Cash,', NULL),
(181, '84', '2022-05-13', 'RE-0070-2022', '', '', '', '', '', '', '', '70', NULL, '', '1', '1', 'true', '61', '106446', NULL, 'Rec from Munaf Siddique, , Remmittance $ 565', NULL),
(182, '84', '2022-05-13', 'RE-0070-2022', '', '', '', '', '', '', '', '70', NULL, '', '1', '1', 'true', '98', NULL, '106446', 'Rec in Amin MCB, , Remmittance $ 565', NULL),
(183, '85', '2022-05-13', 'RE-0071-2022', '', '', '', '', '', '', '', '71', NULL, '', '1', '1', 'true', '58', '500000', NULL, 'Rec from Saleem Tasbi,', NULL),
(184, '85', '2022-05-13', 'RE-0071-2022', '', '', '', '', '', '', '', '71', NULL, '', '1', '1', 'true', '397', NULL, '500000', 'Rec in Horizons/Faysal,', NULL),
(185, '86', '2022-05-12', 'PO-0012-2022', '', '12', '9', '', '', '', '', '', NULL, '', '2', '', '', '461', '308070', NULL, 'Purchased from Salaam Bhai Jodia Bazar Peanut, 25 Bags, WT-978, @315, Term 10-15-Days', NULL),
(186, '86', '2022-05-12', 'PO-0012-2022', '', '12', '9', '', '', '', '', '', NULL, '', '2', '', '', '324', NULL, '308070', 'Purchased from Salaam Bhai Jodia Bazar Peanut, 25 Bags, WT-978, @315, Term 10-15-Days', NULL),
(187, '87', '2022-05-13', 'RE-0072-2022', '', '', '', '', '', '', '', '72', NULL, '', '1', '1', 'true', '59', '1000000', NULL, 'Rec from Saleem Tasbi,', NULL),
(188, '87', '2022-05-13', 'RE-0072-2022', '', '', '', '', '', '', '', '72', NULL, '', '1', '1', 'true', '397', NULL, '1000000', 'Rec in Horizons/Meezan,', NULL),
(191, '89', '2022-05-13', 'RE-0074-2022', '', '', '', '', '', '', '', '74', NULL, '', '1', '1', 'true', '1', '10000', NULL, 'Rec from Akhtar New KHI,', NULL),
(192, '89', '2022-05-13', 'RE-0074-2022', '', '', '', '', '', '', '', '74', NULL, '', '1', '1', 'true', '356', NULL, '10000', 'Rec Cash,', NULL),
(193, '90', '2022-05-13', 'RE-0075-2022', '', '', '', '', '', '', '', '75', NULL, '', '1', '1', 'true', '1', '3900', NULL, 'Rec from Faizan Amin,', NULL),
(194, '90', '2022-05-13', 'RE-0075-2022', '', '', '', '', '', '', '', '75', NULL, '', '1', '1', 'true', '181', NULL, '3900', 'Rec Cash,', NULL),
(195, '91', '2022-05-13', 'RE-0076-2022', '', '', '', '', '', '', '', '76', NULL, '', '1', '1', 'true', '1', '207870', NULL, 'Rec from Qasim & Sons,', NULL),
(196, '91', '2022-05-13', 'RE-0076-2022', '', '', '', '', '', '', '', '76', NULL, '', '1', '1', 'true', '402', NULL, '207870', 'Rec Cash,', NULL),
(197, '92', '2022-05-13', 'RE-0077-2022', '', '', '', '', '', '', '', '77', NULL, '', '1', '1', 'true', '41', '1000000', NULL, 'Rec from Madina Traders Pindi,', NULL),
(198, '92', '2022-05-13', 'RE-0077-2022', '', '', '', '', '', '', '', '77', NULL, '', '1', '1', 'true', '101', NULL, '1000000', 'Rec in Taufiq/Meezan,', NULL),
(199, '93', '2022-05-13', 'RE-0078-2022', 'REP-0078-2022', '', '', '', '', '', '', '78', NULL, '', '1', '1', 'true', '353', '257344', NULL, 'Paid to A Rahim Kemari, , Hawala', NULL),
(200, '93', '2022-05-13', 'RE-0078-2022', 'REP-0078-2022', '', '', '', '', '', '', '78', NULL, '', '1', '1', 'true', '399', NULL, '257344', 'Rec in Afzal Noor Muhammad, , Hawala', NULL),
(201, '94', '2022-05-12', 'SO-0006-2022', '', '', '', '', '6', '7', '', '', NULL, '', '2', '', '', '403', '109313', NULL, 'Sold to RK Chakki Atta (Rashid Bhai), Peanut, 10 Bags, 45KG, WT-397.5, @275, Terms 12-15-Days', NULL),
(202, '94', '2022-05-12', 'SO-0006-2022', '', '', '', '', '6', '7', '', '', NULL, '', '2', '', '', '3', NULL, '795', 'Sold to RK Chakki Atta (Rashid Bhai), Peanut, 10 Bags, 45KG, WT-397.5, @275, Terms 12-15-Days', NULL),
(203, '94', '2022-05-12', 'SO-0006-2022', '', '', '', '', '6', '7', '', '', NULL, '', '2', '', '', '172', NULL, '7155', 'Sold to RK Chakki Atta (Rashid Bhai), Peanut, 10 Bags, 45KG, WT-397.5, @275, Terms 12-15-Days', NULL),
(204, '94', '2022-05-12', 'SO-0006-2022', '', '', '', '', '6', '7', '', '', NULL, '', '2', '', '', '461', NULL, '101363', 'Sold to RK Chakki Atta (Rashid Bhai), Peanut, 10 Bags, 45KG, WT-397.5, @275, Terms 12-15-Days', NULL),
(205, '95', '2022-05-12', 'PO-0013-2022', '', '13', '10', '', '', '', '', '', NULL, '', '2', '', '', '461', '101362.5', NULL, 'Purchased from {{seller}} Peanut, 10 Bags, WT-397.5, @255, Term 12-15-Days', NULL),
(206, '95', '2022-05-12', 'PO-0013-2022', '', '13', '10', '', '', '', '', '', NULL, '', '2', '', '', '', NULL, '101362.5', 'Purchased from {{seller}} Peanut, 10 Bags, WT-397.5, @255, Term 12-15-Days', NULL),
(207, '96', '2022-05-13', 'RE-0079-2022', '', '', '', '', '', '', '', '79', NULL, '', '1', '1', 'true', '43', '100000', NULL, 'Rec from Classic Broker, , Dated 06-05-22', NULL),
(208, '96', '2022-05-13', 'RE-0079-2022', '', '', '', '', '', '', '', '79', NULL, '', '1', '1', 'true', '38', NULL, '100000', 'Rec in Taufiq/Alfalah, , Dated 06-05-22', NULL),
(209, '97', '2022-05-13', 'RE-0080-2022', '', '', '', '', '', '', '', '80', NULL, '', '1', '1', 'true', '385', '170000', NULL, 'Rec from Mast Qalandar,', NULL),
(210, '97', '2022-05-13', 'RE-0080-2022', '', '', '', '', '', '', '', '80', NULL, '', '1', '1', 'true', '486', NULL, '170000', 'Rec in Taufiq/Alhabib,', NULL),
(211, '98', '2022-05-13', 'RE-0081-2022', '', '', '', '', '', '', '', '81', NULL, '', '1', '1', 'true', '58', '100000', NULL, 'Rec from Umair Paracha Quetta ,', NULL),
(212, '98', '2022-05-13', 'RE-0081-2022', '', '', '', '', '', '', '', '81', NULL, '', '1', '1', 'true', '278', NULL, '100000', 'Rec in Horizons/Faysal,', NULL),
(213, '99', '2022-05-13', 'RE-0082-2022', '', '', '', '', '', '', '', '82', NULL, '', '1', '1', 'true', '41', '50000', NULL, 'Rec from Khalid & Sons Water Pump,', NULL),
(214, '99', '2022-05-13', 'RE-0082-2022', '', '', '', '', '', '', '', '82', NULL, '', '1', '1', 'true', '381', NULL, '50000', 'Rec in Taufiq/Meezan,', NULL),
(215, '100', '2022-05-16', 'RE-0083-2022', '', '', '', '', '', '', '', '83', NULL, '', '1', '1', 'true', '385', '2000000', NULL, 'Rec from Madina Dall Mill, , 1800000+200000', NULL),
(216, '100', '2022-05-16', 'RE-0083-2022', '', '', '', '', '', '', '', '83', NULL, '', '1', '1', 'true', '141', NULL, '2000000', 'Rec in Taufiq/Alhabib, , 1800000+200000', NULL),
(217, '101', '2022-05-16', 'RE-0084-2022', 'REP-0084-2022', '', '', '', '', '', '', '84', NULL, '', '1', '1', 'true', '242', '701380', NULL, 'Paid to AG Dall Mill, , Mushtaq Essani / HBL', NULL),
(218, '101', '2022-05-16', 'RE-0084-2022', 'REP-0084-2022', '', '', '', '', '', '', '84', NULL, '', '1', '1', 'true', '391', NULL, '701380', 'Rec in Mushtaq Essani, , Mushtaq Essani / HBL', NULL),
(219, '102', '2022-05-16', 'RE-0085-2022', '', '', '', '', '', '', '', '85', NULL, '', '1', '1', 'true', '41', '1250000', NULL, 'Rec from Yousuf Bawani, , 1000000+250000', NULL),
(220, '102', '2022-05-16', 'RE-0085-2022', '', '', '', '', '', '', '', '85', NULL, '', '1', '1', 'true', '387', NULL, '1250000', 'Rec in Taufiq/Meezan, , 1000000+250000', NULL),
(227, '106', '2022-05-16', 'RE-0089-2022', '', '', '', '', '', '', '', '89', NULL, '', '1', '1', 'true', '41', '990000', NULL, 'Rec from Sadaf Traders HYD,', NULL),
(228, '106', '2022-05-16', 'RE-0089-2022', '', '', '', '', '', '', '', '89', NULL, '', '1', '1', 'true', '108', NULL, '990000', 'Rec in Taufiq/Meezan,', NULL),
(229, '107', '2022-05-16', 'RE-0090-2022', '', '', '', '', '', '', '', '90', NULL, '', '1', '1', 'true', '41', '990000', NULL, 'Rec from Sadaf Traders HYD,', NULL),
(230, '107', '2022-05-16', 'RE-0090-2022', '', '', '', '', '', '', '', '90', NULL, '', '1', '1', 'true', '108', NULL, '990000', 'Rec in Taufiq/Meezan,', NULL),
(231, '108', '2022-05-16', 'RE-0091-2022', 'REP-0091-2022', '', '', '', '', '', '', '91', NULL, '', '1', '1', 'true', '272', '1122915', NULL, 'Paid to Asfand Yar (Rafi & Co) Peshawar, , Hawala', NULL),
(232, '108', '2022-05-16', 'RE-0091-2022', 'REP-0091-2022', '', '', '', '', '', '', '91', NULL, '', '1', '1', 'true', '407', NULL, '1122915', 'Rec in Sealink Enterprises, , Hawala', NULL),
(233, '109', '2022-05-14', 'PO-0014-2022', '', '14', '11', '', '', '', '', '', NULL, '', '2', '', '', '461', '145800', NULL, 'Purchased from Munaf Broker Jodia Bazar Peanut, 8 Bags, WT-360, @405, Term 20-25-Days', NULL),
(234, '109', '2022-05-14', 'PO-0014-2022', '', '14', '11', '', '', '', '', '', NULL, '', '2', '', '', '218', NULL, '145800', 'Purchased from Munaf Broker Jodia Bazar Peanut, 8 Bags, WT-360, @405, Term 20-25-Days', NULL),
(235, '110', '2022-05-16', 'RE-0092-2022', 'REP-0092-2022', '', '', '', '', '', '', '92', NULL, '', '2', '0', '', '38', '2500000', NULL, 'Paid to Nafees Traders Local Purchase / Sale, , Bombi Agro /ABL', NULL),
(236, '110', '2022-05-16', 'RE-0092-2022', 'REP-0092-2022', '', '', '', '', '', '', '92', NULL, '', '2', '0', '', '34', NULL, '2500000', 'Rec in Classic Broker, SO-0001-2022, Kabuli Chick Peas , Bombi Agro /ABL', NULL),
(237, '111', '2022-05-16', 'RE-0093-2022', 'REP-0093-2022', '', '', '', '', '', '', '93', NULL, '', '2', '0', '', '38', '2500000', NULL, 'Paid to Nafees Traders Local Purchase / Sale, , Bombi Agro/ABL', NULL),
(238, '111', '2022-05-16', 'RE-0093-2022', 'REP-0093-2022', '', '', '', '', '', '', '93', NULL, '', '2', '0', '', '34', NULL, '2500000', 'Rec in Classic Broker, SO-0001-2022, Kabuli Chick Peas , Bombi Agro/ABL', NULL),
(239, '112', '2022-05-16', 'RE-0094-2022', '', '', '', '', '', '', '', '94', NULL, '', '2', '0', '', '1', '70310', NULL, 'Rec from Abdul Aziz Jodia, SO-0005-2022,Desi Chick Peas', NULL),
(240, '112', '2022-05-16', 'RE-0094-2022', '', '', '', '', '', '', '', '94', NULL, '', '2', '0', '', '344', NULL, '70310', 'Rec Cash, SO-0005-2022, Desi Chick Peas', NULL),
(241, '113', '2022-05-16', 'RE-0095-2022', '', '', '', '', '', '', '', '95', NULL, '', '1', '1', 'true', '1', '86000', NULL, 'Rec from Nadeem Noorani Nimko ,', NULL),
(242, '113', '2022-05-16', 'RE-0095-2022', '', '', '', '', '', '', '', '95', NULL, '', '1', '1', 'true', '417', NULL, '86000', 'Rec Cash,', NULL),
(243, '114', '2022-05-16', 'RE-0096-2022', '', '', '', '', '', '', '', '96', NULL, '', '1', '1', 'true', '1', '50150', NULL, 'Rec from Perwaiz Broker,', NULL),
(244, '114', '2022-05-16', 'RE-0096-2022', '', '', '', '', '', '', '', '96', NULL, '', '1', '1', 'true', '251', NULL, '50150', 'Rec Cash,', NULL),
(245, '115', '2022-05-16', 'RE-0097-2022', '', '', '', '', '', '', '', '97', NULL, '', '1', '1', 'true', '41', '2300000', NULL, 'Rec from Nafees Traders Local Purchase / Sale, , 1800000+500000', NULL),
(246, '115', '2022-05-16', 'RE-0097-2022', '', '', '', '', '', '', '', '97', NULL, '', '1', '1', 'true', '34', NULL, '2300000', 'Rec in Taufiq/Meezan, , 1800000+500000', NULL),
(247, '116', '2022-05-17', 'RE-0098-2022', 'REP-0098-2022', '', '', '', '', '', '', '98', NULL, '', '1', '1', 'true', '252', '1980000', NULL, 'Paid to MM Dall Mill KHI (Habib Bhai), , Pulse Global /Alfalah 990000*2', NULL),
(248, '116', '2022-05-17', 'RE-0098-2022', 'REP-0098-2022', '', '', '', '', '', '', '98', NULL, '', '1', '1', 'true', '204', NULL, '1980000', 'Rec in Imran & Owais Broker, , Pulse Global /Alfalah 990000*2', NULL),
(249, '117', '2022-05-16', 'SO-0007-2022', '', '', '', '', '7', '8', '', '', NULL, '', '2', '', '', '417', '86000', NULL, 'Sold to Nadeem Noorani Nimko , Peanut, 5 Bags, 30KG, WT-200, @430, Terms 0-Days', NULL),
(250, '117', '2022-05-16', 'SO-0007-2022', '', '', '', '', '7', '8', '', '', NULL, '', '2', '', '', '3', NULL, '450', 'Sold to Nadeem Noorani Nimko , Peanut, 5 Bags, 30KG, WT-200, @430, Terms 0-Days', NULL),
(251, '117', '2022-05-16', 'SO-0007-2022', '', '', '', '', '7', '8', '', '', NULL, '', '2', '', '', '172', NULL, '4050', 'Sold to Nadeem Noorani Nimko , Peanut, 5 Bags, 30KG, WT-200, @430, Terms 0-Days', NULL),
(252, '117', '2022-05-16', 'SO-0007-2022', '', '', '', '', '7', '8', '', '', NULL, '', '2', '', '', '461', NULL, '81500', 'Sold to Nadeem Noorani Nimko , Peanut, 5 Bags, 30KG, WT-200, @430, Terms 0-Days', NULL),
(253, '118', '2022-05-16', 'PO-0015-2022', '', '15', '12', '', '', '', '', '', NULL, '', '2', '', '', '461', '81500', NULL, 'Purchased from {{seller}} Peanut, 5 Bags, WT-200, @407.5, Term 0-Days', NULL),
(254, '118', '2022-05-16', 'PO-0015-2022', '', '15', '12', '', '', '', '', '', NULL, '', '2', '', '', '', NULL, '81500', 'Purchased from {{seller}} Peanut, 5 Bags, WT-200, @407.5, Term 0-Days', NULL),
(257, '120', '2022-05-17', 'RE-0100-2022', '', '', '', '', '', '', '', '100', NULL, '', '1', '1', 'true', '40', '1000000', NULL, 'Rec from Nafees Traders Local Purchase / Sale,', NULL),
(258, '120', '2022-05-17', 'RE-0100-2022', '', '', '', '', '', '', '', '100', NULL, '', '1', '1', 'true', '34', NULL, '1000000', 'Rec in Taufiq/UBL,', NULL),
(259, '121', '2022-05-17', 'RE-0101-2022', '', '', '', '', '', '', '', '101', NULL, '', '1', '1', 'true', '1', '100000', NULL, 'Rec from Aslam Bawani (Yousuf Dall Mill Hyd), , Rec Sheikh Fareed', NULL),
(260, '121', '2022-05-17', 'RE-0101-2022', '', '', '', '', '', '', '', '101', NULL, '', '1', '1', 'true', '423', NULL, '100000', 'Rec Cash, , Rec Sheikh Fareed', NULL),
(261, '122', '2022-05-17', 'RE-0102-2022', '', '', '', '', '', '', '', '102', NULL, '', '1', '1', 'true', '59', '279897', NULL, 'Rec from C # Resource-242-21[Hori/Mee,SRKB,@720,4Fcl,25KG, , Po Refund', NULL),
(262, '122', '2022-05-17', 'RE-0102-2022', '', '', '', '', '', '', '', '102', NULL, '', '1', '1', 'true', '441', NULL, '279897', 'Rec in Horizons/Meezan, , Po Refund', NULL),
(263, '123', '2022-05-17', 'RE-0103-2022', '', '', '', '', '', '', '', '103', NULL, '', '1', '1', 'true', '41', '364400', NULL, 'Rec from Yousuf Bawani,', NULL),
(264, '123', '2022-05-17', 'RE-0103-2022', '', '', '', '', '', '', '', '103', NULL, '', '1', '1', 'true', '387', NULL, '364400', 'Rec in Taufiq/Meezan,', NULL),
(265, '124', '2022-05-17', 'RE-0104-2022', '', '', '', '', '', '', '', '104', NULL, '', '1', '1', 'true', '41', '400000', NULL, 'Rec from Agar International Majeed ,', NULL),
(266, '124', '2022-05-17', 'RE-0104-2022', '', '', '', '', '', '', '', '104', NULL, '', '1', '1', 'true', '361', NULL, '400000', 'Rec in Taufiq/Meezan,', NULL),
(267, '125', '2022-05-18', 'RE-0105-2022', '', '', '', '', '', '', '', '105', NULL, '', '1', '1', 'true', '385', '100000', NULL, 'Rec from Ahmed Din Nimko Aligarh,', NULL),
(268, '125', '2022-05-18', 'RE-0105-2022', '', '', '', '', '', '', '', '105', NULL, '', '1', '1', 'true', '216', NULL, '100000', 'Rec in Taufiq/Alhabib,', NULL),
(269, '126', '2022-05-18', 'RE-0106-2022', 'REP-0106-2022', '', '', '', '', '', '', '106', NULL, '', '1', '1', 'true', '414', '1000000', NULL, 'Paid to Sadaf Traders HYD, , M Imran Qasim / UBL', NULL),
(270, '126', '2022-05-18', 'RE-0106-2022', 'REP-0106-2022', '', '', '', '', '', '', '106', NULL, '', '1', '1', 'true', '108', NULL, '1000000', 'Rec in Royal Grain (Ashfaq) KHI, , M Imran Qasim / UBL', NULL),
(271, '127', '2022-05-18', 'RE-0107-2022', 'REP-0107-2022', '', '', '', '', '', '', '107', NULL, '', '1', '1', 'true', '414', '1000000', NULL, 'Paid to Sadaf Traders HYD, , M Imran Qasim / Alhabib', NULL),
(272, '127', '2022-05-18', 'RE-0107-2022', 'REP-0107-2022', '', '', '', '', '', '', '107', NULL, '', '1', '1', 'true', '108', NULL, '1000000', 'Rec in Royal Grain (Ashfaq) KHI, , M Imran Qasim / Alhabib', NULL),
(273, '128', '2022-05-18', 'RE-0108-2022', 'REP-0108-2022', '', '', '', '', '', '', '108', NULL, '', '1', '1', 'true', '488', '1500000', NULL, 'Paid to Sadaf Traders HYD, , Hawala', NULL),
(274, '128', '2022-05-18', 'RE-0108-2022', 'REP-0108-2022', '', '', '', '', '', '', '108', NULL, '', '1', '1', 'true', '108', NULL, '1500000', 'Rec in Al Rehmat Tr Karachi , , Hawala', NULL),
(275, '129', '2022-05-18', 'RE-0109-2022', '', '', '', '', '', '', '', '109', NULL, '', '1', '1', 'true', '1', '9042', NULL, 'Rec from Zam Zam Dall Mill HYD (Haseeb), , Rec Imran', NULL),
(276, '129', '2022-05-18', 'RE-0109-2022', '', '', '', '', '', '', '', '109', NULL, '', '1', '1', 'true', '221', NULL, '9042', 'Rec Cash, , Rec Imran', NULL),
(277, '130', '2022-05-18', 'RE-0110-2022', '', '', '', '', '', '', '', '110', NULL, '', '1', '1', 'true', '61', '103191', NULL, 'Rec from Munaf Siddique, , Remmittance $500', NULL),
(278, '130', '2022-05-18', 'RE-0110-2022', '', '', '', '', '', '', '', '110', NULL, '', '1', '1', 'true', '98', NULL, '103191', 'Rec in Amin MCB, , Remmittance $500', NULL),
(279, '131', '2022-05-19', 'RE-0111-2022', 'REP-0111-2022', '', '', '', '', '', '', '111', NULL, '', '1', '1', 'true', '414', '1926388', NULL, 'Paid to M Ali & Co FSD (Gulshan Trading), , kaas Tr 85600+990000+570788+280000', NULL),
(280, '131', '2022-05-19', 'RE-0111-2022', 'REP-0111-2022', '', '', '', '', '', '', '111', NULL, '', '1', '1', 'true', '144', NULL, '1926388', 'Rec in Royal Grain (Ashfaq) KHI, , kaas Tr 85600+990000+570788+280000', NULL),
(281, '132', '2022-05-18', 'PO-0016-2022', '', '16', '13', '', '', '', '', '', NULL, '', '2', '', '', '487', '4554555', NULL, 'Purchased from Imran & Owais Broker Desi Chick Peas, 720 Bags, WT-32170, @141.5, Term 0-Days', NULL),
(282, '132', '2022-05-18', 'PO-0016-2022', '', '16', '13', '', '', '', '', '', NULL, '', '2', '', '', '3', NULL, '250', 'Purchased from Imran & Owais Broker Desi Chick Peas, 720 Bags, WT-32170, @141.5, Term 0-Days', NULL),
(283, '132', '2022-05-18', 'PO-0016-2022', '', '16', '13', '', '', '', '', '', NULL, '', '2', '', '', '35', NULL, '2250', 'Purchased from Imran & Owais Broker, Desi Chick Peas, 720 Bags, WT-32170, @141.5, Term 0-Days', NULL),
(284, '132', '2022-05-18', 'PO-0016-2022', '', '16', '13', '', '', '', '', '', NULL, '', '2', '', '', '252', NULL, '4552055', 'Purchased from Imran & Owais Broker Desi Chick Peas, 720 Bags, WT-32170, @141.5, Term 0-Days', NULL),
(285, '133', '2022-05-18', 'SO-0008-2022', '', '', '', '', '8', '9', '', '', NULL, '', '2', '', '', '489', '4664650', NULL, 'Sold to {{buyer}}, Desi Chick Peas, 720 Bags, 50KG, WT-32170, @145.5, Terms 0-Days', NULL),
(286, '133', '2022-05-18', 'SO-0008-2022', '', '', '', '', '8', '9', '', '', NULL, '', '2', '', '', '3', NULL, '250', 'Sold to {{buyer}}, Desi Chick Peas, 720 Bags, 50KG, WT-32170, @145.5, Terms 0-Days', NULL),
(287, '133', '2022-05-18', 'SO-0008-2022', '', '', '', '', '8', '9', '', '', NULL, '', '2', '', '', '135', NULL, '2250', 'Sold to {{buyer}}, Desi Chick Peas, 720 Bags, 50KG, WT-32170, @145.5, Terms 0-Days', NULL),
(288, '133', '2022-05-18', 'SO-0008-2022', '', '', '', '', '8', '9', '', '', NULL, '', '2', '', '', '487', NULL, '4662150', 'Sold to {{buyer}}, Desi Chick Peas, 720 Bags, 50KG, WT-32170, @145.5, Terms 0-Days', NULL),
(289, '134', '2022-05-19', 'RE-0112-2022', 'REP-0112-2022', '', '', '', '', '', '', '112', NULL, '', '1', '1', 'true', '414', '220000', NULL, 'Paid to M Ali & Co FSD (Gulshan Trading), , Kaas Tr / ABL', NULL),
(290, '134', '2022-05-19', 'RE-0112-2022', 'REP-0112-2022', '', '', '', '', '', '', '112', NULL, '', '1', '1', 'true', '144', NULL, '220000', 'Rec in Royal Grain (Ashfaq) KHI, , Kaas Tr / ABL', NULL),
(291, '135', '2022-05-19', 'RE-0113-2022', '', '', '', '', '', '', '', '113', NULL, '', '1', '1', 'true', '41', '500000', NULL, 'Rec from Yousuf Bawani,', NULL),
(292, '135', '2022-05-19', 'RE-0113-2022', '', '', '', '', '', '', '', '113', NULL, '', '1', '1', 'true', '387', NULL, '500000', 'Rec in Taufiq/Meezan,', NULL),
(293, '136', '2022-05-19', 'RE-0114-2022', 'REP-0114-2022', '', '', '', '', '', '', '114', NULL, '', '1', '1', 'true', '389', '2298300', NULL, 'Paid to Import Khaliq , , Hawala', NULL),
(294, '136', '2022-05-19', 'RE-0114-2022', 'REP-0114-2022', '', '', '', '', '', '', '114', NULL, '', '1', '1', 'true', '39', NULL, '2298300', 'Rec in Data International (Hussain), , Hawala', NULL),
(295, '137', '2022-05-19', 'RE-0115-2022', 'REP-0115-2022', '', '', '', '', '', '', '115', NULL, '', '1', '1', 'true', '414', '1000000', NULL, 'Paid to Sadaf Traders HYD, , M Imran Qasim / Alhabib', NULL),
(296, '137', '2022-05-19', 'RE-0115-2022', 'REP-0115-2022', '', '', '', '', '', '', '115', NULL, '', '1', '1', 'true', '108', NULL, '1000000', 'Rec in Royal Grain (Ashfaq) KHI, , M Imran Qasim / Alhabib', NULL),
(297, '138', '2022-05-19', 'RE-0116-2022', 'REP-0116-2022', '', '', '', '', '', '', '116', NULL, '', '1', '1', 'true', '414', '400000', NULL, 'Paid to Madina Dall Mill, , M Imran Qasim / Al habib', NULL),
(298, '138', '2022-05-19', 'RE-0116-2022', 'REP-0116-2022', '', '', '', '', '', '', '116', NULL, '', '1', '1', 'true', '141', NULL, '400000', 'Rec in Royal Grain (Ashfaq) KHI, , M Imran Qasim / Al habib', NULL);
INSERT INTO `bi_gj_entries` (`id`, `gj_ref_id`, `gj_date`, `gj_ref_no`, `gj_cross_ref_no`, `po_ref_id`, `por_ref_id`, `so_ref_no`, `so_ref_id`, `sor_ref_id`, `py_ref_id`, `re_ref_id`, `ex_ref_id`, `ch_ref_id`, `company_ref_id`, `branch_ref_id`, `is_default_company`, `account_ref_id`, `debit`, `credit`, `description`, `remarks`) VALUES
(299, '139', '2022-05-19', 'RE-0117-2022', '', '', '', '', '', '', '', '117', NULL, '', '1', '1', 'true', '41', '125000', NULL, 'Rec from HM Paracha Multan,', NULL),
(300, '139', '2022-05-19', 'RE-0117-2022', '', '', '', '', '', '', '', '117', NULL, '', '1', '1', 'true', '404', NULL, '125000', 'Rec in Taufiq/Meezan,', NULL),
(301, '140', '2022-05-19', 'RE-0118-2022', 'REP-0118-2022', '', '', '', '', '', '', '118', NULL, '', '1', '1', 'true', '490', '1289470', NULL, 'Paid to Basit Al-Rehman Traders Kohat, , Hawala', NULL),
(302, '140', '2022-05-19', 'RE-0118-2022', 'REP-0118-2022', '', '', '', '', '', '', '118', NULL, '', '1', '1', 'true', '384', NULL, '1289470', 'Rec in Humair Jabbar Bro , , Hawala', NULL),
(303, '141', '2022-05-19', 'RE-0119-2022', '', '', '', '', '', '', '', '119', NULL, '', '1', '1', 'true', '1', '339470', NULL, 'Rec from Humair Jabbar Bro , , A/C Basit Kohat', NULL),
(304, '141', '2022-05-19', 'RE-0119-2022', '', '', '', '', '', '', '', '119', NULL, '', '1', '1', 'true', '490', NULL, '339470', 'Rec Cash, , A/C Basit Kohat', NULL),
(305, '142', '2022-05-19', 'RE-0120-2022', '', '', '', '', '', '', '', '120', NULL, '', '1', '1', 'true', '1', '24050', NULL, 'Rec from Aslam Bawani (Yousuf Dall Mill Hyd),', NULL),
(306, '142', '2022-05-19', 'RE-0120-2022', '', '', '', '', '', '', '', '120', NULL, '', '1', '1', 'true', '423', NULL, '24050', 'Rec Cash,', NULL),
(307, '143', '2022-05-19', 'RE-0121-2022', '', '', '', '', '', '', '', '121', NULL, '', '1', '1', 'true', '1', '91950', NULL, 'Rec from Madina Dall Mill,', NULL),
(308, '143', '2022-05-19', 'RE-0121-2022', '', '', '', '', '', '', '', '121', NULL, '', '1', '1', 'true', '141', NULL, '91950', 'Rec Cash,', NULL),
(309, '144', '2022-05-19', 'RE-0122-2022', '', '', '', '', '', '', '', '122', NULL, '', '1', '1', 'true', '43', '411280', NULL, 'Rec from Super Taj Dall Mill(Jameel),', NULL),
(310, '144', '2022-05-19', 'RE-0122-2022', '', '', '', '', '', '', '', '122', NULL, '', '1', '1', 'true', '425', NULL, '411280', 'Rec in Taufiq/Alfalah,', NULL),
(311, '145', '2022-05-19', 'RE-0123-2022', 'REP-0123-2022', '', '', '', '', '', '', '123', NULL, '', '1', '1', 'true', '414', '950000', NULL, 'Paid to Humair Jabbar Bro , , M Imran Qasim / Meezan', NULL),
(312, '145', '2022-05-19', 'RE-0123-2022', 'REP-0123-2022', '', '', '', '', '', '', '123', NULL, '', '1', '1', 'true', '490', NULL, '950000', 'Rec in Royal Grain (Ashfaq) KHI, , M Imran Qasim / Meezan', NULL),
(313, '146', '2022-05-20', 'RE-0124-2022', 'REP-0124-2022', '', '', '', '', '', '', '124', NULL, '', '1', '1', 'true', '414', '990000', NULL, 'Paid to MM Dall Mill KHI (Habib Bhai), , Hamza Enterprise / Alfalah', NULL),
(314, '146', '2022-05-20', 'RE-0124-2022', 'REP-0124-2022', '', '', '', '', '', '', '124', NULL, '', '1', '1', 'true', '204', NULL, '990000', 'Rec in Royal Grain (Ashfaq) KHI, , Hamza Enterprise / Alfalah', NULL),
(315, '147', '2022-05-20', 'RE-0125-2022', 'REP-0125-2022', '', '', '', '', '', '', '125', NULL, '', '1', '1', 'true', '414', '294000', NULL, 'Paid to Madina Dall Mill, , M Imran Qasim / Alhabib', NULL),
(316, '147', '2022-05-20', 'RE-0125-2022', 'REP-0125-2022', '', '', '', '', '', '', '125', NULL, '', '1', '1', 'true', '141', NULL, '294000', 'Rec in Royal Grain (Ashfaq) KHI, , M Imran Qasim / Alhabib', NULL),
(319, '105', '2022-05-16', 'RE-0088-2022', '', '', '', '', '', '', '', '88', NULL, '', '1', '1', 'true', '41', '408450', NULL, 'Rec from Nafees Traders Local Purchase / Sale,', NULL),
(320, '105', '2022-05-16', 'RE-0088-2022', '', '', '', '', '', '', '', '88', NULL, '', '1', '1', 'true', '34', NULL, '408450', 'Rec in Taufiq/Meezan,', NULL),
(321, '149', '2022-05-08', 'PO-0004-2022', '', '4', '14', '', '', '', '', '', NULL, '', '2', '', '', '475', '2496053.8641544', NULL, 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas Bags, WT-25980, @96, Term 0-Days', NULL),
(322, '149', '2022-05-08', 'PO-0004-2022', '', '4', '14', '', '', '', '', '', NULL, '', '2', '', '', '3', NULL, '197.38641543838', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas Bags, WT-25980, @96, Term 0-Days', NULL),
(323, '149', '2022-05-08', 'PO-0004-2022', '', '4', '14', '', '', '', '', '', NULL, '', '2', '', '', '2', NULL, '1776.4777389454', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl], Yellow Peas Bags, WT-25980, @96, Term 0-Days', NULL),
(324, '149', '2022-05-08', 'PO-0004-2022', '', '4', '14', '', '', '', '', '', NULL, '', '2', '', '', '455', NULL, '2494080', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas Bags, WT-25980, @96, Term 0-Days', NULL),
(325, '150', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '10', '', '', NULL, '', '2', '', '', '481', '2494080', NULL, 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-25980, @96, Terms 0-Days', NULL),
(326, '150', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '10', '', '', NULL, '', '2', '', '', '3', NULL, '197.38641543838', 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-25980, @96, Terms 0-Days', NULL),
(327, '150', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '10', '', '', NULL, '', '2', '', '', '482', NULL, '1776.4777389454', 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-25980, @96, Terms 0-Days', NULL),
(328, '150', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '10', '', '', NULL, '', '2', '', '', '475', NULL, '2492106.1358456', 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-25980, @96, Terms 0-Days', NULL),
(335, '104', '2022-05-16', 'RE-0087-2022', '', '', '', '', '', '', '', '87', NULL, '', '1', '1', 'true', '41', '1500000', NULL, 'Rec from Nafees Traders Local Purchase / Sale, , 1300000+200000', NULL),
(336, '104', '2022-05-16', 'RE-0087-2022', '', '', '', '', '', '', '', '87', NULL, '', '1', '1', 'true', '34', NULL, '1500000', 'Rec in Taufiq/Meezan, , 1300000+200000', NULL),
(337, '103', '2022-05-16', 'RE-0086-2022', '', '', '', '', '', '', '', '86', NULL, '', '1', '1', 'true', '40', '1850000', NULL, 'Rec from Nafees Traders Local Purchase / Sale, , 7500000+600000+50000', NULL),
(338, '103', '2022-05-16', 'RE-0086-2022', '', '', '', '', '', '', '', '86', NULL, '', '1', '1', 'true', '34', NULL, '1850000', 'Rec in Taufiq/UBL, , 7500000+600000+50000', NULL),
(339, '88', '2022-05-13', 'RE-0073-2022', '', '', '', '', '', '', '', '73', NULL, '', '1', '1', 'true', '41', '500000', NULL, 'Rec from Nafees Traders Local Purchase / Sale,', NULL),
(340, '88', '2022-05-13', 'RE-0073-2022', '', '', '', '', '', '', '', '73', NULL, '', '1', '1', 'true', '34', NULL, '500000', 'Rec in Taufiq/Meezan,', NULL),
(341, '75', '2022-05-12', 'RE-0061-2022', '', '', '', '', '', '', '', '61', NULL, '', '1', '1', 'true', '43', '2000000', NULL, 'Rec from Nafees Traders Local Purchase / Sale,', NULL),
(342, '75', '2022-05-12', 'RE-0061-2022', '', '', '', '', '', '', '', '61', NULL, '', '1', '1', 'true', '34', NULL, '2000000', 'Rec in Taufiq/Alfalah,', NULL),
(343, '74', '2022-05-10', 'RE-0060-2022', '', '', '', '', '', '', '', '60', NULL, '', '1', '1', 'true', '41', '88975', NULL, 'Rec from Nafees Traders Local Purchase / Sale,', NULL),
(344, '74', '2022-05-10', 'RE-0060-2022', '', '', '', '', '', '', '', '60', NULL, '', '1', '1', 'true', '34', NULL, '88975', 'Rec in Taufiq/Meezan,', NULL),
(345, '73', '2022-05-10', 'RE-0059-2022', '', '', '', '', '', '', '', '59', NULL, '', '1', '1', 'true', '40', '1380000', NULL, 'Rec from Nafees Traders Local Purchase / Sale,', NULL),
(346, '73', '2022-05-10', 'RE-0059-2022', '', '', '', '', '', '', '', '59', NULL, '', '1', '1', 'true', '34', NULL, '1380000', 'Rec in Taufiq/UBL,', NULL),
(347, '72', '2022-05-12', 'RE-0058-2022', '', '', '', '', '', '', '', '58', NULL, '', '1', '1', 'true', '41', '2500000', NULL, 'Rec from Nafees Traders Local Purchase / Sale,', NULL),
(348, '72', '2022-05-12', 'RE-0058-2022', '', '', '', '', '', '', '', '58', NULL, '', '1', '1', 'true', '34', NULL, '2500000', 'Rec in Taufiq/Meezan,', NULL),
(353, '154', '2022-05-06', 'PY-0002-2022', '', '', '', '', '', '', '2', '', NULL, '', '1', '1', 'true', '76', '90000', NULL, 'Paid by Cash, MSM Jamat Z/A', NULL),
(354, '154', '2022-05-06', 'PY-0002-2022', '', '', '', '', '', '', '2', '', NULL, '', '1', '1', 'true', '1', NULL, '90000', 'Paid to Saleem Capital Account, MSM Jamat Z/A', NULL),
(355, '153', '2022-05-06', 'PY-0001-2022', '', '', '', '', '', '', '1', '', NULL, '', '1', '1', 'true', '76', '50000', NULL, 'Paid by Cash, Aram Bagh Madarsa Z/A', NULL),
(356, '153', '2022-05-06', 'PY-0001-2022', '', '', '', '', '', '', '1', '', NULL, '', '1', '1', 'true', '1', NULL, '50000', 'Paid to Saleem Capital Account, Aram Bagh Madarsa Z/A', NULL),
(357, '155', '2022-05-06', 'PY-0003-2022', '', '', '', '', '', '', '3', '', NULL, '', '1', '1', 'true', '75', '250000', NULL, 'Paid by Cash, Home Monthly', NULL),
(358, '155', '2022-05-06', 'PY-0003-2022', '', '', '', '', '', '', '3', '', NULL, '', '1', '1', 'true', '1', NULL, '250000', 'Paid to Rafiq Capital Account, Home Monthly', NULL),
(359, '156', '2022-05-06', 'PY-0004-2022', '', '', '', '', '', '', '4', '', NULL, '', '1', '1', 'true', '76', '30000', NULL, 'Paid by Cash, Ilyas Chacha 10000, Amina 10000, Rahil 10000', NULL),
(360, '156', '2022-05-06', 'PY-0004-2022', '', '', '', '', '', '', '4', '', NULL, '', '1', '1', 'true', '1', NULL, '30000', 'Paid to Saleem Capital Account, Ilyas Chacha 10000, Amina 10000, Rahil 10000', NULL),
(361, '157', '2022-05-06', 'PY-0005-2022', '', '', '', '', '', '', '5', '', NULL, '', '1', '1', 'true', '134', '25000', NULL, 'Paid by Cash, Dep Nazir / Meezan', NULL),
(362, '157', '2022-05-06', 'PY-0005-2022', '', '', '', '', '', '', '5', '', NULL, '', '1', '1', 'true', '1', NULL, '25000', 'Paid to Naveed Lodhi Tailor, Dep Nazir / Meezan', NULL),
(363, '158', '2022-05-06', 'PY-0006-2022', '', '', '', '', '', '', '6', '', NULL, '', '1', '1', 'true', '86', '150000', NULL, 'Paid by Cash, Monthly', NULL),
(364, '158', '2022-05-06', 'PY-0006-2022', '', '', '', '', '', '', '6', '', NULL, '', '1', '1', 'true', '1', NULL, '150000', 'Paid to Zulfiqar Dayala, Monthly', NULL),
(365, '159', '2022-05-06', 'PY-0007-2022', '', '', '', '', '', '', '7', '', NULL, '', '1', '1', 'true', '64', '12200', NULL, 'Paid by Cash, Sweeper 6200, Manifest 1000, Amin Sattar 5000', NULL),
(366, '159', '2022-05-06', 'PY-0007-2022', '', '', '', '', '', '', '7', '', NULL, '', '1', '1', 'true', '1', NULL, '12200', 'Paid to Indenting Expenses, Sweeper 6200, Manifest 1000, Amin Sattar 5000', NULL),
(367, '160', '2022-05-06', 'PY-0008-2022', '', '', '', '', '', '', '8', '', NULL, '', '1', '1', 'true', '234', '15000', NULL, 'Paid by Cash, Masjid bangali Para', NULL),
(368, '160', '2022-05-06', 'PY-0008-2022', '', '', '', '', '', '', '8', '', NULL, '', '1', '1', 'true', '1', NULL, '15000', 'Paid to Memon Dairy Farm, Masjid bangali Para', NULL),
(369, '161', '2022-05-06', 'PY-0009-2022', '', '', '', '', '', '', '9', '', NULL, '', '1', '1', 'true', '64', '5000', NULL, 'Paid by Cash, Masjid Aram Bagh', NULL),
(370, '161', '2022-05-06', 'PY-0009-2022', '', '', '', '', '', '', '9', '', NULL, '', '1', '1', 'true', '1', NULL, '5000', 'Paid to Indenting Expenses, Masjid Aram Bagh', NULL),
(371, '162', '2022-05-06', 'PY-0010-2022', '', '', '', '', '', '', '10', '', NULL, '', '1', '1', 'true', '65', '5000', NULL, 'Paid by Cash, Masjid Jinnah', NULL),
(372, '162', '2022-05-06', 'PY-0010-2022', '', '', '', '', '', '', '10', '', NULL, '', '1', '1', 'true', '1', NULL, '5000', 'Paid to General Expenses, Masjid Jinnah', NULL),
(373, '163', '2022-05-06', 'PY-0011-2022', '', '', '', '', '', '', '11', '', NULL, '', '1', '1', 'true', '76', '363000', NULL, 'Paid by Cash, Home 350000, Ration 3000, Dawood Z/A 10000', NULL),
(374, '163', '2022-05-06', 'PY-0011-2022', '', '', '', '', '', '', '11', '', NULL, '', '1', '1', 'true', '1', NULL, '363000', 'Paid to Saleem Capital Account, Home 350000, Ration 3000, Dawood Z/A 10000', NULL),
(375, '164', '2022-05-06', 'PY-0012-2022', '', '', '', '', '', '', '12', '', NULL, '', '1', '1', 'true', '64', '76000', NULL, 'Paid by Cash, Polani Travel', NULL),
(376, '164', '2022-05-06', 'PY-0012-2022', '', '', '', '', '', '', '12', '', NULL, '', '1', '1', 'true', '1', NULL, '76000', 'Paid to Indenting Expenses, Polani Travel', NULL),
(377, '165', '2022-05-06', 'PY-0013-2022', '', '', '', '', '', '', '13', '', NULL, '', '1', '1', 'true', '97', '68000', NULL, 'Paid by Cash, Monthly', NULL),
(378, '165', '2022-05-06', 'PY-0013-2022', '', '', '', '', '', '', '13', '', NULL, '', '1', '1', 'true', '1', NULL, '68000', 'Paid to Rizwan A. Sattar, Monthly', NULL),
(379, '166', '2022-05-06', 'PY-0014-2022', '', '', '', '', '', '', '14', '', NULL, '', '1', '1', 'true', '172', '50000', NULL, 'Paid by Cash, Monthly', NULL),
(380, '166', '2022-05-06', 'PY-0014-2022', '', '', '', '', '', '', '14', '', NULL, '', '1', '1', 'true', '1', NULL, '50000', 'Paid to Amin Sattar, Monthly', NULL),
(381, '167', '2022-05-06', 'PY-0015-2022', '', '', '', '', '', '', '15', '', NULL, '', '1', '1', 'true', '79', '33000', NULL, 'Paid by Taufiq/Meezan, Ref , Salary Paid April - 22', NULL),
(382, '167', '2022-05-06', 'PY-0015-2022', '', '', '', '', '', '', '15', '', NULL, '', '1', '1', 'true', '41', NULL, '33000', 'Paid to Saleem Patni, Ref , Salary Paid April - 22', NULL),
(383, '168', '2022-05-06', 'PY-0016-2022', '', '', '', '', '', '', '16', '', NULL, '', '1', '1', 'true', '89', '3000', NULL, 'Paid by Cash, Paid cash', NULL),
(384, '168', '2022-05-06', 'PY-0016-2022', '', '', '', '', '', '', '16', '', NULL, '', '1', '1', 'true', '1', NULL, '3000', 'Paid to Arif Muhammad, Paid cash', NULL),
(385, '169', '2022-05-06', 'PY-0017-2022', '', '', '', '', '', '', '17', '', NULL, '', '1', '1', 'true', '88', '27500', NULL, 'Paid by Horizons/Meezan, Ref , Salary Paid April - 22', NULL),
(386, '169', '2022-05-06', 'PY-0017-2022', '', '', '', '', '', '', '17', '', NULL, '', '1', '1', 'true', '59', NULL, '27500', 'Paid to Abrar Hussain, Ref , Salary Paid April - 22', NULL),
(387, '170', '2022-05-06', 'PY-0018-2022', '', '', '', '', '', '', '18', '', NULL, '', '1', '1', 'true', '89', '24500', NULL, 'Paid by Horizons/Meezan, Ref , Salary April - 2022', NULL),
(388, '170', '2022-05-06', 'PY-0018-2022', '', '', '', '', '', '', '18', '', NULL, '', '1', '1', 'true', '59', NULL, '24500', 'Paid to Arif Muhammad, Ref , Salary April - 2022', NULL),
(389, '171', '2022-05-06', 'PY-0019-2022', '', '', '', '', '', '', '19', '', NULL, '', '1', '1', 'true', '233', '28000', NULL, 'Paid by Horizons/Meezan, Ref , Anfal Salary 25000 Petrol 3000', NULL),
(390, '171', '2022-05-06', 'PY-0019-2022', '', '', '', '', '', '', '19', '', NULL, '', '1', '1', 'true', '59', NULL, '28000', 'Paid to Use Clothing, Ref , Anfal Salary 25000 Petrol 3000', NULL),
(391, '172', '2022-05-08', 'PO-0004-2022', '', '4', '16', '', '', '', '', '', NULL, '', '2', '', '', '475', '2610384.2759459', NULL, 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas Bags, WT-27170, @96, Term 0-Days', NULL),
(392, '172', '2022-05-08', 'PO-0004-2022', '', '4', '16', '', '', '', '', '', NULL, '', '2', '', '', '3', NULL, '206.42759459049', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas Bags, WT-27170, @96, Term 0-Days', NULL),
(393, '172', '2022-05-08', 'PO-0004-2022', '', '4', '16', '', '', '', '', '', NULL, '', '2', '', '', '2', NULL, '1857.8483513144', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl], Yellow Peas Bags, WT-27170, @96, Term 0-Days', NULL),
(394, '172', '2022-05-08', 'PO-0004-2022', '', '4', '16', '', '', '', '', '', NULL, '', '2', '', '', '455', NULL, '2608320', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas Bags, WT-27170, @96, Term 0-Days', NULL),
(395, '173', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '12', '', '', NULL, '', '2', '', '', '481', '2608320', NULL, 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-27170, @96, Terms 0-Days', NULL),
(396, '173', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '12', '', '', NULL, '', '2', '', '', '3', NULL, '206.42759459049', 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-27170, @96, Terms 0-Days', NULL),
(397, '173', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '12', '', '', NULL, '', '2', '', '', '482', NULL, '1857.8483513144', 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-27170, @96, Terms 0-Days', NULL),
(398, '173', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '12', '', '', NULL, '', '2', '', '', '475', NULL, '2606255.7240541', 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-27170, @96, Terms 0-Days', NULL),
(399, '174', '2022-05-08', 'PO-0004-2022', '', '4', '17', '', '', '', '', '', NULL, '', '2', '', '', '475', '2457623.4736362', NULL, 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas Bags, WT-25580, @96, Term 0-Days', NULL),
(400, '174', '2022-05-08', 'PO-0004-2022', '', '4', '17', '', '', '', '', '', NULL, '', '2', '', '', '3', NULL, '194.34736362255', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas Bags, WT-25580, @96, Term 0-Days', NULL),
(401, '174', '2022-05-08', 'PO-0004-2022', '', '4', '17', '', '', '', '', '', NULL, '', '2', '', '', '2', NULL, '1749.1262726029', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl], Yellow Peas Bags, WT-25580, @96, Term 0-Days', NULL),
(402, '174', '2022-05-08', 'PO-0004-2022', '', '4', '17', '', '', '', '', '', NULL, '', '2', '', '', '455', NULL, '2455680', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas Bags, WT-25580, @96, Term 0-Days', NULL),
(403, '175', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '13', '', '', NULL, '', '2', '', '', '481', '2455680', NULL, 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-25580, @96, Terms 0-Days', NULL),
(404, '175', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '13', '', '', NULL, '', '2', '', '', '3', NULL, '194.34736362255', 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-25580, @96, Terms 0-Days', NULL),
(405, '175', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '13', '', '', NULL, '', '2', '', '', '482', NULL, '1749.1262726029', 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-25580, @96, Terms 0-Days', NULL),
(406, '175', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '13', '', '', NULL, '', '2', '', '', '475', NULL, '2453736.5263638', 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-25580, @96, Terms 0-Days', NULL),
(409, '177', '2022-05-08', 'PO-0004-2022', '', '4', '18', '', '', '', '', '', NULL, '', '2', '', '', '475', '2576757.6842425', NULL, 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas Bags, WT-26820, @96, Term 0-Days', NULL),
(410, '177', '2022-05-08', 'PO-0004-2022', '', '4', '18', '', '', '', '', '', NULL, '', '2', '', '', '3', NULL, '203.76842425163', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas Bags, WT-26820, @96, Term 0-Days', NULL),
(411, '177', '2022-05-08', 'PO-0004-2022', '', '4', '18', '', '', '', '', '', NULL, '', '2', '', '', '2', NULL, '1833.9158182647', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl], Yellow Peas Bags, WT-26820, @96, Term 0-Days', NULL),
(412, '177', '2022-05-08', 'PO-0004-2022', '', '4', '18', '', '', '', '', '', NULL, '', '2', '', '', '455', NULL, '2574720', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas Bags, WT-26820, @96, Term 0-Days', NULL),
(413, '178', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '14', '', '', NULL, '', '2', '', '', '481', '2574720', NULL, 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-26820, @96, Terms 0-Days', NULL),
(414, '178', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '14', '', '', NULL, '', '2', '', '', '3', NULL, '203.76842425163', 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-26820, @96, Terms 0-Days', NULL),
(415, '178', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '14', '', '', NULL, '', '2', '', '', '482', NULL, '1833.9158182647', 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-26820, @96, Terms 0-Days', NULL),
(416, '178', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '14', '', '', NULL, '', '2', '', '', '475', NULL, '2572682.3157575', 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-26820, @96, Terms 0-Days', NULL),
(417, '176', '2022-05-06', 'PY-0020-2022', '', '', '', '', '', '', '20', '', NULL, '', '1', '1', 'true', '491', '1172336', NULL, 'Paid by Taufiq/Meezan, Ref , COC ETO 924418, SAPT 98238 Cosco 149680', NULL),
(418, '176', '2022-05-06', 'PY-0020-2022', '', '', '', '', '', '', '20', '', NULL, '', '1', '1', 'true', '41', NULL, '1172336', 'Paid to C # ISC-PK-44-42A-22[Tau/Mee,KCP,Canada@1180,5FCL], Ref , COC ETO 924418, SAPT 98238 Cosco 149680', NULL),
(419, '179', '2022-05-08', 'PO-0004-2022', '', '4', '19', '', '', '', '', '', NULL, '', '2', '', '', '475', '2504700.702021', NULL, 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas Bags, WT-26070, @96, Term 0-Days', NULL),
(420, '179', '2022-05-08', 'PO-0004-2022', '', '4', '19', '', '', '', '', '', NULL, '', '2', '', '', '3', NULL, '198.07020209695', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas Bags, WT-26070, @96, Term 0-Days', NULL),
(421, '179', '2022-05-08', 'PO-0004-2022', '', '4', '19', '', '', '', '', '', NULL, '', '2', '', '', '2', NULL, '1782.6318188725', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl], Yellow Peas Bags, WT-26070, @96, Term 0-Days', NULL),
(422, '179', '2022-05-08', 'PO-0004-2022', '', '4', '19', '', '', '', '', '', NULL, '', '2', '', '', '455', NULL, '2502720', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas Bags, WT-26070, @96, Term 0-Days', NULL),
(423, '180', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '15', '', '', NULL, '', '2', '', '', '481', '2502720', NULL, 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-26070, @96, Terms 0-Days', NULL),
(424, '180', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '15', '', '', NULL, '', '2', '', '', '3', NULL, '198.07020209695', 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-26070, @96, Terms 0-Days', NULL),
(425, '180', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '15', '', '', NULL, '', '2', '', '', '482', NULL, '1782.6318188725', 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-26070, @96, Terms 0-Days', NULL),
(426, '180', '2022-05-08', 'SO-0002-2022', '', '', '', '', '2', '15', '', '', NULL, '', '2', '', '', '475', NULL, '2500739.297979', 'Sold to {{buyer}}, Yellow Peas Bags, Bulk, WT-26070, @96, Terms 0-Days', NULL),
(427, '181', '2022-05-06', 'PY-0021-2022', '', '', '', '', '', '', '21', '', NULL, '', '1', '1', 'true', '491', '175000', NULL, 'Paid by Taufiq/Meezan, Ref , Cosco', NULL),
(428, '181', '2022-05-06', 'PY-0021-2022', '', '', '', '', '', '', '21', '', NULL, '', '1', '1', 'true', '41', NULL, '175000', 'Paid to C # ISC-PK-44-42A-22[Tau/Mee,KCP,Canada@1180,5FCL], Ref , Cosco', NULL),
(429, '182', '2022-05-06', 'PY-0022-2022', '', '', '', '', '', '', '22', '', NULL, '', '1', '1', 'true', '492', '1152584', NULL, 'Paid by Taufiq/Meezan, Ref , COC ETO 904666, SAPT 98238, Cosco 149860', NULL),
(430, '182', '2022-05-06', 'PY-0022-2022', '', '', '', '', '', '', '22', '', NULL, '', '1', '1', 'true', '41', NULL, '1152584', 'Paid to C # NCA-ISC-PK44-43B-22[Tau/Mee,KCP@1090,5FCL], Ref , COC ETO 904666, SAPT 98238, Cosco 149860', NULL),
(431, '183', '2022-05-06', 'PY-0023-2022', '', '', '', '', '', '', '23', '', NULL, '', '1', '1', 'true', '492', '175000', NULL, 'Paid by Taufiq/Meezan, Ref , Cosco', NULL),
(432, '183', '2022-05-06', 'PY-0023-2022', '', '', '', '', '', '', '23', '', NULL, '', '1', '1', 'true', '41', NULL, '175000', 'Paid to C # NCA-ISC-PK44-43B-22[Tau/Mee,KCP@1090,5FCL], Ref , Cosco', NULL),
(433, '184', '2022-05-06', 'PY-0024-2022', '', '', '', '', '', '', '24', '', NULL, '', '1', '1', 'true', '455', '211480', NULL, 'Paid by Taufiq/Meezan, Ref , QICT', NULL),
(434, '184', '2022-05-06', 'PY-0024-2022', '', '', '', '', '', '', '24', '', NULL, '', '1', '1', 'true', '41', NULL, '211480', 'Paid to C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl], Ref , QICT', NULL),
(435, '185', '2022-05-06', 'PY-0025-2022', '', '', '', '', '', '', '25', '', NULL, '', '1', '1', 'true', '455', '261800', NULL, 'Paid by Taufiq/Meezan, Ref , Maersk Pakistan', NULL),
(436, '185', '2022-05-06', 'PY-0025-2022', '', '', '', '', '', '', '25', '', NULL, '', '1', '1', 'true', '41', NULL, '261800', 'Paid to C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl], Ref , Maersk Pakistan', NULL),
(437, '186', '2022-05-06', 'PY-0026-2022', '', '', '', '', '', '', '26', '', NULL, '', '1', '1', 'true', '87', '35000', NULL, 'Paid by Taufiq/Meezan, Ref , Salary Paid April - 22', NULL),
(438, '186', '2022-05-06', 'PY-0026-2022', '', '', '', '', '', '', '26', '', NULL, '', '1', '1', 'true', '41', NULL, '35000', 'Paid to Dawood Khan, Ref , Salary Paid April - 22', NULL),
(439, '187', '2022-05-07', 'PY-0027-2022', '', '', '', '', '', '', '27', '', NULL, '', '1', '1', 'true', '127', '567', NULL, 'Paid by Cash, Kesc Bill Flat # 702', NULL),
(440, '187', '2022-05-07', 'PY-0027-2022', '', '', '', '', '', '', '27', '', NULL, '', '1', '1', 'true', '1', NULL, '567', 'Paid to Madina Height Rent A/c, Kesc Bill Flat # 702', NULL),
(447, '188', '2022-05-09', 'PY-0028-2022', '', '', '', '', '', '', '28', '', NULL, '', '1', '1', 'true', '484', '1148558', NULL, 'Paid by Taufiq/Meezan, Ref , COC ETO 900640, SApt 98238, Cosco 149680', NULL),
(448, '188', '2022-05-09', 'PY-0028-2022', '', '', '', '', '', '', '28', '', NULL, '', '1', '1', 'true', '41', NULL, '1148558', 'Paid to C # NCA-ISC-PK-44-43A-22[Tau/Mee,KCP@1090,5FCL], Ref , COC ETO 900640, SApt 98238, Cosco 149680', NULL),
(449, '189', '2022-05-09', 'PY-0029-2022', '', '', '', '', '', '', '29', '', NULL, '', '1', '1', 'true', '484', '175000', NULL, 'Paid by Taufiq/Meezan, Ref , Cosco', NULL),
(450, '189', '2022-05-09', 'PY-0029-2022', '', '', '', '', '', '', '29', '', NULL, '', '1', '1', 'true', '41', NULL, '175000', 'Paid to C # NCA-ISC-PK-44-43A-22[Tau/Mee,KCP@1090,5FCL], Ref , Cosco', NULL),
(451, '190', '2022-05-09', 'PY-0030-2022', '', '', '', '', '', '', '30', '', NULL, '', '1', '1', 'true', '120', '50000', NULL, 'Paid by Cash, Against Cheque', NULL),
(452, '190', '2022-05-09', 'PY-0030-2022', '', '', '', '', '', '', '30', '', NULL, '', '1', '1', 'true', '1', NULL, '50000', 'Paid to Ghani Mamoo, Against Cheque', NULL),
(453, '191', '2022-05-09', 'PY-0031-2022', '', '', '', '', '', '', '31', '', NULL, '', '1', '1', 'true', '167', '10000', NULL, 'Paid by Cash, A/C NT', NULL),
(454, '191', '2022-05-09', 'PY-0031-2022', '', '', '', '', '', '', '31', '', NULL, '', '1', '1', 'true', '1', NULL, '10000', 'Paid to Mol Enterprises, A/C NT', NULL),
(455, '192', '2022-05-09', 'PY-0032-2022', '', '', '', '', '', '', '32', '', NULL, '', '1', '1', 'true', '64', '1134000', NULL, 'Paid by Cash, Dollar Purchase 6000 @ 189 Dubai Tour', NULL),
(456, '192', '2022-05-09', 'PY-0032-2022', '', '', '', '', '', '', '32', '', NULL, '', '1', '1', 'true', '1', NULL, '1134000', 'Paid to Indenting Expenses, Dollar Purchase 6000 @ 189 Dubai Tour', NULL),
(457, '193', '2022-05-09', 'PY-0033-2022', '', '', '', '', '', '', '33', '', NULL, '', '1', '1', 'true', '491', '5500', NULL, 'Paid by Cash, Sealink', NULL),
(458, '193', '2022-05-09', 'PY-0033-2022', '', '', '', '', '', '', '33', '', NULL, '', '1', '1', 'true', '1', NULL, '5500', 'Paid to C # ISC-PK-44-42A-22[Tau/Mee,KCP,Canada@1180,5FCL], Sealink', NULL),
(459, '194', '2022-05-09', 'PY-0034-2022', '', '', '', '', '', '', '34', '', NULL, '', '1', '1', 'true', '492', '5500', NULL, 'Paid by Cash, Sealink', NULL),
(460, '194', '2022-05-09', 'PY-0034-2022', '', '', '', '', '', '', '34', '', NULL, '', '1', '1', 'true', '1', NULL, '5500', 'Paid to C # NCA-ISC-PK44-43B-22[Tau/Mee,KCP@1090,5FCL], Sealink', NULL),
(461, '195', '2022-05-09', 'PY-0035-2022', '', '', '', '', '', '', '35', '', NULL, '', '1', '1', 'true', '455', '3000', NULL, 'Paid by Cash, Sealink', NULL),
(462, '195', '2022-05-09', 'PY-0035-2022', '', '', '', '', '', '', '35', '', NULL, '', '1', '1', 'true', '1', NULL, '3000', 'Paid to C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl], Sealink', NULL),
(463, '196', '2022-05-09', 'PY-0036-2022', '', '', '', '', '', '', '36', '', NULL, '', '1', '1', 'true', '76', '45050', NULL, 'Paid by Cash, A/C Plot 35 Meter cable 4 Core 10MN', NULL),
(464, '196', '2022-05-09', 'PY-0036-2022', '', '', '', '', '', '', '36', '', NULL, '', '1', '1', 'true', '1', NULL, '45050', 'Paid to Saleem Capital Account, A/C Plot 35 Meter cable 4 Core 10MN', NULL),
(465, '197', '2022-05-10', 'PY-0037-2022', '', '', '', '', '', '', '37', '', NULL, '', '1', '1', 'true', '458', '1196663', NULL, 'Paid by Taufiq/Meezan, Ref , COC ETO 948745, Sapt 98238, Cosco 149680', NULL),
(466, '197', '2022-05-10', 'PY-0037-2022', '', '', '', '', '', '', '37', '', NULL, '', '1', '1', 'true', '41', NULL, '1196663', 'Paid to C # ISC-PK-44-42B-22[Tau/Mee,KCP,Canada@1090,5FCL], Ref , COC ETO 948745, Sapt 98238, Cosco 149680', NULL),
(467, '198', '2022-05-10', 'PY-0038-2022', '', '', '', '', '', '', '38', '', NULL, '', '1', '1', 'true', '458', '175000', NULL, 'Paid by Taufiq/Meezan, Ref , Cosco Shipping', NULL),
(468, '198', '2022-05-10', 'PY-0038-2022', '', '', '', '', '', '', '38', '', NULL, '', '1', '1', 'true', '41', NULL, '175000', 'Paid to C # ISC-PK-44-42B-22[Tau/Mee,KCP,Canada@1090,5FCL], Ref , Cosco Shipping', NULL),
(469, '199', '2022-05-10', 'PY-0039-2022', '', '', '', '', '', '', '39', '', NULL, '', '1', '1', 'true', '92', '22000', NULL, 'Paid by Taufiq/Meezan, Ref , Salary Paid April - 22', NULL),
(470, '199', '2022-05-10', 'PY-0039-2022', '', '', '', '', '', '', '39', '', NULL, '', '1', '1', 'true', '41', NULL, '22000', 'Paid to Faizan Hanif , Ref , Salary Paid April - 22', NULL),
(471, '200', '2022-05-10', 'PY-0040-2022', '', '', '', '', '', '', '40', '', NULL, '', '1', '1', 'true', '246', '7000', NULL, 'Paid by Cash, Monthly', NULL),
(472, '200', '2022-05-10', 'PY-0040-2022', '', '', '', '', '', '', '40', '', NULL, '', '1', '1', 'true', '1', NULL, '7000', 'Paid to Muhammad Arif A Aziz, Monthly', NULL),
(473, '201', '2022-05-10', 'PY-0041-2022', '', '', '', '', '', '', '41', '', NULL, '', '1', '1', 'true', '484', '9000', NULL, 'Paid by Cash, Sealink', NULL),
(474, '201', '2022-05-10', 'PY-0041-2022', '', '', '', '', '', '', '41', '', NULL, '', '1', '1', 'true', '1', NULL, '9000', 'Paid to C # NCA-ISC-PK-44-43A-22[Tau/Mee,KCP@1090,5FCL], Sealink', NULL),
(475, '202', '2022-05-10', 'PY-0042-2022', '', '', '', '', '', '', '42', '', NULL, '', '1', '1', 'true', '354', '2300000', NULL, 'Paid by Cash, Paid Cash', NULL),
(476, '202', '2022-05-10', 'PY-0042-2022', '', '', '', '', '', '', '42', '', NULL, '', '1', '1', 'true', '1', NULL, '2300000', 'Paid to Hamza Rafiq, Paid Cash', NULL),
(477, '203', '2022-05-11', 'PY-0043-2022', '', '', '', '', '', '', '43', '', NULL, '', '1', '1', 'true', '76', '100000', NULL, 'Paid by Cash, Zeeshan Hajj Application / Meezan', NULL),
(478, '203', '2022-05-11', 'PY-0043-2022', '', '', '', '', '', '', '43', '', NULL, '', '1', '1', 'true', '1', NULL, '100000', 'Paid to Saleem Capital Account, Zeeshan Hajj Application / Meezan', NULL),
(479, '204', '2022-05-11', 'PY-0044-2022', '', '', '', '', '', '', '44', '', NULL, '', '1', '1', 'true', '98', '46000', NULL, 'Paid by Cash, Hina Haroon 31000 , Shahnaz Bano 15000', NULL),
(480, '204', '2022-05-11', 'PY-0044-2022', '', '', '', '', '', '', '44', '', NULL, '', '1', '1', 'true', '1', NULL, '46000', 'Paid to Munaf Siddique, Hina Haroon 31000 , Shahnaz Bano 15000', NULL),
(481, '205', '2022-05-11', 'PY-0045-2022', '', '', '', '', '', '', '45', '', NULL, '', '1', '1', 'true', '491', '8000', NULL, 'Paid by Cash, Sealink', NULL),
(482, '205', '2022-05-11', 'PY-0045-2022', '', '', '', '', '', '', '45', '', NULL, '', '1', '1', 'true', '1', NULL, '8000', 'Paid to C # ISC-PK-44-42A-22[Tau/Mee,KCP,Canada@1180,5FCL], Sealink', NULL),
(483, '206', '2022-05-11', 'PY-0046-2022', '', '', '', '', '', '', '46', '', NULL, '', '1', '1', 'true', '458', '25000', NULL, 'Paid by Cash, sealink', NULL),
(484, '206', '2022-05-11', 'PY-0046-2022', '', '', '', '', '', '', '46', '', NULL, '', '1', '1', 'true', '1', NULL, '25000', 'Paid to C # ISC-PK-44-42B-22[Tau/Mee,KCP,Canada@1090,5FCL], sealink', NULL),
(485, '207', '2022-05-11', 'PY-0047-2022', '', '', '', '', '', '', '47', '', NULL, '', '1', '1', 'true', '64', '300000', NULL, 'Paid by Horizons/Alfalah, Ref , Bank Al Falah Credit Card', NULL),
(486, '207', '2022-05-11', 'PY-0047-2022', '', '', '', '', '', '', '47', '', NULL, '', '1', '1', 'true', '55', NULL, '300000', 'Paid to Indenting Expenses, Ref , Bank Al Falah Credit Card', NULL),
(487, '208', '2022-05-12', 'PY-0048-2022', '', '', '', '', '', '', '48', '', NULL, '', '1', '1', 'true', '98', '59000', NULL, 'Paid by Cash, Amin Ranchorline', NULL),
(488, '208', '2022-05-12', 'PY-0048-2022', '', '', '', '', '', '', '48', '', NULL, '', '1', '1', 'true', '1', NULL, '59000', 'Paid to Munaf Siddique, Amin Ranchorline', NULL),
(489, '209', '2022-05-13', 'PY-0049-2022', '', '', '', '', '', '', '49', '', NULL, '', '1', '1', 'true', '98', '50000', NULL, 'Paid by Cash, Paid Cash', NULL),
(490, '209', '2022-05-13', 'PY-0049-2022', '', '', '', '', '', '', '49', '', NULL, '', '1', '1', 'true', '1', NULL, '50000', 'Paid to Munaf Siddique, Paid Cash', NULL),
(491, '210', '2022-05-13', 'PY-0050-2022', '', '', '', '', '', '', '50', '', NULL, '', '1', '1', 'true', '354', '2200000', NULL, 'Paid by Cash, Paid Cash', NULL),
(492, '210', '2022-05-13', 'PY-0050-2022', '', '', '', '', '', '', '50', '', NULL, '', '1', '1', 'true', '1', NULL, '2200000', 'Paid to Hamza Rafiq, Paid Cash', NULL),
(493, '211', '2022-05-13', 'PY-0051-2022', '', '', '', '', '', '', '51', '', NULL, '', '1', '1', 'true', '78', '6100', NULL, 'Paid by Cash, 7th M/C Installement 110', NULL),
(494, '211', '2022-05-13', 'PY-0051-2022', '', '', '', '', '', '', '51', '', NULL, '', '1', '1', 'true', '1', NULL, '6100', 'Paid to Saleem Moulana, 7th M/C Installement 110', NULL),
(495, '212', '2022-05-13', 'PY-0052-2022', '', '', '', '', '', '', '52', '', NULL, '', '1', '1', 'true', '172', '5900', NULL, 'Paid by Amin MCB, Ref , 21Th M/C Installement 110', NULL),
(496, '212', '2022-05-13', 'PY-0052-2022', '', '', '', '', '', '', '52', '', NULL, '', '1', '1', 'true', '61', NULL, '5900', 'Paid to Amin Sattar, Ref , 21Th M/C Installement 110', NULL),
(497, '213', '2022-05-14', 'PY-0053-2022', '', '', '', '', '', '', '53', '', NULL, '', '1', '1', 'true', '374', '12550', NULL, 'Paid by Cash, Paid Cash', NULL),
(498, '213', '2022-05-14', 'PY-0053-2022', '', '', '', '', '', '', '53', '', NULL, '', '1', '1', 'true', '1', NULL, '12550', 'Paid to Umair Jodia Bazar, Paid Cash', NULL),
(499, '214', '2022-05-14', 'PY-0054-2022', '', '', '', '', '', '', '54', '', NULL, '', '1', '1', 'true', '324', '9433', NULL, 'Paid by Cash, Paid Cash', NULL),
(500, '214', '2022-05-14', 'PY-0054-2022', '', '', '', '', '', '', '54', '', NULL, '', '1', '1', 'true', '1', NULL, '9433', 'Paid to Salaam Bhai Jodia Bazar, Paid Cash', NULL),
(501, '215', '2022-05-16', 'PY-0055-2022', '', '', '', '', '', '', '55', '', NULL, '', '1', '1', 'true', '64', '9700', NULL, 'Paid by Taufiq/Meezan, Ref , Standard Chartered Credit Card', NULL),
(502, '215', '2022-05-16', 'PY-0055-2022', '', '', '', '', '', '', '55', '', NULL, '', '1', '1', 'true', '41', NULL, '9700', 'Paid to Indenting Expenses, Ref , Standard Chartered Credit Card', NULL),
(503, '216', '2022-05-16', 'PY-0056-2022', '', '', '', '', '', '', '56', '', NULL, '', '1', '1', 'true', '64', '4100', NULL, 'Paid by Taufiq/Meezan, Ref , Hbl Credit Card', NULL),
(504, '216', '2022-05-16', 'PY-0056-2022', '', '', '', '', '', '', '56', '', NULL, '', '1', '1', 'true', '41', NULL, '4100', 'Paid to Indenting Expenses, Ref , Hbl Credit Card', NULL),
(505, '217', '2022-05-17', 'PY-0057-2022', '', '', '', '', '', '', '57', '', NULL, '', '1', '1', 'true', '98', '50000', NULL, 'Paid by Cash, Hina Haroon', NULL),
(506, '217', '2022-05-17', 'PY-0057-2022', '', '', '', '', '', '', '57', '', NULL, '', '1', '1', 'true', '1', NULL, '50000', 'Paid to Munaf Siddique, Hina Haroon', NULL),
(507, '218', '2022-05-18', 'PY-0058-2022', '', '', '', '', '', '', '58', '', NULL, '', '1', '1', 'true', '90', '2310', NULL, 'Paid by Cash, Paid Cash', NULL),
(508, '218', '2022-05-18', 'PY-0058-2022', '', '', '', '', '', '', '58', '', NULL, '', '1', '1', 'true', '1', NULL, '2310', 'Paid to Muhammad Zaid Qazi, Paid Cash', NULL),
(511, '219', '2022-05-19', 'PY-0059-2022', '', '', '', '', '', '', '59', '', NULL, '', '1', '1', 'true', '454', '86720', NULL, 'Paid by Cash, 2710K Packing + PP Bags Lot #', NULL),
(512, '219', '2022-05-19', 'PY-0059-2022', '', '', '', '', '', '', '59', '', NULL, '', '1', '1', 'true', '1', NULL, '86720', 'Paid to C #Marzuk-Matt-ST-426-22[Tau/Soneri,Yp@375,10FCl], 2710K Packing + PP Bags Lot #', NULL),
(513, '220', '2022-05-19', 'PY-0060-2022', '', '', '', '', '', '', '60', '', NULL, '', '1', '1', 'true', '414', '91950', NULL, 'Paid by Cash, Paid Cash', NULL),
(514, '220', '2022-05-19', 'PY-0060-2022', '', '', '', '', '', '', '60', '', NULL, '', '1', '1', 'true', '1', NULL, '91950', 'Paid to Royal Grain (Ashfaq) KHI, Paid Cash', NULL),
(515, '221', '2022-05-19', 'PY-0061-2022', '', '', '', '', '', '', '61', '', NULL, '', '1', '1', 'true', '64', '25000', NULL, 'Paid by Horizons/Meezan, Ref , Bank Alfalah Credit Card', NULL),
(516, '221', '2022-05-19', 'PY-0061-2022', '', '', '', '', '', '', '61', '', NULL, '', '1', '1', 'true', '59', NULL, '25000', 'Paid to Indenting Expenses, Ref , Bank Alfalah Credit Card', NULL),
(517, '222', '2022-05-19', 'PY-0062-2022', '', '', '', '', '', '', '62', '', NULL, '', '1', '1', 'true', '64', '406000', NULL, 'Paid by Taufiq/Meezan, Ref , Bank Alfalah Credit Card', NULL),
(518, '222', '2022-05-19', 'PY-0062-2022', '', '', '', '', '', '', '62', '', NULL, '', '1', '1', 'true', '41', NULL, '406000', 'Paid to Indenting Expenses, Ref , Bank Alfalah Credit Card', NULL),
(519, '223', '2022-05-19', 'PY-0063-2022', '', '', '', '', '', '', '63', '', NULL, '', '1', '1', 'true', '264', '8160', NULL, 'Paid by Cash, Cash Paid', NULL),
(520, '223', '2022-05-19', 'PY-0063-2022', '', '', '', '', '', '', '63', '', NULL, '', '1', '1', 'true', '1', NULL, '8160', 'Paid to Bhattra Sons , Cash Paid', NULL),
(521, '224', '2022-05-19', 'PY-0064-2022', '', '', '', '', '', '', '64', '', NULL, '', '1', '1', 'true', '64', '6310', NULL, 'Paid by Cash, Zeeshan Mobile 3000, Water 210 Sp Moblie 2000, Power Pluck 1100', NULL),
(522, '224', '2022-05-19', 'PY-0064-2022', '', '', '', '', '', '', '64', '', NULL, '', '1', '1', 'true', '1', NULL, '6310', 'Paid to Indenting Expenses, Zeeshan Mobile 3000, Water 210 Sp Moblie 2000, Power Pluck 1100', NULL),
(523, '225', '2022-05-19', 'PY-0065-2022', '', '', '', '', '', '', '65', '', NULL, '', '1', '1', 'true', '64', '2570', NULL, 'Paid by Cash, FIR Car 1000, Taufiq Cell 120, Staionary 750, Washroom 700', NULL),
(524, '225', '2022-05-19', 'PY-0065-2022', '', '', '', '', '', '', '65', '', NULL, '', '1', '1', 'true', '1', NULL, '2570', 'Paid to Indenting Expenses, FIR Car 1000, Taufiq Cell 120, Staionary 750, Washroom 700', NULL),
(525, '226', '2022-05-20', 'PY-0066-2022', '', '', '', '', '', '', '66', '', NULL, '', '1', '1', 'true', '2', '360', NULL, 'Paid by Cash, Leapords', NULL),
(526, '226', '2022-05-20', 'PY-0066-2022', '', '', '', '', '', '', '66', '', NULL, '', '1', '1', 'true', '1', NULL, '360', 'Paid to Local Brokery, Leapords', NULL),
(527, '227', '2022-05-20', 'PY-0067-2022', '', '', '', '', '', '', '67', '', NULL, '', '1', '1', 'true', '212', '42941', NULL, 'Paid by Cash, Brokery Paid', NULL),
(528, '227', '2022-05-20', 'PY-0067-2022', '', '', '', '', '', '', '67', '', NULL, '', '1', '1', 'true', '1', NULL, '42941', 'Paid to Shehroz Broker c/o Hussain Kaas KHI, Brokery Paid', NULL),
(529, '228', '2022-05-20', 'PY-0068-2022', '', '', '', '', '', '', '68', '', NULL, '', '1', '1', 'true', '486', '20000', NULL, 'Paid by Cash, Paid Cash', NULL),
(530, '228', '2022-05-20', 'PY-0068-2022', '', '', '', '', '', '', '68', '', NULL, '', '1', '1', 'true', '1', NULL, '20000', 'Paid to Mast Qalandar, Paid Cash', NULL),
(531, '148', '2022-05-21', 'RE-0126-2022', 'REP-0126-2022', '', '', '', '', '', '', '126', NULL, '', '1', '1', 'true', '364', '2000000', NULL, 'Paid to Yousuf Bawani, , Hawala', NULL),
(532, '148', '2022-05-21', 'RE-0126-2022', 'REP-0126-2022', '', '', '', '', '', '', '126', NULL, '', '1', '1', 'true', '387', NULL, '2000000', 'Rec in FM Traders, , Hawala', NULL),
(533, '229', '2022-05-21', 'RE-0127-2022', '', '', '', '', '', '', '', '127', NULL, '', '1', '1', 'true', '1', '5500', NULL, 'Rec from C # ISC-PK-44-42A-22[Tau/Mee,KCP,Canada@1180,5FCL], , Rec Sealink', NULL),
(534, '229', '2022-05-21', 'RE-0127-2022', '', '', '', '', '', '', '', '127', NULL, '', '1', '1', 'true', '491', NULL, '5500', 'Rec Cash, , Rec Sealink', NULL),
(535, '230', '2022-05-21', 'RE-0128-2022', '', '', '', '', '', '', '', '128', NULL, '', '1', '1', 'true', '1', '125000', NULL, 'Rec from Qadir Midtrance (Maroof Broker), , Rec Imran', NULL),
(536, '230', '2022-05-21', 'RE-0128-2022', '', '', '', '', '', '', '', '128', NULL, '', '1', '1', 'true', '428', NULL, '125000', 'Rec Cash, , Rec Imran', NULL),
(537, '231', '2022-05-23', 'RE-0129-2022', '', '', '', '', '', '', '', '129', NULL, '', '1', '1', 'true', '59', '7500000', NULL, 'Rec from Humair Jabbar Bro , , A/C Nafees tr 5700000+1000000+800000', NULL),
(538, '231', '2022-05-23', 'RE-0129-2022', '', '', '', '', '', '', '', '129', NULL, '', '1', '1', 'true', '490', NULL, '7500000', 'Rec in Horizons/Meezan, , A/C Nafees tr 5700000+1000000+800000', NULL),
(539, '232', '2022-05-23', 'RE-0130-2022', '', '', '', '', '', '', '', '130', NULL, '', '1', '1', 'true', '59', '1128500', NULL, 'Rec from Humair Jabbar Bro , , A/C Nafees Traders 128500+1000000', NULL),
(540, '232', '2022-05-23', 'RE-0130-2022', '', '', '', '', '', '', '', '130', NULL, '', '1', '1', 'true', '490', NULL, '1128500', 'Rec in Horizons/Meezan, , A/C Nafees Traders 128500+1000000', NULL),
(541, '233', '2022-05-23', 'RE-0131-2022', '', '', '', '', '', '', '', '131', NULL, '', '1', '1', 'true', '60', '3000000', NULL, 'Rec from Humair Jabbar Bro , , A/C Nafees Traders 1000000*3', NULL),
(542, '233', '2022-05-23', 'RE-0131-2022', '', '', '', '', '', '', '', '131', NULL, '', '1', '1', 'true', '490', NULL, '3000000', 'Rec in Horizons/UBL, , A/C Nafees Traders 1000000*3', NULL),
(543, '234', '2022-05-23', 'RE-0132-2022', '', '', '', '', '', '', '', '132', NULL, '', '1', '1', 'true', '41', '600000', NULL, 'Rec from Classic Broker, , 400000+200000', NULL),
(544, '234', '2022-05-23', 'RE-0132-2022', '', '', '', '', '', '', '', '132', NULL, '', '1', '1', 'true', '38', NULL, '600000', 'Rec in Taufiq/Meezan, , 400000+200000', NULL),
(545, '235', '2022-05-23', 'RE-0133-2022', '', '', '', '', '', '', '', '133', NULL, '', '1', '1', 'true', '43', '1500000', NULL, 'Rec from Classic Broker,', NULL),
(546, '235', '2022-05-23', 'RE-0133-2022', '', '', '', '', '', '', '', '133', NULL, '', '1', '1', 'true', '38', NULL, '1500000', 'Rec in Taufiq/Alfalah,', NULL),
(547, '236', '2022-05-23', 'RE-0134-2022', '', '', '', '', '', '', '', '134', NULL, '', '1', '1', 'true', '385', '288415', NULL, 'Rec from Classic Broker,', NULL),
(548, '236', '2022-05-23', 'RE-0134-2022', '', '', '', '', '', '', '', '134', NULL, '', '1', '1', 'true', '38', NULL, '288415', 'Rec in Taufiq/Alhabib,', NULL),
(549, '237', '2022-05-23', 'RE-0135-2022', 'REP-0135-2022', '', '', '', '', '', '', '135', NULL, '', '1', '1', 'true', '242', '500000', NULL, 'Paid to Asfand Yar (Rafi & Co) Peshawar, , Khurram Enterprise/ Meezan', NULL),
(550, '237', '2022-05-23', 'RE-0135-2022', 'REP-0135-2022', '', '', '', '', '', '', '135', NULL, '', '1', '1', 'true', '407', NULL, '500000', 'Rec in Mushtaq Essani, , Khurram Enterprise/ Meezan', NULL),
(551, '238', '2022-05-23', 'RE-0136-2022', '', '', '', '', '', '', '', '136', NULL, '', '1', '1', 'true', '40', '1500000', NULL, 'Rec from Ahmed Trading Pindi,', NULL),
(552, '238', '2022-05-23', 'RE-0136-2022', '', '', '', '', '', '', '', '136', NULL, '', '1', '1', 'true', '102', NULL, '1500000', 'Rec in Taufiq/UBL,', NULL),
(553, '239', '2022-05-23', 'RE-0137-2022', '', '', '', '', '', '', '', '137', NULL, '', '1', '1', 'true', '46', '1980000', NULL, 'Rec from Sadaf Traders HYD, , 990000*2', NULL),
(554, '239', '2022-05-23', 'RE-0137-2022', '', '', '', '', '', '', '', '137', NULL, '', '1', '1', 'true', '108', NULL, '1980000', 'Rec in Taufiq/MCB, , 990000*2', NULL),
(555, '240', '2022-05-23', 'RE-0138-2022', '', '', '', '', '', '', '', '138', NULL, '', '1', '1', 'true', '1', '100000', NULL, 'Rec from Ahmed Din Nimko Aligarh,', NULL),
(556, '240', '2022-05-23', 'RE-0138-2022', '', '', '', '', '', '', '', '138', NULL, '', '1', '1', 'true', '216', NULL, '100000', 'Rec Cash,', NULL),
(557, '241', '2022-05-23', 'RE-0139-2022', '', '', '', '', '', '', '', '139', NULL, '', '1', '1', 'true', '1', '50000', NULL, 'Rec from Khalid & Sons Water Pump,', NULL),
(558, '241', '2022-05-23', 'RE-0139-2022', '', '', '', '', '', '', '', '139', NULL, '', '1', '1', 'true', '381', NULL, '50000', 'Rec Cash,', NULL),
(559, '242', '2022-05-23', 'RE-0140-2022', '', '', '', '', '', '', '', '140', NULL, '', '1', '1', 'true', '1', '30000', NULL, 'Rec from M Yousuf Ziauddin,', NULL),
(560, '242', '2022-05-23', 'RE-0140-2022', '', '', '', '', '', '', '', '140', NULL, '', '1', '1', 'true', '355', NULL, '30000', 'Rec Cash,', NULL),
(561, '243', '2022-05-21', 'PY-0069-2022', '', '', '', '', '', '', '69', '', NULL, '', '1', '1', 'true', '353', '9549', NULL, 'Paid by Cash, Paid Cash', NULL),
(562, '243', '2022-05-21', 'PY-0069-2022', '', '', '', '', '', '', '69', '', NULL, '', '1', '1', 'true', '1', NULL, '9549', 'Paid to Afzal Noor Muhammad, Paid Cash', NULL),
(563, '244', '2022-05-21', 'PY-0070-2022', '', '', '', '', '', '', '70', '', NULL, '', '1', '1', 'true', '92', '35000', NULL, 'Paid by Cash, Paid Cash', NULL),
(564, '244', '2022-05-21', 'PY-0070-2022', '', '', '', '', '', '', '70', '', NULL, '', '1', '1', 'true', '1', NULL, '35000', 'Paid to Faizan Hanif , Paid Cash', NULL),
(565, '245', '2022-05-23', 'PY-0071-2022', '', '', '', '', '', '', '71', '', NULL, '', '1', '1', 'true', '87', '5000', NULL, 'Paid by Cash, Paid Cash', NULL),
(566, '245', '2022-05-23', 'PY-0071-2022', '', '', '', '', '', '', '71', '', NULL, '', '1', '1', 'true', '1', NULL, '5000', 'Paid to Dawood Khan, Paid Cash', NULL),
(567, '246', '2022-05-23', 'PY-0072-2022', '', '', '', '', '', '', '72', '', NULL, '', '1', '1', 'true', '78', '360000', NULL, 'Paid by Cash, Against Cheques', NULL),
(568, '246', '2022-05-23', 'PY-0072-2022', '', '', '', '', '', '', '72', '', NULL, '', '1', '1', 'true', '1', NULL, '360000', 'Paid to Saleem Moulana, Against Cheques', NULL),
(569, '119', '2022-05-17', 'RE-0099-2022', 'REP-0099-2022', '', '', '', '', '', '', '99', NULL, '', '1', '1', 'true', '252', '1740000', NULL, 'Paid to AG Dall Mill, , Pulse Global / MCB 100000+740000', NULL),
(570, '119', '2022-05-17', 'RE-0099-2022', 'REP-0099-2022', '', '', '', '', '', '', '99', NULL, '', '1', '1', 'true', '391', NULL, '1740000', 'Rec in Imran & Owais Broker, , Pulse Global / MCB 100000+740000', NULL),
(571, '247', '2022-05-23', 'RE-0141-2022', '', '', '', '', '', '', '', '141', NULL, '', '1', '1', 'true', '41', '760000', NULL, 'Rec from Yousuf Bawani,', NULL),
(572, '247', '2022-05-23', 'RE-0141-2022', '', '', '', '', '', '', '', '141', NULL, '', '1', '1', 'true', '387', NULL, '760000', 'Rec in Taufiq/Meezan,', NULL),
(573, '248', '2022-05-23', 'RE-0142-2022', 'REP-0142-2022', '', '', '', '', '', '', '142', NULL, '', '1', '1', 'true', '414', '990000', NULL, 'Paid to MM Dall Mill KHI (Habib Bhai), , Kaas Tr / Soneri', NULL),
(574, '248', '2022-05-23', 'RE-0142-2022', 'REP-0142-2022', '', '', '', '', '', '', '142', NULL, '', '1', '1', 'true', '204', NULL, '990000', 'Rec in Royal Grain (Ashfaq) KHI, , Kaas Tr / Soneri', NULL),
(575, '249', '2022-05-23', 'RE-0143-2022', '', '', '', '', '', '', '', '143', NULL, '', '1', '1', 'true', '385', '136600', NULL, 'Rec from Classic Broker,', NULL),
(576, '249', '2022-05-23', 'RE-0143-2022', '', '', '', '', '', '', '', '143', NULL, '', '1', '1', 'true', '38', NULL, '136600', 'Rec in Taufiq/Alhabib,', NULL),
(577, '250', '2022-05-24', 'RE-0144-2022', '', '', '', '', '', '', '', '144', NULL, '', '1', '1', 'true', '60', '2270000', NULL, 'Rec from Humair Jabbar Bro , , A/C Nafees Traders 1000000 400000 150000 720000', NULL),
(578, '250', '2022-05-24', 'RE-0144-2022', '', '', '', '', '', '', '', '144', NULL, '', '1', '1', 'true', '490', NULL, '2270000', 'Rec in Horizons/UBL, , A/C Nafees Traders 1000000 400000 150000 720000', NULL),
(579, '251', '2022-05-24', 'RE-0145-2022', '', '', '', '', '', '', '', '145', NULL, '', '1', '1', 'true', '60', '1333900', NULL, 'Rec from Humair Jabbar Bro , , A/C Nafees Tr 1000000 + 333900', NULL),
(580, '251', '2022-05-24', 'RE-0145-2022', '', '', '', '', '', '', '', '145', NULL, '', '1', '1', 'true', '490', NULL, '1333900', 'Rec in Horizons/UBL, , A/C Nafees Tr 1000000 + 333900', NULL),
(581, '252', '2022-05-24', 'RE-0146-2022', '', '', '', '', '', '', '', '146', NULL, '', '1', '1', 'true', '59', '1900000', NULL, 'Rec from Humair Jabbar Bro , , A/C Nafees Tr 1000000+900000', NULL),
(582, '252', '2022-05-24', 'RE-0146-2022', '', '', '', '', '', '', '', '146', NULL, '', '1', '1', 'true', '490', NULL, '1900000', 'Rec in Horizons/Meezan, , A/C Nafees Tr 1000000+900000', NULL),
(583, '253', '2022-05-24', 'RE-0147-2022', '', '', '', '', '', '', '', '147', NULL, '', '1', '1', 'true', '57', '980000', NULL, 'Rec from Humair Jabbar Bro , , A/C Nafees Tr', NULL),
(584, '253', '2022-05-24', 'RE-0147-2022', '', '', '', '', '', '', '', '147', NULL, '', '1', '1', 'true', '490', NULL, '980000', 'Rec in Horizons/Al-Habib, , A/C Nafees Tr', NULL);
INSERT INTO `bi_gj_entries` (`id`, `gj_ref_id`, `gj_date`, `gj_ref_no`, `gj_cross_ref_no`, `po_ref_id`, `por_ref_id`, `so_ref_no`, `so_ref_id`, `sor_ref_id`, `py_ref_id`, `re_ref_id`, `ex_ref_id`, `ch_ref_id`, `company_ref_id`, `branch_ref_id`, `is_default_company`, `account_ref_id`, `debit`, `credit`, `description`, `remarks`) VALUES
(585, '254', '2022-05-24', 'RE-0148-2022', '', '', '', '', '', '', '', '148', NULL, '', '1', '1', 'true', '43', '400000', NULL, 'Rec from Classic Broker,', NULL),
(586, '254', '2022-05-24', 'RE-0148-2022', '', '', '', '', '', '', '', '148', NULL, '', '1', '1', 'true', '38', NULL, '400000', 'Rec in Taufiq/Alfalah,', NULL),
(587, '255', '2022-05-24', 'RE-0149-2022', '', '', '', '', '', '', '', '149', NULL, '', '1', '1', 'true', '40', '366000', NULL, 'Rec from Classic Broker, , 166000+200000', NULL),
(588, '255', '2022-05-24', 'RE-0149-2022', '', '', '', '', '', '', '', '149', NULL, '', '1', '1', 'true', '38', NULL, '366000', 'Rec in Taufiq/UBL, , 166000+200000', NULL),
(589, '256', '2022-05-24', 'RE-0150-2022', '', '', '', '', '', '', '', '150', NULL, '', '1', '1', 'true', '1', '1800', NULL, 'Rec from Faizan Amin,', NULL),
(590, '256', '2022-05-24', 'RE-0150-2022', '', '', '', '', '', '', '', '150', NULL, '', '1', '1', 'true', '181', NULL, '1800', 'Rec Cash,', NULL),
(591, '257', '2022-05-24', 'RE-0151-2022', '', '', '', '', '', '', '', '151', NULL, '', '1', '1', 'true', '1', '4000', NULL, 'Rec from Zulfiqar Larakana, , A/C Anwer Aligarh', NULL),
(592, '257', '2022-05-24', 'RE-0151-2022', '', '', '', '', '', '', '', '151', NULL, '', '1', '1', 'true', '377', NULL, '4000', 'Rec Cash, , A/C Anwer Aligarh', NULL),
(593, '258', '2022-05-24', 'RE-0152-2022', '', '', '', '', '', '', '', '152', NULL, '', '1', '1', 'true', '1', '30000', NULL, 'Rec from Akhtar New KHI,', NULL),
(594, '258', '2022-05-24', 'RE-0152-2022', '', '', '', '', '', '', '', '152', NULL, '', '1', '1', 'true', '356', NULL, '30000', 'Rec Cash,', NULL),
(595, '259', '2022-05-24', 'RE-0153-2022', '', '', '', '', '', '', '', '153', NULL, '', '1', '1', 'true', '1', '10700', NULL, 'Rec from AG Dall Mill,', NULL),
(596, '259', '2022-05-24', 'RE-0153-2022', '', '', '', '', '', '', '', '153', NULL, '', '1', '1', 'true', '391', NULL, '10700', 'Rec Cash,', NULL),
(597, '25', '2022-05-09', 'RE-0016-2022', '', '', '', '', '', '', '', '16', NULL, '', '1', '1', 'true', '385', '209939', NULL, 'Rec from Classic Broker, , 177939+32000', NULL),
(598, '25', '2022-05-09', 'RE-0016-2022', '', '', '', '', '', '', '', '16', NULL, '', '1', '1', 'true', '38', NULL, '209939', 'Rec in Taufiq/Alhabib, , 177939+32000', NULL),
(599, '69', '2022-05-11', 'RE-0055-2022', '', '', '', '', '', '', '', '55', NULL, '', '1', '1', 'true', '41', '1450000', NULL, 'Rec from HM Paracha Multan, , 990000+21000+250000', NULL),
(600, '69', '2022-05-11', 'RE-0055-2022', '', '', '', '', '', '', '', '55', NULL, '', '1', '1', 'true', '404', NULL, '1450000', 'Rec in Taufiq/Meezan, , 990000+21000+250000', NULL),
(601, '260', '2022-05-23', 'PY-0073-2022', '', '', '', '', '', '', '73', '', NULL, '', '1', '1', 'true', '76', '10000', NULL, 'Paid by Cash, Z/A Saleem Moulana , Samso masi', NULL),
(602, '260', '2022-05-23', 'PY-0073-2022', '', '', '', '', '', '', '73', '', NULL, '', '1', '1', 'true', '1', NULL, '10000', 'Paid to Saleem Capital Account, Z/A Saleem Moulana , Samso masi', NULL),
(603, '261', '2022-05-24', 'PY-0074-2022', '', '', '', '', '', '', '74', '', NULL, '', '1', '1', 'true', '497', '2560555', NULL, 'Paid by Taufiq/Meezan, Ref , COC ETO 603555, RAP Tr 12000, Alhamd 194500', NULL),
(604, '261', '2022-05-24', 'PY-0074-2022', '', '', '', '', '', '', '74', '', NULL, '', '1', '1', 'true', '41', NULL, '2560555', 'Paid to C # MRZ-SC-167-YP-22, Ref , COC ETO 603555, RAP Tr 12000, Alhamd 194500', NULL),
(605, '262', '2022-05-24', 'PY-0075-2022', '', '', '', '', '', '', '75', '', NULL, '', '1', '1', 'true', '497', '377662', NULL, 'Paid by Taufiq/Meezan, Ref , Maersk', NULL),
(606, '262', '2022-05-24', 'PY-0075-2022', '', '', '', '', '', '', '75', '', NULL, '', '1', '1', 'true', '41', NULL, '377662', 'Paid to C # MRZ-SC-167-YP-22, Ref , Maersk', NULL),
(607, '263', '2022-05-24', 'PY-0076-2022', '', '', '', '', '', '', '76', '', NULL, '', '1', '1', 'true', '497', '8006995', NULL, 'Paid by Taufiq/Meezan, Ref , Maersk 1500000+6506995', NULL),
(608, '263', '2022-05-24', 'PY-0076-2022', '', '', '', '', '', '', '76', '', NULL, '', '1', '1', 'true', '41', NULL, '8006995', 'Paid to C # MRZ-SC-167-YP-22, Ref , Maersk 1500000+6506995', NULL),
(609, '264', '2022-05-24', 'PY-0077-2022', '', '', '', '', '', '', '77', '', NULL, '', '1', '1', 'true', '497', '59500', NULL, 'Paid by Cash, Stamp Duty', NULL),
(610, '264', '2022-05-24', 'PY-0077-2022', '', '', '', '', '', '', '77', '', NULL, '', '1', '1', 'true', '1', NULL, '59500', 'Paid to C # MRZ-SC-167-YP-22, Stamp Duty', NULL),
(611, '265', '2022-05-24', 'PY-0078-2022', '', '', '', '', '', '', '78', '', NULL, '', '1', '1', 'true', '432', '3000', NULL, 'Paid by Cash, Godown Rent', NULL),
(612, '265', '2022-05-24', 'PY-0078-2022', '', '', '', '', '', '', '78', '', NULL, '', '1', '1', 'true', '1', NULL, '3000', 'Paid to Dates Deal-06-22, Amin Sattar, Godown Rent', NULL),
(613, '266', '2022-05-24', 'PY-0079-2022', '', '', '', '', '', '', '79', '', NULL, '', '1', '1', 'true', '64', '11880', NULL, 'Paid by Cash, Internet Device 5000, CD Antivirus 3000, Staitionory 3880', NULL),
(614, '266', '2022-05-24', 'PY-0079-2022', '', '', '', '', '', '', '79', '', NULL, '', '1', '1', 'true', '1', NULL, '11880', 'Paid to Indenting Expenses, Internet Device 5000, CD Antivirus 3000, Staitionory 3880', NULL),
(615, '267', '2022-05-09', 'CH-0001-2022', '', '', '', '', '', '', '', '', NULL, '1', '1', '1', 'true', '41', '100000', NULL, 'Rec chq from Khalid & Sons Water Pump,', NULL),
(616, '267', '2022-05-09', 'CH-0001-2022', '', '', '', '', '', '', '', '', NULL, '1', '1', '1', 'true', '381', NULL, '100000', 'Rec chq in Taufiq/Meezan,', NULL),
(617, '268', '2022-05-09', 'CH-0003-2022', '', '', '', '', '', '', '', '', NULL, '3', '1', '1', 'true', '43', '4600000', NULL, 'Rec chq from Midtrans,', NULL),
(618, '268', '2022-05-09', 'CH-0003-2022', '', '', '', '', '', '', '', '', NULL, '3', '1', '1', 'true', '481', NULL, '4600000', 'Rec chq in Taufiq/Alfalah,', NULL),
(619, '269', '2022-05-09', 'CH-0004-2022', '', '', '', '', '', '', '', '', NULL, '4', '1', '1', 'true', '41', '4600000', NULL, 'Rec chq from Midtrans,', NULL),
(620, '269', '2022-05-09', 'CH-0004-2022', '', '', '', '', '', '', '', '', NULL, '4', '1', '1', 'true', '481', NULL, '4600000', 'Rec chq in Taufiq/Meezan,', NULL),
(621, '270', '2022-05-10', 'CH-0005-2022', '', '', '', '', '', '', '', '', NULL, '5', '1', '1', 'true', '41', '14000', NULL, 'Rec chq from Akhtar New KHI,', NULL),
(622, '270', '2022-05-10', 'CH-0005-2022', '', '', '', '', '', '', '', '', NULL, '5', '1', '1', 'true', '356', NULL, '14000', 'Rec chq in Taufiq/Meezan,', NULL),
(623, '271', '2022-05-11', 'CH-0006-2022', '', '', '', '', '', '', '', '', NULL, '6', '1', '1', 'true', '41', '100000', NULL, 'Rec chq from Mariam Trader,', NULL),
(624, '271', '2022-05-11', 'CH-0006-2022', '', '', '', '', '', '', '', '', NULL, '6', '1', '1', 'true', '392', NULL, '100000', 'Rec chq in Taufiq/Meezan,', NULL),
(625, '272', '2022-05-12', 'CH-0007-2022', '', '', '', '', '', '', '', '', NULL, '7', '1', '1', 'true', '353', '4000', NULL, 'Paid chq to', NULL),
(626, '272', '2022-05-12', 'CH-0007-2022', '', '', '', '', '', '', '', '', NULL, '7', '1', '1', 'true', '414', NULL, '4000', 'Rec chq from', NULL),
(627, '273', '2022-05-10', 'CH-0008-2022', '', '', '', '', '', '', '', '', NULL, '8', '1', '1', 'true', '41', '450000', NULL, 'Rec chq from Umair Paracha Quetta , , Cashed Rec Tasneem Alam', NULL),
(628, '273', '2022-05-10', 'CH-0008-2022', '', '', '', '', '', '', '', '', NULL, '8', '1', '1', 'true', '278', NULL, '450000', 'Rec chq in Taufiq/Meezan, , Cashed Rec Tasneem Alam', NULL),
(629, '274', '2022-05-11', 'CH-0009-2022', '', '', '', '', '', '', '', '', NULL, '9', '1', '1', 'true', '41', '60000', NULL, 'Rec chq from Umair Paracha Quetta ,', NULL),
(630, '274', '2022-05-11', 'CH-0009-2022', '', '', '', '', '', '', '', '', NULL, '9', '1', '1', 'true', '278', NULL, '60000', 'Rec chq in Taufiq/Meezan,', NULL),
(631, '275', '2022-05-10', 'CH-0010-2022', '', '', '', '', '', '', '', '', NULL, '10', '1', '1', 'true', '43', '700000', NULL, 'Rec chq from Raheel Broker C/O Tahir Broker,', NULL),
(632, '275', '2022-05-10', 'CH-0010-2022', '', '', '', '', '', '', '', '', NULL, '10', '1', '1', 'true', '482', NULL, '700000', 'Rec chq in Taufiq/Alfalah,', NULL),
(633, '276', '2022-05-10', 'CH-0011-2022', '', '', '', '', '', '', '', '', NULL, '11', '1', '1', 'true', '43', '600000', NULL, 'Rec chq from Raheel Broker C/O Tahir Broker,', NULL),
(634, '276', '2022-05-10', 'CH-0011-2022', '', '', '', '', '', '', '', '', NULL, '11', '1', '1', 'true', '482', NULL, '600000', 'Rec chq in Taufiq/Alfalah,', NULL),
(635, '277', '2022-05-10', 'CH-0012-2022', '', '', '', '', '', '', '', '', NULL, '12', '1', '1', 'true', '43', '200000', NULL, 'Rec chq from Raheel Broker C/O Tahir Broker,', NULL),
(636, '277', '2022-05-10', 'CH-0012-2022', '', '', '', '', '', '', '', '', NULL, '12', '1', '1', 'true', '482', NULL, '200000', 'Rec chq in Taufiq/Alfalah,', NULL),
(637, '278', '2022-05-10', 'CH-0013-2022', '', '', '', '', '', '', '', '', NULL, '13', '1', '1', 'true', '41', '500000', NULL, 'Rec chq from Raheel Broker C/O Tahir Broker,', NULL),
(638, '278', '2022-05-10', 'CH-0013-2022', '', '', '', '', '', '', '', '', NULL, '13', '1', '1', 'true', '482', NULL, '500000', 'Rec chq in Taufiq/Meezan,', NULL),
(639, '279', '2022-05-10', 'CH-0014-2022', '', '', '', '', '', '', '', '', NULL, '14', '1', '1', 'true', '353', '700000', NULL, 'Paid chq to', NULL),
(640, '279', '2022-05-10', 'CH-0014-2022', '', '', '', '', '', '', '', '', NULL, '14', '1', '1', 'true', '482', NULL, '700000', 'Rec chq from', NULL),
(641, '280', '2022-05-10', 'CH-0015-2022', '', '', '', '', '', '', '', '', NULL, '15', '1', '1', 'true', '353', '100000', NULL, 'Paid chq to', NULL),
(642, '280', '2022-05-10', 'CH-0015-2022', '', '', '', '', '', '', '', '', NULL, '15', '1', '1', 'true', '482', NULL, '100000', 'Rec chq from', NULL),
(643, '281', '2022-05-13', 'CH-0016-2022', '', '', '', '', '', '', '', '', NULL, '16', '1', '1', 'true', '44', '300000', NULL, 'Rec chq from Aslam Bawani (Yousuf Dall Mill Hyd),', NULL),
(644, '281', '2022-05-13', 'CH-0016-2022', '', '', '', '', '', '', '', '', NULL, '16', '1', '1', 'true', '423', NULL, '300000', 'Rec chq in Taufiq/Askari,', NULL),
(645, '282', '2022-05-12', 'CH-0017-2022', '', '', '', '', '', '', '', '', NULL, '17', '1', '1', 'true', '353', '125750', NULL, 'Paid chq to', NULL),
(646, '282', '2022-05-12', 'CH-0017-2022', '', '', '', '', '', '', '', '', NULL, '17', '1', '1', 'true', '423', NULL, '125750', 'Rec chq from', NULL),
(647, '283', '2022-05-12', 'CH-0019-2022', '', '', '', '', '', '', '', '', NULL, '19', '1', '1', 'true', '353', '134000', NULL, 'Paid chq to', NULL),
(648, '283', '2022-05-12', 'CH-0019-2022', '', '', '', '', '', '', '', '', NULL, '19', '1', '1', 'true', '423', NULL, '134000', 'Rec chq from', NULL),
(649, '284', '2022-05-13', 'CH-0020-2022', '', '', '', '', '', '', '', '', NULL, '20', '1', '1', 'true', '59', '100000', NULL, 'Rec chq from Aslam Bawani (Yousuf Dall Mill Hyd),', NULL),
(650, '284', '2022-05-13', 'CH-0020-2022', '', '', '', '', '', '', '', '', NULL, '20', '1', '1', 'true', '423', NULL, '100000', 'Rec chq in Horizons/Meezan,', NULL),
(651, '285', '2022-05-25', 'RE-0154-2022', 'REP-0154-2022', '', '', '', '', '', '', '154', NULL, '', '1', '1', 'true', '414', '1000000', NULL, 'Paid to Rahil Broker C/O Tahir Broker, , Kaas Tr / Alhabib', NULL),
(652, '285', '2022-05-25', 'RE-0154-2022', 'REP-0154-2022', '', '', '', '', '', '', '154', NULL, '', '1', '1', 'true', '159', NULL, '1000000', 'Rec in Royal Grain (Ashfaq) KHI, , Kaas Tr / Alhabib', NULL),
(653, '286', '2022-05-25', 'RE-0155-2022', 'REP-0155-2022', '', '', '', '', '', '', '155', NULL, '', '1', '1', 'true', '414', '500000', NULL, 'Paid to Rahil Broker C/O Tahir Broker, , Kaas Tr / Meezan', NULL),
(654, '286', '2022-05-25', 'RE-0155-2022', 'REP-0155-2022', '', '', '', '', '', '', '155', NULL, '', '1', '1', 'true', '159', NULL, '500000', 'Rec in Royal Grain (Ashfaq) KHI, , Kaas Tr / Meezan', NULL),
(655, '287', '2022-05-25', 'RE-0156-2022', 'REP-0156-2022', '', '', '', '', '', '', '156', NULL, '', '1', '1', 'true', '242', '1100000', NULL, 'Paid to Rahil Broker C/O Tahir Broker, , Khurram Enterpise / Meezan', NULL),
(656, '287', '2022-05-25', 'RE-0156-2022', 'REP-0156-2022', '', '', '', '', '', '', '156', NULL, '', '1', '1', 'true', '159', NULL, '1100000', 'Rec in Mushtaq Essani, , Khurram Enterpise / Meezan', NULL),
(657, '288', '2022-05-25', 'RE-0157-2022', 'REP-0157-2022', '', '', '', '', '', '', '157', NULL, '', '1', '1', 'true', '364', '1500000', NULL, 'Paid to AG Dall Mill, , Hawala', NULL),
(658, '288', '2022-05-25', 'RE-0157-2022', 'REP-0157-2022', '', '', '', '', '', '', '157', NULL, '', '1', '1', 'true', '391', NULL, '1500000', 'Rec in FM Traders, , Hawala', NULL),
(659, '289', '2022-05-25', 'RE-0158-2022', '', '', '', '', '', '', '', '158', NULL, '', '1', '1', 'true', '385', '300000', NULL, 'Rec from Classic Broker,', NULL),
(660, '289', '2022-05-25', 'RE-0158-2022', '', '', '', '', '', '', '', '158', NULL, '', '1', '1', 'true', '38', NULL, '300000', 'Rec in Taufiq/Alhabib,', NULL),
(661, '290', '2022-05-25', 'RE-0159-2022', '', '', '', '', '', '', '', '159', NULL, '', '1', '1', 'true', '45', '384000', NULL, 'Rec from Classic Broker,', NULL),
(662, '290', '2022-05-25', 'RE-0159-2022', '', '', '', '', '', '', '', '159', NULL, '', '1', '1', 'true', '38', NULL, '384000', 'Rec in Taufiq/JS,', NULL),
(663, '291', '2022-05-25', 'RE-0160-2022', '', '', '', '', '', '', '', '160', NULL, '', '1', '1', 'true', '1', '122230', NULL, 'Rec from Yousuf Bawani,', NULL),
(664, '291', '2022-05-25', 'RE-0160-2022', '', '', '', '', '', '', '', '160', NULL, '', '1', '1', 'true', '387', NULL, '122230', 'Rec Cash,', NULL),
(665, '292', '2022-05-25', 'PY-0080-2022', '', '', '', '', '', '', '80', '', NULL, '', '1', '1', 'true', '98', '50000', NULL, 'Paid by Cash, Hina Haroon', NULL),
(666, '292', '2022-05-25', 'PY-0080-2022', '', '', '', '', '', '', '80', '', NULL, '', '1', '1', 'true', '1', NULL, '50000', 'Paid to Munaf Siddique, Hina Haroon', NULL),
(667, '293', '2022-05-25', 'PY-0081-2022', '', '', '', '', '', '', '81', '', NULL, '', '1', '1', 'true', '497', '205880', NULL, 'Paid by Cash, Maersk (Paid to Sealink)', NULL),
(668, '293', '2022-05-25', 'PY-0081-2022', '', '', '', '', '', '', '81', '', NULL, '', '1', '1', 'true', '1', NULL, '205880', 'Paid to C # MRZ-SC-167-22[Tau/Soneri,Yp@400,10FCl,Sedat], Maersk (Paid to Sealink)', NULL),
(669, '294', '2022-05-25', 'PY-0082-2022', '', '', '', '', '', '', '82', '', NULL, '', '1', '1', 'true', '391', '23000', NULL, 'Paid by Cash, Paid Cash', NULL),
(670, '294', '2022-05-25', 'PY-0082-2022', '', '', '', '', '', '', '82', '', NULL, '', '1', '1', 'true', '1', NULL, '23000', 'Paid to AG Dall Mill, Paid Cash', NULL),
(671, '295', '2022-05-17', 'PO-0140-2022', '', '7', '20', '', '', '', '', '', NULL, '', '2', '', '', '478', '704620', NULL, 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas, 147 Bags, WT-7190, @98, Term 0-Days', NULL),
(672, '295', '2022-05-17', 'PO-0140-2022', '', '7', '20', '', '', '', '', '', NULL, '', '2', '', '', '455', NULL, '704620', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas, 147 Bags, WT-7190, @98, Term 0-Days', NULL),
(673, '296', '2022-05-17', 'SO-0387-2022', '', '', '', '', '3', '16', '', '', NULL, '', '2', '', '', '483', '719000', NULL, 'Sold to {{buyer}}, Yellow Peas, 147 Bags, Bulk, WT-7190, @100, Terms 0-Days', NULL),
(674, '296', '2022-05-17', 'SO-0387-2022', '', '', '', '', '3', '16', '', '', NULL, '', '2', '', '', '3', NULL, '56.031795511222', 'Sold to {{buyer}}, Yellow Peas, 147 Bags, Bulk, WT-7190, @100, Terms 0-Days', NULL),
(675, '296', '2022-05-17', 'SO-0387-2022', '', '', '', '', '3', '16', '', '', NULL, '', '2', '', '', '35', NULL, '504.286159601', 'Sold to {{buyer}}, Yellow Peas, 147 Bags, Bulk, WT-7190, @100, Terms 0-Days', NULL),
(676, '296', '2022-05-17', 'SO-0387-2022', '', '', '', '', '3', '16', '', '', NULL, '', '2', '', '', '478', NULL, '718439.68204489', 'Sold to {{buyer}}, Yellow Peas, 147 Bags, Bulk, WT-7190, @100, Terms 0-Days', NULL),
(677, '297', '2022-05-12', 'PO-0139-2022', '', '9', '21', '', '', '', '', '', NULL, '', '2', '', '', '475', '3154125', NULL, 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas, 660 Bags, WT-32350, @97.5, Term 0-Days', NULL),
(678, '297', '2022-05-12', 'PO-0139-2022', '', '9', '21', '', '', '', '', '', NULL, '', '2', '', '', '455', NULL, '3154125', 'Purchased from C #Marzuk-Matt-ST-432-22[Tau/Soneri,Yp@375,10FCl] Yellow Peas, 660 Bags, WT-32350, @97.5, Term 0-Days', NULL),
(679, '298', '2022-05-12', 'SO-0386-2022', '', '', '', '', '15', '17', '', '', NULL, '', '2', '', '', '159', '3137950', NULL, 'Sold to {{buyer}}, Yellow Peas, 660 Bags, Bulk, WT-32350, @97.5, Terms 0-Days', NULL),
(680, '298', '2022-05-12', 'SO-0386-2022', '', '', '', '', '15', '17', '', '', NULL, '', '2', '', '', '3', NULL, '250', 'Sold to {{buyer}}, Yellow Peas, 660 Bags, Bulk, WT-32350, @97.5, Terms 0-Days', NULL),
(681, '298', '2022-05-12', 'SO-0386-2022', '', '', '', '', '15', '17', '', '', NULL, '', '2', '', '', '482', NULL, '2250', 'Sold to {{buyer}}, Yellow Peas, 660 Bags, Bulk, WT-32350, @97.5, Terms 0-Days', NULL),
(682, '298', '2022-05-12', 'SO-0386-2022', '', '', '', '', '15', '17', '', '', NULL, '', '2', '', '', '475', NULL, '3135450', 'Sold to {{buyer}}, Yellow Peas, 660 Bags, Bulk, WT-32350, @97.5, Terms 0-Days', NULL),
(683, '299', '2022-05-10', 'SO-0379-2022', '', '', '', '', '10', '18', '', '', NULL, '', '2', '', '', '404', '6856760', NULL, 'Sold to HM Paracha Multan, Kabuli Chick Peas Bags, Bulk, WT-26680, @257, Terms 0-Days', NULL),
(684, '299', '2022-05-10', 'SO-0379-2022', '', '', '', '', '10', '18', '', '', NULL, '', '2', '', '', '3', NULL, '3428.38', 'Sold to HM Paracha Multan, Kabuli Chick Peas Bags, Bulk, WT-26680, @257, Terms 0-Days', NULL),
(685, '299', '2022-05-10', 'SO-0379-2022', '', '', '', '', '10', '18', '', '', NULL, '', '2', '', '', '2', NULL, '30855.42', 'Sold to HM Paracha Multan, Kabuli Chick Peas Bags, Bulk, WT-26680, @257, Terms 0-Days', NULL),
(686, '299', '2022-05-10', 'SO-0379-2022', '', '', '', '', '10', '18', '', '', NULL, '', '2', '', '', '484', NULL, '6822476.2', 'Sold to HM Paracha Multan, Kabuli Chick Peas Bags, Bulk, WT-26680, @257, Terms 0-Days', NULL),
(687, '300', '2022-05-09', 'SO-0385-2022', '', '', '', '', '13', '19', '', '', NULL, '', '2', '', '', '216', '166005', NULL, 'Sold to Ahmed Din Nimko Aligarh, Peanut, 8 Bags, 45KG, WT-390.6, @425, Terms 20-25-Days', NULL),
(688, '300', '2022-05-09', 'SO-0385-2022', '', '', '', '', '13', '19', '', '', NULL, '', '2', '', '', '3', NULL, '876.5', 'Sold to Ahmed Din Nimko Aligarh, Peanut, 8 Bags, 45KG, WT-390.6, @425, Terms 20-25-Days', NULL),
(689, '300', '2022-05-09', 'SO-0385-2022', '', '', '', '', '13', '19', '', '', NULL, '', '2', '', '', '172', NULL, '7888.5', 'Sold to Ahmed Din Nimko Aligarh, Peanut, 8 Bags, 45KG, WT-390.6, @425, Terms 20-25-Days', NULL),
(690, '300', '2022-05-09', 'SO-0385-2022', '', '', '', '', '13', '19', '', '', NULL, '', '2', '', '', '461', NULL, '157240', 'Sold to Ahmed Din Nimko Aligarh, Peanut, 8 Bags, 45KG, WT-390.6, @425, Terms 20-25-Days', NULL),
(691, '301', '2022-05-12', 'CH-0021-2022', '', '', '', '', '', '', '', '', NULL, '21', '1', '1', 'true', '353', '203000', NULL, 'Paid chq to', NULL),
(692, '301', '2022-05-12', 'CH-0021-2022', '', '', '', '', '', '', '', '', NULL, '21', '1', '1', 'true', '423', NULL, '203000', 'Rec chq from', NULL),
(693, '302', '2022-05-16', 'CH-0022-2022', '', '', '', '', '', '', '', '', NULL, '22', '1', '1', 'true', '59', '100000', NULL, 'Rec chq from Aslam Bawani (Yousuf Dall Mill Hyd),', NULL),
(694, '302', '2022-05-16', 'CH-0022-2022', '', '', '', '', '', '', '', '', NULL, '22', '1', '1', 'true', '423', NULL, '100000', 'Rec chq in Horizons/Meezan,', NULL),
(695, '303', '2022-05-17', 'CH-0023-2022', '', '', '', '', '', '', '', '', NULL, '23', '1', '1', 'true', '54', '100000', NULL, 'Rec chq from Aslam Bawani (Yousuf Dall Mill Hyd),', NULL),
(696, '303', '2022-05-17', 'CH-0023-2022', '', '', '', '', '', '', '', '', NULL, '23', '1', '1', 'true', '423', NULL, '100000', 'Rec chq in Horizons/MIB,', NULL),
(697, '304', '2022-05-12', 'SO-0384-2022', '', '', '', '', '14', '20', '', '', NULL, '', '2', '', '', '34', '6029100', NULL, 'Sold to Nafees Traders Local Purchase / Sale, Kabuli Chick Peas, 960 Bags, 25KG, WT-23925, @252, Terms 8-Days', NULL),
(698, '304', '2022-05-12', 'SO-0384-2022', '', '', '', '', '14', '20', '', '', NULL, '', '2', '', '', '3', NULL, '3014.55', 'Sold to Nafees Traders Local Purchase / Sale, Kabuli Chick Peas, 960 Bags, 25KG, WT-23925, @252, Terms 8-Days', NULL),
(699, '304', '2022-05-12', 'SO-0384-2022', '', '', '', '', '14', '20', '', '', NULL, '', '2', '', '', '2', NULL, '27130.95', 'Sold to Nafees Traders Local Purchase / Sale, Kabuli Chick Peas, 960 Bags, 25KG, WT-23925, @252, Terms 8-Days', NULL),
(700, '304', '2022-05-12', 'SO-0384-2022', '', '', '', '', '14', '20', '', '', NULL, '', '2', '', '', '477', NULL, '5998954.5', 'Sold to Nafees Traders Local Purchase / Sale, Kabuli Chick Peas, 960 Bags, 25KG, WT-23925, @252, Terms 8-Days', NULL),
(701, '305', '2022-05-18', 'PO-0151-2022', '', '20', '22', '', '', '', '', '', NULL, '', '2', '', '', '493', '7848000', NULL, 'Purchased from Royal Grain (Ashfaq) KHI Desi Chick Peas, 1440 Bags, WT-72000, @109, Term 0-Days', NULL),
(702, '305', '2022-05-18', 'PO-0151-2022', '', '20', '22', '', '', '', '', '', NULL, '', '2', '', '', '414', NULL, '7848000', 'Purchased from Royal Grain (Ashfaq) KHI Desi Chick Peas, 1440 Bags, WT-72000, @109, Term 0-Days', NULL),
(703, '306', '2022-05-18', 'SO-0397-2022', '', '', '', '', '18', '21', '', '', NULL, '', '2', '', '', '481', '8064000', NULL, 'Sold to {{buyer}}, Desi Chick Peas, 1440 Bags, 50KG, WT-72000, @112, Terms 0-Days', NULL),
(704, '306', '2022-05-18', 'SO-0397-2022', '', '', '', '', '18', '21', '', '', NULL, '', '2', '', '', '493', NULL, '8064000', 'Sold to {{buyer}}, Desi Chick Peas, 1440 Bags, 50KG, WT-72000, @112, Terms 0-Days', NULL),
(705, '307', '2022-05-20', 'SO-0395-2022', '', '', '', '', '17', '22', '', '', NULL, '', '2', '', '', '499', '4536950', NULL, 'Sold to Mustafa Bawany Dall Mill Hyd, Desi Chick Peas, 615 Bags, 50KG, WT-31075, @146, Terms 20-Days', NULL),
(706, '307', '2022-05-20', 'SO-0395-2022', '', '', '', '', '17', '22', '', '', NULL, '', '2', '', '', '3', NULL, '250', 'Sold to Mustafa Bawany Dall Mill Hyd, Desi Chick Peas, 615 Bags, 50KG, WT-31075, @146, Terms 20-Days', NULL),
(707, '307', '2022-05-20', 'SO-0395-2022', '', '', '', '', '17', '22', '', '', NULL, '', '2', '', '', '135', NULL, '2250', 'Sold to Mustafa Bawany Dall Mill Hyd, Desi Chick Peas, 615 Bags, 50KG, WT-31075, @146, Terms 20-Days', NULL),
(708, '307', '2022-05-20', 'SO-0395-2022', '', '', '', '', '17', '22', '', '', NULL, '', '2', '', '', '494', NULL, '4534450', 'Sold to Mustafa Bawany Dall Mill Hyd, Desi Chick Peas, 615 Bags, 50KG, WT-31075, @146, Terms 20-Days', NULL),
(709, '308', '2022-05-20', 'PO-0150-2022', '', '19', '23', '', '', '', '', '', NULL, '', '2', '', '', '494', '4415150', NULL, 'Purchased from {{seller}} Desi Chick Peas, 615 Bags, WT-31075, @142, Term 20-Days', NULL),
(710, '308', '2022-05-20', 'PO-0150-2022', '', '19', '23', '', '', '', '', '', NULL, '', '2', '', '', '3', NULL, '250', 'Purchased from {{seller}} Desi Chick Peas, 615 Bags, WT-31075, @142, Term 20-Days', NULL),
(711, '308', '2022-05-20', 'PO-0150-2022', '', '19', '23', '', '', '', '', '', NULL, '', '2', '', '', '220', NULL, '2250', 'Purchased from {{seller}}, Desi Chick Peas, 615 Bags, WT-31075, @142, Term 20-Days', NULL),
(712, '308', '2022-05-20', 'PO-0150-2022', '', '19', '23', '', '', '', '', '', NULL, '', '2', '', '', '', NULL, '4412650', 'Purchased from {{seller}} Desi Chick Peas, 615 Bags, WT-31075, @142, Term 20-Days', NULL),
(713, '309', '2022-03-16', 'PO-0084-2022', '', '25', '24', '', '', '', '', '', NULL, '', '1', '', '', '446', '23920', NULL, 'Purchased from Suspense Account Kidney Beans, 960 Bags, WT-23920, @1, Term 0-Days', NULL),
(714, '309', '2022-03-16', 'PO-0084-2022', '', '25', '24', '', '', '', '', '', NULL, '', '1', '', '', '302', NULL, '23920', 'Purchased from Suspense Account Kidney Beans, 960 Bags, WT-23920, @1, Term 0-Days', NULL),
(715, '310', '2022-05-06', 'GJ-0001-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '302', '23920', '', 'Trs to C # Husfam-391-22[Tau/Mee,RKB@605,2Fcl,30KG, Ref suspense Entry Reverse PO-84-22', 'suspense Entry Reverse PO-84-22'),
(716, '310', '2022-05-06', 'GJ-0001-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '446', '', '23920', 'Trs from Suspense Account, Ref suspense Entry Reverse PO-84-22', 'suspense Entry Reverse PO-84-22'),
(717, '311', '2022-05-13', 'SO-0391-2022', '', '', '', '', '19', '23', '', '', NULL, '', '1', '', '', '384', '961700', NULL, 'Sold to Basit Al-Rehman Traders Kohat, Kidney Beans, 270 Bags, 30KG, WT-8150, @118, Terms 0-Days', NULL),
(718, '311', '2022-05-13', 'SO-0391-2022', '', '', '', '', '19', '23', '', '', NULL, '', '1', '', '', '446', NULL, '961700', 'Sold to Basit Al-Rehman Traders Kohat, Kidney Beans, 270 Bags, 30KG, WT-8150, @118, Terms 0-Days', NULL),
(719, '312', '2022-03-22', 'PO-0096-2022', '', '26', '25', '', '', '', '', '', NULL, '', '2', '', '', '441', '20880', NULL, 'Purchased from Suspense Account Kidney Beans, 840 Bags, WT-20880, @1, Term 0-Days', NULL),
(720, '312', '2022-03-22', 'PO-0096-2022', '', '26', '25', '', '', '', '', '', NULL, '', '2', '', '', '302', NULL, '20880', 'Purchased from Suspense Account Kidney Beans, 840 Bags, WT-20880, @1, Term 0-Days', NULL),
(721, '313', '2022-05-06', 'GJ-0002-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '302', '20880', '', 'Trs to C # Resource-242-21[Hori/Mee,SRKB,@720,4Fcl,25KG, Ref Suspense Entry Reverse PO-96-22', 'Suspense Entry Reverse PO-96-22'),
(722, '313', '2022-05-06', 'GJ-0002-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '441', '', '20880', 'Trs from Suspense Account, Ref Suspense Entry Reverse PO-96-22', 'Suspense Entry Reverse PO-96-22'),
(723, '314', '2022-05-25', 'RE-0161-2022', '', '', '', '', '', '', '', '161', NULL, '', '1', '1', 'true', '45', '100000', NULL, 'Rec from Classic Broker,', NULL),
(724, '314', '2022-05-25', 'RE-0161-2022', '', '', '', '', '', '', '', '161', NULL, '', '1', '1', 'true', '38', NULL, '100000', 'Rec in Taufiq/JS,', NULL),
(725, '315', '2022-05-25', 'RE-0162-2022', '', '', '', '', '', '', '', '162', NULL, '', '1', '1', 'true', '46', '500000', NULL, 'Rec from Sadaf Traders HYD,', NULL),
(726, '315', '2022-05-25', 'RE-0162-2022', '', '', '', '', '', '', '', '162', NULL, '', '1', '1', 'true', '108', NULL, '500000', 'Rec in Taufiq/MCB,', NULL),
(727, '316', '2022-05-25', 'RE-0163-2022', '', '', '', '', '', '', '', '163', NULL, '', '1', '1', 'true', '385', '1000000', NULL, 'Rec from Sadaf Traders HYD,', NULL),
(728, '316', '2022-05-25', 'RE-0163-2022', '', '', '', '', '', '', '', '163', NULL, '', '1', '1', 'true', '108', NULL, '1000000', 'Rec in Taufiq/Alhabib,', NULL),
(729, '317', '2022-05-26', 'RE-0164-2022', '', '', '', '', '', '', '', '164', NULL, '', '1', '1', 'true', '59', '444640', NULL, 'Rec from MM Dall Mill KHI (Habib Bhai),', NULL),
(730, '317', '2022-05-26', 'RE-0164-2022', '', '', '', '', '', '', '', '164', NULL, '', '1', '1', 'true', '204', NULL, '444640', 'Rec in Horizons/Meezan,', NULL),
(731, '318', '2022-05-26', 'RE-0165-2022', '', '', '', '', '', '', '', '165', NULL, '', '1', '1', 'true', '59', '4000000', NULL, 'Rec from Mukhtiar Peshawar,', NULL),
(732, '318', '2022-05-26', 'RE-0165-2022', '', '', '', '', '', '', '', '165', NULL, '', '1', '1', 'true', '124', NULL, '4000000', 'Rec in Horizons/Meezan,', NULL),
(733, '319', '2022-05-27', 'RE-0166-2022', '', '', '', '', '', '', '', '166', NULL, '', '1', '1', 'true', '41', '100000', NULL, 'Rec from Classic Broker,', NULL),
(734, '319', '2022-05-27', 'RE-0166-2022', '', '', '', '', '', '', '', '166', NULL, '', '1', '1', 'true', '38', NULL, '100000', 'Rec in Taufiq/Meezan,', NULL),
(735, '320', '2022-05-27', 'RE-0167-2022', 'REP-0167-2022', '', '', '', '', '', '', '167', NULL, '', '1', '1', 'true', '321', '258922', NULL, 'Paid to Zulfiqar Larakana, , 21K Peanut Dana C/O Salam Jodia', NULL),
(736, '320', '2022-05-27', 'RE-0167-2022', 'REP-0167-2022', '', '', '', '', '', '', '167', NULL, '', '1', '1', 'true', '377', NULL, '258922', 'Rec in sharik Jodia Bazar, , 21K Peanut Dana C/O Salam Jodia', NULL),
(737, '321', '2022-05-27', 'RE-0168-2022', '', '', '', '', '', '', '', '168', NULL, '', '1', '1', 'true', '1', '30000', NULL, 'Rec from Anwer Bhai Ali Garh,', NULL),
(738, '321', '2022-05-27', 'RE-0168-2022', '', '', '', '', '', '', '', '168', NULL, '', '1', '1', 'true', '207', NULL, '30000', 'Rec Cash,', NULL),
(739, '322', '2022-05-27', 'RE-0169-2022', '', '', '', '', '', '', '', '169', NULL, '', '1', '1', 'true', '1', '5000', NULL, 'Rec from Akhtar New KHI,', NULL),
(740, '322', '2022-05-27', 'RE-0169-2022', '', '', '', '', '', '', '', '169', NULL, '', '1', '1', 'true', '356', NULL, '5000', 'Rec Cash,', NULL),
(743, '324', '2022-05-25', 'PY-0084-2022', '', '', '', '', '', '', '84', '', NULL, '', '1', '1', 'true', '502', '2493200', NULL, 'Paid by Horizons/Meezan, Ref , Green Pak 200000, Green Pak 2293200', NULL),
(744, '324', '2022-05-25', 'PY-0084-2022', '', '', '', '', '', '', '84', '', NULL, '', '1', '1', 'true', '59', NULL, '2493200', 'Paid to C # MRZ-SC-DCP-168-22[Horizons/mee,DCP@530,5FCL], Ref , Green Pak 200000, Green Pak 2293200', NULL),
(745, '323', '2022-05-25', 'PY-0083-2022', '', '', '', '', '', '', '83', '', NULL, '', '1', '1', 'true', '502', '1241119', NULL, 'Paid by Horizons/Meezan, Ref , COC ETO 436924, PICT 655795, Green Pak 148400', NULL),
(746, '323', '2022-05-25', 'PY-0083-2022', '', '', '', '', '', '', '83', '', NULL, '', '1', '1', 'true', '59', NULL, '1241119', 'Paid to C # MRZ-SC-DCP-168-22[Horizons/mee,DCP@530,5FCL], Ref , COC ETO 436924, PICT 655795, Green Pak 148400', NULL),
(747, '325', '2022-03-18', 'PO-0093-2022', '', '27', '26', '', '', '', '', '', NULL, '', '1', '', '', '432', '190', NULL, 'Purchased from Suspense Account Date Bags, WT-190, @1, Term 0-Days', NULL),
(748, '325', '2022-03-18', 'PO-0093-2022', '', '27', '26', '', '', '', '', '', NULL, '', '1', '', '', '302', NULL, '190', 'Purchased from Suspense Account Date Bags, WT-190, @1, Term 0-Days', NULL),
(749, '326', '2022-05-06', 'GJ-0003-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '41', '2800000', '', 'Trs to Taufiq/Alhabib, Ref Trs RTGS', 'Trs RTGS'),
(750, '326', '2022-05-06', 'GJ-0003-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '385', '', '2800000', 'Trs from Taufiq/Meezan, Ref Trs RTGS', 'Trs RTGS'),
(751, '327', '2022-05-06', 'GJ-0004-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '41', '4400000', '', 'Trs to Taufiq/Alhabib,Nafees Traders Local Purchase / Sale,Mol Enterprises, Ref Trs RTGS', 'Trs RTGS'),
(752, '327', '2022-05-06', 'GJ-0004-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '385', '', '4400000', 'Trs from Taufiq/Meezan,Claim A/C ,Nafees Traders Local Purchase / Sale, Ref Trs RTGS', 'Trs RTGS'),
(753, '327', '2022-05-06', 'GJ-0004-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '132', '750000', '', 'Trs to Taufiq/Alhabib,Nafees Traders Local Purchase / Sale,Mol Enterprises, Ref C # UG/05/2021 1FCL $ 788', 'C # UG/05/2021 1FCL $ 788'),
(754, '327', '2022-05-06', 'GJ-0004-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '34', '', '750000', 'Trs from Taufiq/Meezan,Claim A/C ,Nafees Traders Local Purchase / Sale, Ref C # UG/05/2021 1FCL $ 788', 'C # UG/05/2021 1FCL $ 788'),
(755, '327', '2022-05-06', 'GJ-0004-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '34', '750000', '', 'Trs to Taufiq/Alhabib,Nafees Traders Local Purchase / Sale,Mol Enterprises, Ref Hawala NTR to Mol Enterprise', 'Hawala NTR to Mol Enterprise'),
(756, '327', '2022-05-06', 'GJ-0004-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '167', '', '750000', 'Trs from Taufiq/Meezan,Claim A/C ,Nafees Traders Local Purchase / Sale, Ref Hawala NTR to Mol Enterprise', 'Hawala NTR to Mol Enterprise'),
(757, '328', '2022-05-17', 'SO-0396-2022', '', '', '', '', '24', '24', '', '', NULL, '', '1', '', '', '207', '21969', NULL, 'Sold to Anwer Bhai Ali Garh, Date, 10 Bags, Bulk, WT-70.3, @312.5, Terms 10-Days', NULL),
(758, '328', '2022-05-17', 'SO-0396-2022', '', '', '', '', '24', '24', '', '', NULL, '', '1', '', '', '432', NULL, '21969', 'Sold to Anwer Bhai Ali Garh, Date, 10 Bags, Bulk, WT-70.3, @312.5, Terms 10-Days', NULL),
(759, '329', '2022-05-06', 'GJ-0005-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '491', '28187518.45', '', 'Trs to Taufiq/Meezan,Taufiq/Meezan,Market Committee, Ref Doc $ 151099 @ 186.55 W-128050 @ 1180', 'Doc  $ 151099 @ 186.55 W-128050 @ 1180 '),
(760, '329', '2022-05-06', 'GJ-0005-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '41', '', '28187518.45', 'Trs from C # ISC-PK-44-42A-22[Tau/Mee,KCP,Canada@1180,5FCL],C # ISC-PK-44-42A-22[Tau/Mee,KCP,Canada@1180,5FCL],C # ISC-PK-44-42A-22[Tau/Mee,KCP,Canada@1180,5FCL], Ref Doc $ 151099 @ 186.55 W-128050 @ 1180', 'Doc  $ 151099 @ 186.55 W-128050 @ 1180 '),
(761, '329', '2022-05-06', 'GJ-0005-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '491', '2057', '', 'Trs to Taufiq/Meezan,Taufiq/Meezan,Market Committee, Ref Bank Charges', 'Bank Charges '),
(762, '329', '2022-05-06', 'GJ-0005-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '41', '', '2057', 'Trs from C # ISC-PK-44-42A-22[Tau/Mee,KCP,Canada@1180,5FCL],C # ISC-PK-44-42A-22[Tau/Mee,KCP,Canada@1180,5FCL],C # ISC-PK-44-42A-22[Tau/Mee,KCP,Canada@1180,5FCL], Ref Bank Charges', 'Bank Charges '),
(763, '329', '2022-05-06', 'GJ-0005-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '491', '2561', '', 'Trs to Taufiq/Meezan,Taufiq/Meezan,Market Committee, Ref Market Comm W- 128.050 MT A/C Agar international', 'Market Comm W- 128.050  MT A/C Agar international '),
(764, '329', '2022-05-06', 'GJ-0005-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '198', '', '2561', 'Trs from C # ISC-PK-44-42A-22[Tau/Mee,KCP,Canada@1180,5FCL],C # ISC-PK-44-42A-22[Tau/Mee,KCP,Canada@1180,5FCL],C # ISC-PK-44-42A-22[Tau/Mee,KCP,Canada@1180,5FCL], Ref Market Comm W- 128.050 MT A/C Agar international', 'Market Comm W- 128.050  MT A/C Agar international '),
(765, '330', '2022-05-06', 'GJ-0006-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '491', '8456', '', 'Trs to WWF Account, Ref A/C Agar International', 'A/C Agar International'),
(766, '330', '2022-05-06', 'GJ-0006-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '274', '', '8456', 'Trs from C # ISC-PK-44-42A-22[Tau/Mee,KCP,Canada@1180,5FCL], Ref A/C Agar International', 'A/C Agar International'),
(767, '331', '2022-05-06', 'GJ-0007-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '491', '13869', '', 'Trs to Meezan Bank Commission A/c, Ref Adjustment A/C Agar International', 'Adjustment A/C Agar International'),
(768, '331', '2022-05-06', 'GJ-0007-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '279', '', '13869', 'Trs from C # ISC-PK-44-42A-22[Tau/Mee,KCP,Canada@1180,5FCL], Ref Adjustment A/C Agar International', 'Adjustment A/C Agar International'),
(769, '332', '2022-05-06', 'GJ-0008-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '491', '2500', '', 'Trs to Sukri, Ref Import Charges A/C Agar International', 'Import Charges A/C Agar International '),
(770, '332', '2022-05-06', 'GJ-0008-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '3', '', '2500', 'Trs from C # ISC-PK-44-42A-22[Tau/Mee,KCP,Canada@1180,5FCL], Ref Import Charges A/C Agar International', 'Import Charges A/C Agar International '),
(771, '333', '2022-05-21', 'PO-0153-2022', '', '22', '27', '', '', '', '', '', NULL, '', '2', '', '', '496', '3489390', NULL, 'Purchased from FM Traders Desi Chick Peas, 473 Bags, WT-24660, @141.5, Term 0-Days', NULL),
(772, '333', '2022-05-21', 'PO-0153-2022', '', '22', '27', '', '', '', '', '', NULL, '', '2', '', '', '364', NULL, '3489390', 'Purchased from FM Traders Desi Chick Peas, 473 Bags, WT-24660, @141.5, Term 0-Days', NULL),
(773, '334', '2022-05-21', 'SO-0401-2022', '', '', '', '', '23', '25', '', '', NULL, '', '2', '', '', '489', '3551040', NULL, 'Sold to {{buyer}}, Desi Chick Peas, 473 Bags, 50KG, WT-24660, @144, Terms 0-Days', NULL),
(774, '334', '2022-05-21', 'SO-0401-2022', '', '', '', '', '23', '25', '', '', NULL, '', '2', '', '', '496', NULL, '3551040', 'Sold to {{buyer}}, Desi Chick Peas, 473 Bags, 50KG, WT-24660, @144, Terms 0-Days', NULL),
(775, '335', '2022-05-09', 'GJ-0009-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '484', '27681806.23', '', 'Trs to Taufiq/Meezan, Ref Doc $ 147204.50 @ 188.05 W-135050 @ 1090', 'Doc $ 147204.50 @ 188.05 W-135050 @ 1090'),
(776, '335', '2022-05-09', 'GJ-0009-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '41', '', '27681806.23', 'Trs from C # NCA-ISC-PK-44-43A-22[Tau/Mee,KCP@1090,5FCL], Ref Doc $ 147204.50 @ 188.05 W-135050 @ 1090', 'Doc $ 147204.50 @ 188.05 W-135050 @ 1090'),
(777, '336', '2022-05-09', 'GJ-0010-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '484', '2057', '', 'Trs to Taufiq/Meezan, Ref Bank Charges', 'Bank Charges'),
(778, '336', '2022-05-09', 'GJ-0010-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '41', '', '2057', 'Trs from C # NCA-ISC-PK-44-43A-22[Tau/Mee,KCP@1090,5FCL], Ref Bank Charges', 'Bank Charges'),
(779, '337', '2022-05-24', 'PO-0154-2022', '', '23', '28', '', '', '', '', '', NULL, '', '1', '', '', '376', '496875', NULL, 'Purchased from Anwer Bhai Ali Garh Date, 250 Bags, WT-2650, @187.5, Term 10-12-Days', NULL),
(780, '337', '2022-05-24', 'PO-0154-2022', '', '23', '28', '', '', '', '', '', NULL, '', '1', '', '', '207', NULL, '496875', 'Purchased from Anwer Bhai Ali Garh Date, 250 Bags, WT-2650, @187.5, Term 10-12-Days', NULL),
(781, '338', '2022-05-24', 'SO-0403-2022', '', '', '', '', '26', '26', '', '', NULL, '', '1', '', '', '377', '495550', NULL, 'Sold to {{buyer}}, Date, 250 Bags, Bulk, WT-2650, @187.5, Terms 10-12-Days', NULL),
(782, '338', '2022-05-24', 'SO-0403-2022', '', '', '', '', '26', '26', '', '', NULL, '', '1', '', '', '376', NULL, '495550', 'Sold to {{buyer}}, Date, 250 Bags, Bulk, WT-2650, @187.5, Terms 10-12-Days', NULL),
(783, '339', '2022-05-21', 'SO-0398-2022', '', '', '', '', '20', '27', '', '', NULL, '', '2', '', '', '500', '1819170', NULL, 'Sold to Usman Traders FSD, Kidney Beans, 480 Bags, 25KG, WT-11890, @153, Terms 0-Days', NULL),
(784, '339', '2022-05-21', 'SO-0398-2022', '', '', '', '', '20', '27', '', '', NULL, '', '2', '', '', '3', NULL, '909.585', 'Sold to Usman Traders FSD, Kidney Beans, 480 Bags, 25KG, WT-11890, @153, Terms 0-Days', NULL),
(785, '339', '2022-05-21', 'SO-0398-2022', '', '', '', '', '20', '27', '', '', NULL, '', '2', '', '', '428', NULL, '8186.265', 'Sold to Usman Traders FSD, Kidney Beans, 480 Bags, 25KG, WT-11890, @153, Terms 0-Days', NULL),
(786, '339', '2022-05-21', 'SO-0398-2022', '', '', '', '', '20', '27', '', '', NULL, '', '2', '', '', '441', NULL, '1810074.15', 'Sold to Usman Traders FSD, Kidney Beans, 480 Bags, 25KG, WT-11890, @153, Terms 0-Days', NULL),
(787, '340', '2022-05-25', 'SO-0409-2022', '', '', '', '', '32', '28', '', '', NULL, '', '1', '', '', '501', '141600', NULL, 'Sold to Latif Food C/O Habib Bhai, Kidney Beans, 40 Bags, 30KG, WT-1180, @120, Terms 0-Days', NULL),
(788, '340', '2022-05-25', 'SO-0409-2022', '', '', '', '', '32', '28', '', '', NULL, '', '1', '', '', '446', NULL, '141600', 'Sold to Latif Food C/O Habib Bhai, Kidney Beans, 40 Bags, 30KG, WT-1180, @120, Terms 0-Days', NULL),
(793, '341', '2022-06-03', 'PO-0094-2022', '', '28', '29', '', '', '', '', '', NULL, '', '1', '', '', '191', '142312.5', NULL, 'Purchased from Hassan Traders Peanut, 450 Bags, WT-11500, @12, Term 0-Days', NULL),
(794, '341', '2022-06-03', 'PO-0094-2022', '', '28', '29', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '431.25', 'Purchased from Hassan Traders Peanut, 450 Bags, WT-11500, @12, Term 0-Days', NULL),
(795, '341', '2022-06-03', 'PO-0094-2022', '', '28', '29', '', '', '', '', '', NULL, '', '1', '', '', '37', NULL, '3881.25', 'Purchased from Hassan Traders, Peanut, 450 Bags, WT-11500, @12, Term 0-Days', NULL),
(796, '341', '2022-06-03', 'PO-0094-2022', '', '28', '29', '', '', '', '', '', NULL, '', '1', '', '', '74', NULL, '138000', 'Purchased from Hassan Traders Peanut, 450 Bags, WT-11500, @12, Term 0-Days', NULL),
(797, '342', '2022-06-03', 'PO-0094-2022', '', '28', '29', '', '', '', '', '', NULL, '', '1', '', '', '191', '187.5', NULL, 'Purchased from Hassan Traders Peanut, 450 Bags, WT-11500, @12, Term 0-Days', NULL),
(798, '342', '2022-06-03', 'PO-0094-2022', '', '28', '29', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '18.75', 'Purchased from Hassan Traders Peanut, 450 Bags, WT-11500, @12, Term 0-Days', NULL),
(799, '342', '2022-06-03', 'PO-0094-2022', '', '28', '29', '', '', '', '', '', NULL, '', '1', '', '', '37', NULL, '168.75', 'Purchased from Hassan Traders, Peanut, 450 Bags, WT-11500, @12, Term 0-Days', NULL),
(800, '343', '2022-06-03', 'PO-0095-2022', '', '29', '30', '', '', '', '', '', NULL, '', '1', '', '', '191', '652500', NULL, 'Purchased from Saleem Keval Kidney Beans, 45 Bags, WT-12000, @54, Term 0-Days', NULL),
(801, '343', '2022-06-03', 'PO-0095-2022', '', '29', '30', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '450', 'Purchased from Saleem Keval Kidney Beans, 45 Bags, WT-12000, @54, Term 0-Days', NULL),
(802, '343', '2022-06-03', 'PO-0095-2022', '', '29', '30', '', '', '', '', '', NULL, '', '1', '', '', '2', NULL, '4050', 'Purchased from Saleem Keval, Kidney Beans, 45 Bags, WT-12000, @54, Term 0-Days', NULL),
(803, '343', '2022-06-03', 'PO-0095-2022', '', '29', '30', '', '', '', '', '', NULL, '', '1', '', '', '136', NULL, '648000', 'Purchased from Saleem Keval Kidney Beans, 45 Bags, WT-12000, @54, Term 0-Days', NULL),
(804, '344', '2022-06-03', 'PO-0097-2022', '', '30', '31', '', '', '', '', '', NULL, '', '1', '', '', '188', '412500', NULL, 'Purchased from Hassan Traders Kidney Beans, 45 Bags, WT-12000, @34, Term 0-Days', NULL),
(805, '344', '2022-06-03', 'PO-0097-2022', '', '30', '31', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '450', 'Purchased from Hassan Traders Kidney Beans, 45 Bags, WT-12000, @34, Term 0-Days', NULL),
(806, '344', '2022-06-03', 'PO-0097-2022', '', '30', '31', '', '', '', '', '', NULL, '', '1', '', '', '465', NULL, '4050', 'Purchased from Hassan Traders, Kidney Beans, 45 Bags, WT-12000, @34, Term 0-Days', NULL),
(807, '344', '2022-06-03', 'PO-0097-2022', '', '30', '31', '', '', '', '', '', NULL, '', '1', '', '', '74', NULL, '408000', 'Purchased from Hassan Traders Kidney Beans, 45 Bags, WT-12000, @34, Term 0-Days', NULL),
(816, '346', '2022-06-03', 'PO-0155-2022', '', '24', '33', '', '', '', '', '', NULL, '', '1', '', '', '498', '13253250', NULL, 'Purchased from C # MRZ-SC-167-22[Tau/Soneri,Yp@400,10FCl,Sedat] Yellow Peas, 4560 Bags, WT-123000, @107.75, Term 0-Days', NULL),
(817, '346', '2022-06-03', 'PO-0155-2022', '', '24', '33', '', '', '', '', '', NULL, '', '1', '', '', '497', NULL, '13253250', 'Purchased from C # MRZ-SC-167-22[Tau/Soneri,Yp@400,10FCl,Sedat] Yellow Peas, 4560 Bags, WT-123000, @107.75, Term 0-Days', NULL),
(826, '347', '2022-06-03', 'SO-0410-2022', '', '', '', '', '33', '29', '', '', NULL, '', '1', '', '', '6', '540000', NULL, 'Sold to Muhammadi Rice, Yellow Peas, 50 Bags, 30KG, WT-12000, @45, Terms 0-Days', NULL),
(827, '347', '2022-06-03', 'SO-0410-2022', '', '', '', '', '33', '29', '', '', NULL, '', '1', '', '', '3', NULL, '450', 'Sold to Muhammadi Rice, Yellow Peas, 50 Bags, 30KG, WT-12000, @45, Terms 0-Days', NULL),
(828, '347', '2022-06-03', 'SO-0410-2022', '', '', '', '', '33', '29', '', '', NULL, '', '1', '', '', '38', NULL, '4050', 'Sold to Muhammadi Rice, Yellow Peas, 50 Bags, 30KG, WT-12000, @45, Terms 0-Days', NULL),
(829, '347', '2022-06-03', 'SO-0410-2022', '', '', '', '', '33', '29', '', '', NULL, '', '1', '', '', '498', NULL, '535500', 'Sold to Muhammadi Rice, Yellow Peas, 50 Bags, 30KG, WT-12000, @45, Terms 0-Days', NULL),
(842, '345', '2022-06-03', 'PO-0098-2022', '', '31', '32', '', '', '', '', '', NULL, '', '1', '', '', '188', '408000', NULL, 'Purchased from Marzuk Agri Kidney Beans, 7896 Bags, WT-12000, @34, Term 0-Days', NULL),
(843, '345', '2022-06-03', 'PO-0098-2022', '', '31', '32', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '450', 'Purchased from Marzuk Agri Kidney Beans, 7896 Bags, WT-12000, @34, Term 0-Days', NULL),
(844, '345', '2022-06-03', 'PO-0098-2022', '', '31', '32', '', '', '', '', '', NULL, '', '1', '', '', '2', NULL, '4050', 'Purchased from Marzuk Agri, Kidney Beans, 7896 Bags, WT-12000, @34, Term 0-Days', NULL),
(845, '345', '2022-06-03', 'PO-0098-2022', '', '31', '32', '', '', '', '', '', NULL, '', '1', '', '', '133', NULL, '403500', 'Purchased from Marzuk Agri Kidney Beans, 7896 Bags, WT-12000, @34, Term 0-Days', NULL),
(846, '348', '2022-06-03', 'SO-0411-2022', '', '', '', '', '34', '30', '', '', NULL, '', '1', '', '', '6', '535500', NULL, 'Sold to Muhammadi Rice, Yellow Peas, 50 Bags, 30KG, WT-12000, @45, Terms 0-Days', NULL),
(847, '348', '2022-06-03', 'SO-0411-2022', '', '', '', '', '34', '30', '', '', NULL, '', '1', '', '', '3', NULL, '450', 'Sold to Muhammadi Rice, Yellow Peas, 50 Bags, 30KG, WT-12000, @45, Terms 0-Days', NULL),
(848, '348', '2022-06-03', 'SO-0411-2022', '', '', '', '', '34', '30', '', '', NULL, '', '1', '', '', '2', NULL, '4050', 'Sold to Muhammadi Rice, Yellow Peas, 50 Bags, 30KG, WT-12000, @45, Terms 0-Days', NULL),
(849, '348', '2022-06-03', 'SO-0411-2022', '', '', '', '', '34', '30', '', '', NULL, '', '1', '', '', '498', NULL, '531000', 'Sold to Muhammadi Rice, Yellow Peas, 50 Bags, 30KG, WT-12000, @45, Terms 0-Days', NULL),
(850, '349', '2022-06-04', 'SO-0412-2022', '', '', '', '', '35', '31', '', '', NULL, '', '2', '', '', '6', '517069', NULL, 'Sold to Muhammadi Rice, Kabuli Chick Peas, 450 Bags, 50KG, WT-11500, @45, Terms 3-Days', NULL),
(851, '349', '2022-06-04', 'SO-0412-2022', '', '', '', '', '35', '31', '', '', NULL, '', '2', '', '', '3', NULL, '431.25', 'Sold to Muhammadi Rice, Kabuli Chick Peas, 450 Bags, 50KG, WT-11500, @45, Terms 3-Days', NULL),
(852, '349', '2022-06-04', 'SO-0412-2022', '', '', '', '', '35', '31', '', '', NULL, '', '2', '', '', '35', NULL, '3881.25', 'Sold to Muhammadi Rice, Kabuli Chick Peas, 450 Bags, 50KG, WT-11500, @45, Terms 3-Days', NULL),
(853, '349', '2022-06-04', 'SO-0412-2022', '', '', '', '', '35', '31', '', '', NULL, '', '2', '', '', '484', NULL, '512756.5', 'Sold to Muhammadi Rice, Kabuli Chick Peas, 450 Bags, 50KG, WT-11500, @45, Terms 3-Days', NULL),
(863, '353', '2022-06-04', 'SO-0412-2022', '', '', '', '', '35', '31', '', '', NULL, '', '2', '', '', '6', '187.5', NULL, 'Sold to Muhammadi Rice, Kabuli Chick Peas, 450 Bags, 50KG, WT-11500, @45, Terms 3-Days', NULL),
(864, '353', '2022-06-04', 'SO-0412-2022', '', '', '', '', '35', '31', '', '', NULL, '', '2', '', '', '3', NULL, '18.75', 'Sold to Muhammadi Rice, Kabuli Chick Peas, 450 Bags, 50KG, WT-11500, @45, Terms 3-Days', NULL),
(865, '353', '2022-06-04', 'SO-0412-2022', '', '', '', '', '35', '31', '', '', NULL, '', '2', '', '', '35', NULL, '168.75', 'Sold to Muhammadi Rice, Kabuli Chick Peas, 450 Bags, 50KG, WT-11500, @45, Terms 3-Days', NULL),
(866, '354', '2022-05-09', 'PO-0132-2022', '', '2', '3', '', '', '', '', '', NULL, '', '2', '', '', '474', '24.814814814815', NULL, 'Purchased from Saleem Tasbi Kabuli Chick Peas, {{no_of_bags}} Bags, WT-26820, @253, Term 0-Days', NULL),
(867, '354', '2022-05-09', 'PO-0132-2022', '', '2', '3', '', '', '', '', '', NULL, '', '2', '', '', '3', NULL, '2.4814814814815', 'Purchased from Saleem Tasbi Kabuli Chick Peas, {{no_of_bags}} Bags, WT-26820, @253, Term 0-Days', NULL),
(868, '354', '2022-05-09', 'PO-0132-2022', '', '2', '3', '', '', '', '', '', NULL, '', '2', '', '', '2', NULL, '22.333333333334', 'Purchased from Saleem Tasbi, Kabuli Chick Peas, {{no_of_bags}} Bags, WT-26820, @253, Term 0-Days', NULL),
(869, '355', '2022-06-05', 'PO-0099-2022', '', '32', '34', '', '', '', '', '', NULL, '', '1', '', '', '31', '141881.5', NULL, 'Purchased from Hassan Traders Pop Corn, 120 Bags, WT-11500, @12, Term 0-Days', NULL),
(870, '355', '2022-06-05', 'PO-0099-2022', '', '32', '34', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '431.25', 'Purchased from Hassan Traders Pop Corn, 120 Bags, WT-11500, @12, Term 0-Days', NULL),
(871, '355', '2022-06-05', 'PO-0099-2022', '', '32', '34', '', '', '', '', '', NULL, '', '1', '', '', '38', NULL, '3881.25', 'Purchased from Hassan Traders, Pop Corn, 120 Bags, WT-11500, @12, Term 0-Days', NULL),
(872, '355', '2022-06-05', 'PO-0099-2022', '', '32', '34', '', '', '', '', '', NULL, '', '1', '', '', '74', NULL, '137569', 'Purchased from Hassan Traders Pop Corn, 120 Bags, WT-11500, @12, Term 0-Days', NULL);
INSERT INTO `bi_gj_entries` (`id`, `gj_ref_id`, `gj_date`, `gj_ref_no`, `gj_cross_ref_no`, `po_ref_id`, `por_ref_id`, `so_ref_no`, `so_ref_id`, `sor_ref_id`, `py_ref_id`, `re_ref_id`, `ex_ref_id`, `ch_ref_id`, `company_ref_id`, `branch_ref_id`, `is_default_company`, `account_ref_id`, `debit`, `credit`, `description`, `remarks`) VALUES
(873, '356', '2022-06-05', 'PO-0100-2022', '', '33', '35', '', '', '', '', '', NULL, '', '1', '', '', '31', '138000.25', NULL, 'Purchased from Hassan Traders Pop Corn, 120 Bags, WT-11500, @12, Term 0-Days', NULL),
(874, '356', '2022-06-05', 'PO-0100-2022', '', '33', '35', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '431.25', 'Purchased from Hassan Traders Pop Corn, 120 Bags, WT-11500, @12, Term 0-Days', NULL),
(875, '356', '2022-06-05', 'PO-0100-2022', '', '33', '35', '', '', '', '', '', NULL, '', '1', '', '', '2', NULL, '3881.25', 'Purchased from Hassan Traders, Pop Corn, 120 Bags, WT-11500, @12, Term 0-Days', NULL),
(876, '356', '2022-06-05', 'PO-0100-2022', '', '33', '35', '', '', '', '', '', NULL, '', '1', '', '', '74', NULL, '133687.75', 'Purchased from Hassan Traders Pop Corn, 120 Bags, WT-11500, @12, Term 0-Days', NULL),
(877, '357', '2022-06-05', 'PO-0099-2022', '', '32', '34', '', '', '', '', '', NULL, '', '1', '', '', '31', '187.5', NULL, 'Purchased from Hassan Traders Pop Corn, 120 Bags, WT-11500, @12, Term 0-Days', NULL),
(878, '357', '2022-06-05', 'PO-0099-2022', '', '32', '34', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '18.75', 'Purchased from Hassan Traders Pop Corn, 120 Bags, WT-11500, @12, Term 0-Days', NULL),
(879, '357', '2022-06-05', 'PO-0099-2022', '', '32', '34', '', '', '', '', '', NULL, '', '1', '', '', '38', NULL, '168.75', 'Purchased from Hassan Traders, Pop Corn, 120 Bags, WT-11500, @12, Term 0-Days', NULL),
(880, '358', '2022-06-05', 'PO-0100-2022', '', '33', '35', '', '', '', '', '', NULL, '', '1', '', '', '31', '187.5', NULL, 'Purchased from Hassan Traders Pop Corn, 120 Bags, WT-11500, @12, Term 0-Days', NULL),
(881, '358', '2022-06-05', 'PO-0100-2022', '', '33', '35', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '18.75', 'Purchased from Hassan Traders Pop Corn, 120 Bags, WT-11500, @12, Term 0-Days', NULL),
(882, '358', '2022-06-05', 'PO-0100-2022', '', '33', '35', '', '', '', '', '', NULL, '', '1', '', '', '2', NULL, '168.75', 'Purchased from Hassan Traders, Pop Corn, 120 Bags, WT-11500, @12, Term 0-Days', NULL),
(883, '359', '2022-06-05', 'PO-0101-2022', '', '34', '36', '', '', '', '', '', NULL, '', '1', '', '', '191', '144000', NULL, 'Purchased from Hassan Traders Pop Corn, 120 Bags, WT-12000, @12, Term 0-Days', NULL),
(884, '359', '2022-06-05', 'PO-0101-2022', '', '34', '36', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '450', 'Purchased from Hassan Traders Pop Corn, 120 Bags, WT-12000, @12, Term 0-Days', NULL),
(885, '359', '2022-06-05', 'PO-0101-2022', '', '34', '36', '', '', '', '', '', NULL, '', '1', '', '', '2', NULL, '4050', 'Purchased from Hassan Traders, Pop Corn, 120 Bags, WT-12000, @12, Term 0-Days', NULL),
(886, '359', '2022-06-05', 'PO-0101-2022', '', '34', '36', '', '', '', '', '', NULL, '', '1', '', '', '74', NULL, '139500', 'Purchased from Hassan Traders Pop Corn, 120 Bags, WT-12000, @12, Term 0-Days', NULL),
(887, '360', '2022-06-05', 'PO-0102-2022', '', '35', '37', '', '', '', '', '', NULL, '', '1', '', '', '191', '138000.25', NULL, 'Purchased from Hassan Traders Pop Corn, 120 Bags, WT-11500, @12, Term 0-Days', NULL),
(888, '360', '2022-06-05', 'PO-0102-2022', '', '35', '37', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '431.25', 'Purchased from Hassan Traders Pop Corn, 120 Bags, WT-11500, @12, Term 0-Days', NULL),
(889, '360', '2022-06-05', 'PO-0102-2022', '', '35', '37', '', '', '', '', '', NULL, '', '1', '', '', '2', NULL, '3881.25', 'Purchased from Hassan Traders, Pop Corn, 120 Bags, WT-11500, @12, Term 0-Days', NULL),
(890, '360', '2022-06-05', 'PO-0102-2022', '', '35', '37', '', '', '', '', '', NULL, '', '1', '', '', '74', NULL, '133687.75', 'Purchased from Hassan Traders Pop Corn, 120 Bags, WT-11500, @12, Term 0-Days', NULL),
(891, '361', '2022-06-07', 'GJ-0011-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '498', '4500', '', 'Trs to C # MRZ-SC-167-22[Tau/Soneri,Yp@400,10FCl,Sedat], Ref erw qer qwer qwer qwer', 'erw qer qwer qwer qwer'),
(892, '361', '2022-06-07', 'GJ-0011-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '497', '1000', '', 'Trs to C # MRZ-SC-167-22[Tau/Soneri,Yp@400,10FCl,Sedat], Ref erw qer qwer qwer qwer', 'erw qer qwer qwer qwer'),
(893, '361', '2022-06-07', 'GJ-0011-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '499', '500', '', 'Trs to C # MRZ-SC-167-22[Tau/Soneri,Yp@400,10FCl,Sedat], Ref erw qer qwer qwer qwer', 'erw qer qwer qwer qwer'),
(894, '361', '2022-06-07', 'GJ-0011-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '497', '', '6000', 'Trs from Deal-09-22, Yellow Peas 5FCL Self,C # MRZ-SC-167-22[Tau/Soneri,Yp@400,10FCl,Sedat],Mustafa Bawany Dall Mill Hyd, Ref erw qer qwer qwer qwer', 'erw qer qwer qwer qwer'),
(895, '362', '2022-06-07', 'GJ-0012-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '501', '6000', '', 'Trs to C # MRZ-SC-167-22[Tau/Soneri,Yp@400,10FCl,Sedat], Ref sdfasdf', 'sdfasdf'),
(896, '362', '2022-06-07', 'GJ-0012-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '499', '5000', '', 'Trs to C # MRZ-SC-167-22[Tau/Soneri,Yp@400,10FCl,Sedat], Ref sdfasdf', 'sdfasdf'),
(897, '362', '2022-06-07', 'GJ-0012-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '497', '', '11000', 'Trs from Latif Food C/O Habib Bhai,Mustafa Bawany Dall Mill Hyd, Ref sdfasdf', 'sdfasdf'),
(898, '363', '2022-06-07', 'GJ-0013-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '498', '5000', '', 'Trs to Deal-42-21 Desi Australia 25MT Self,C # NCA-ISC-PK44-43B-22[Tau/Mee,KCP@1090,5FCL], Ref asd asf asdf', 'asd asf asdf'),
(899, '363', '2022-06-07', 'GJ-0013-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '498', '3000', '', 'Trs to Deal-42-21 Desi Australia 25MT Self,C # NCA-ISC-PK44-43B-22[Tau/Mee,KCP@1090,5FCL], Ref asdf asdf asdf', 'asdf asdf asdf'),
(900, '363', '2022-06-07', 'GJ-0013-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '496', '', '6000', 'Trs from Deal-09-22, Yellow Peas 5FCL Self,Deal-09-22, Yellow Peas 5FCL Self, Ref asdf asdf asdf', 'asdf asdf asdf'),
(901, '363', '2022-06-07', 'GJ-0013-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '492', '', '2000', 'Trs from Deal-09-22, Yellow Peas 5FCL Self,Deal-09-22, Yellow Peas 5FCL Self, Ref asdf asdf asdf', 'asdf asdf asdf'),
(902, '364', '2022-06-07', 'GJ-0014-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '500', '5000', '', 'Trs to Mast Qalandar, Ref gsdgsdfg', 'gsdgsdfg'),
(903, '364', '2022-06-07', 'GJ-0014-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '496', '1000', '', 'Trs to Mast Qalandar, Ref gsdgsdfg', 'gsdgsdfg'),
(904, '364', '2022-06-07', 'GJ-0014-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '486', '', '6000', 'Trs from Usman Traders FSD,Deal-42-21 Desi Australia 25MT Self, Ref gsdgsdfg', 'gsdgsdfg'),
(905, '365', '2022-06-07', 'GJ-0015-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '497', '78000', '', 'Trs to Deal-42-21 Desi Australia 25MT Self, Ref sdf asdfasdf', 'sdf asdfasdf'),
(906, '365', '2022-06-07', 'GJ-0015-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '497', '2000.67', '', 'Trs to Deal-42-21 Desi Australia 25MT Self, Ref sdf asdfasdf', 'sdf asdfasdf'),
(907, '365', '2022-06-07', 'GJ-0015-2022', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '1', 'true', '496', '', '80000.67', 'Trs from C # MRZ-SC-167-22[Tau/Soneri,Yp@400,10FCl,Sedat],C # MRZ-SC-167-22[Tau/Soneri,Yp@400,10FCl,Sedat], Ref sdf asdfasdf', 'sdf asdfasdf'),
(908, '366', '2022-06-09', 'PO-0103-2022', '', '36', '38', '', '', '', '', '', NULL, '', '1', '', '', '31', '54270', NULL, 'Purchased from Marzuk Agri Pop Corn, 450 Bags, WT-1200, @45, Term 0-Days', NULL),
(909, '366', '2022-06-09', 'PO-0103-2022', '', '36', '38', '', '', '', '', '', NULL, '', '1', '', '', '38', NULL, '270', 'Purchased from Marzuk Agri, Pop Corn, 450 Bags, WT-1200, @45, Term 0-Days', NULL),
(910, '366', '2022-06-09', 'PO-0103-2022', '', '36', '38', '', '', '', '', '', NULL, '', '1', '', '', '133', NULL, '54000', 'Purchased from Marzuk Agri Pop Corn, 450 Bags, WT-1200, @45, Term 0-Days', NULL),
(915, '367', '2022-07-05', 'PO-0102-2022', '', '35', '39', '', '', '', '', '', NULL, '', '1', '', '', '191', '6000.75', NULL, 'Purchased from Hassan Traders Pop Corn Bags, WT-500, @12, Term 0-Days', NULL),
(916, '367', '2022-07-05', 'PO-0102-2022', '', '35', '39', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '18.75', 'Purchased from Hassan Traders Pop Corn Bags, WT-500, @12, Term 0-Days', NULL),
(917, '367', '2022-07-05', 'PO-0102-2022', '', '35', '39', '', '', '', '', '', NULL, '', '1', '', '', '2', NULL, '168.75', 'Purchased from Hassan Traders, Pop Corn Bags, WT-500, @12, Term 0-Days', NULL),
(918, '367', '2022-07-05', 'PO-0102-2022', '', '35', '39', '', '', '', '', '', NULL, '', '1', '', '', '74', NULL, '5813.25', 'Purchased from Hassan Traders Pop Corn Bags, WT-500, @12, Term 0-Days', NULL),
(921, '368', '2022-06-10', 'PO-0104-2022', '', '37', '40', '', '', '', '', '', NULL, '', '1', '', '', '31', '54000', NULL, 'Purchased from Saleem Keval Pop Corn, 450 Bags, WT-1200, @45, Term 0-Days', NULL),
(922, '368', '2022-06-10', 'PO-0104-2022', '', '37', '40', '', '', '', '', '', NULL, '', '1', '', '', '136', NULL, '54000', 'Purchased from Saleem Keval Pop Corn, 450 Bags, WT-1200, @45, Term 0-Days', NULL),
(927, '369', '2022-06-10', 'PO-0152-2022', '', '21', '41', '', '', '', '', '', NULL, '', '2', '', '', '495', '53512.888888889', NULL, 'Purchased from Royal Grain (Ashfaq) KHI Yellow Peas Bags, WT-500, @107, Term 0-Days', NULL),
(928, '369', '2022-06-10', 'PO-0152-2022', '', '21', '41', '', '', '', '', '', NULL, '', '2', '', '', '3', NULL, '1.3888888888889', 'Purchased from Royal Grain (Ashfaq) KHI Yellow Peas Bags, WT-500, @107, Term 0-Days', NULL),
(929, '369', '2022-06-10', 'PO-0152-2022', '', '21', '41', '', '', '', '', '', NULL, '', '2', '', '', '465', NULL, '12.5', 'Purchased from Royal Grain (Ashfaq) KHI, Yellow Peas Bags, WT-500, @107, Term 0-Days', NULL),
(930, '369', '2022-06-10', 'PO-0152-2022', '', '21', '41', '', '', '', '', '', NULL, '', '2', '', '', '414', NULL, '53499', 'Purchased from Royal Grain (Ashfaq) KHI Yellow Peas Bags, WT-500, @107, Term 0-Days', NULL),
(960, '370', '2022-06-12', 'PO-0105-2022', '', '38', '42', '', '', '', '', '', NULL, '', '1', '', '', '31', '49400', NULL, 'Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 450 Bags, WT-1000, @45, Term -Days', NULL),
(961, '370', '2022-06-12', 'PO-0105-2022', '', '38', '42', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '600', 'Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 450 Bags, WT-1000, @45, Term -Days', NULL),
(962, '370', '2022-06-12', 'PO-0105-2022', '', '38', '42', '', '', '', '', '', NULL, '', '1', '', '', '36', NULL, '440', 'Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 450 Bags, WT-1000, @45, Term -Days', NULL),
(963, '370', '2022-06-12', 'PO-0105-2022', '', '38', '42', '', '', '', '', '', NULL, '', '1', '', '', '38', NULL, '3960', 'Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 450 Bags, WT-1000, @45, Term -Days', NULL),
(964, '370', '2022-06-12', 'PO-0105-2022', '', '38', '42', '', '', '', '', '', NULL, '', '1', '', '', '34', NULL, '44400', 'Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 450 Bags, WT-1000, @45, Term -Days', NULL),
(965, '371', '2022-06-01', 'PO-0106-2022', '', '39', '43', '', '', '', '', '', NULL, '', '1', '', '', '31', '75348', NULL, 'Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-6000, @12, Term -Days', NULL),
(966, '371', '2022-06-01', 'PO-0106-2022', '', '39', '43', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '372', 'Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-6000, @12, Term -Days', NULL),
(967, '371', '2022-06-01', 'PO-0106-2022', '', '39', '43', '', '', '', '', '', NULL, '', '1', '', '', '195', NULL, '648', 'Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-6000, @12, Term -Days', NULL),
(968, '371', '2022-06-01', 'PO-0106-2022', '', '39', '43', '', '', '', '', '', NULL, '', '1', '', '', '38', NULL, '2700', 'Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-6000, @12, Term -Days', NULL),
(969, '371', '2022-06-01', 'PO-0106-2022', '', '39', '43', '', '', '', '', '', NULL, '', '1', '', '', '34', NULL, '71628', 'Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-6000, @12, Term -Days', NULL),
(970, '372', '2022-06-01', 'PO-0106-2022', '', '39', '44', '', '', '', '', '', NULL, '', '1', '', '', '31', '75348', NULL, 'Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-6000, @12, Term -Days', NULL),
(971, '372', '2022-06-01', 'PO-0106-2022', '', '39', '44', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '372', 'Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-6000, @12, Term -Days', NULL),
(972, '372', '2022-06-01', 'PO-0106-2022', '', '39', '44', '', '', '', '', '', NULL, '', '1', '', '', '195', NULL, '648', 'Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-6000, @12, Term -Days', NULL),
(973, '372', '2022-06-01', 'PO-0106-2022', '', '39', '44', '', '', '', '', '', NULL, '', '1', '', '', '38', NULL, '2700', 'Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-6000, @12, Term -Days', NULL),
(974, '372', '2022-06-01', 'PO-0106-2022', '', '39', '44', '', '', '', '', '', NULL, '', '1', '', '', '34', NULL, '71628', 'Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-6000, @12, Term -Days', NULL),
(975, '373', '2022-06-01', 'PO-0107-2022', '', '40', '45', '', '', '', '', '', NULL, '', '1', '', '', '31', '144000', NULL, 'Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-12000, @12, Term -Days', NULL),
(976, '373', '2022-06-01', 'PO-0107-2022', '', '40', '45', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '144', 'Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-12000, @12, Term -Days', NULL),
(977, '373', '2022-06-01', 'PO-0107-2022', '', '40', '45', '', '', '', '', '', NULL, '', '1', '', '', '2', NULL, '1296', 'Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-12000, @12, Term -Days', NULL),
(978, '373', '2022-06-01', 'PO-0107-2022', '', '40', '45', '', '', '', '', '', NULL, '', '1', '', '', '34', NULL, '142560', 'Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-12000, @12, Term -Days', NULL),
(979, '374', '2022-06-01', 'PO-0108-2022', '', '41', '46', '', '', '', '', '', NULL, '', '1', '', '', '31', '132000', NULL, 'Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-11000, @12, Term -Days', NULL),
(980, '374', '2022-06-01', 'PO-0108-2022', '', '41', '46', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '132', 'Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-11000, @12, Term -Days', NULL),
(981, '374', '2022-06-01', 'PO-0108-2022', '', '41', '46', '', '', '', '', '', NULL, '', '1', '', '', '2', NULL, '1188', 'Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-11000, @12, Term -Days', NULL),
(982, '374', '2022-06-01', 'PO-0108-2022', '', '41', '46', '', '', '', '', '', NULL, '', '1', '', '', '34', NULL, '130680', 'Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-11000, @12, Term -Days', NULL),
(991, '377', '2022-06-30', 'PY-0085-2022', '', '', '', '', '', '', '85', '', NULL, '', '1', '0', '', '34', '12000', NULL, 'Paid by Taufiq/Alfalah, Ref PO-0106-2022, Pop Corn, fasdf', NULL),
(992, '377', '2022-06-30', 'PY-0085-2022', '', '', '', '', '', '', '85', '', NULL, '', '1', '0', '', '43', NULL, '12000', 'Paid to Nafees Traders Local Purchase / Sale, Ref PO-0106-2022, Pop Corn, fasdf', NULL),
(993, '378', '2022-06-30', 'RE-0170-2022', 'REP-0170-2022', '', '', '', '', '', '', '170', NULL, '', '1,2', '0,0', '', '34', '6000', NULL, 'Paid to Muhammadi Rice, PO-0109-2022,PO-0107-2022, Pop Corn,Pop Corn , sdfasf', NULL),
(994, '378', '2022-06-30', 'RE-0170-2022', 'REP-0170-2022', '', '', '', '', '', '', '170', NULL, '', '1,2', '0,0', '', '6', NULL, '6000', 'Rec in Nafees Traders Local Purchase / Sale, SO-0410-2022,SO-0412-2022, Yellow Peas,Kabuli Chick Peas , sdfasf', NULL),
(1013, '380', '2022-06-30', 'SO-0413-2022', '', '', '', '', '36', '34', '', '', NULL, '', '1', '', '', '6', '127417', NULL, 'Buyer AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-11000, @12, Terms -Days', NULL),
(1014, '380', '2022-06-30', 'SO-0413-2022', '', '', '', '', '36', '34', '', '', NULL, '', '1', '', '', '3', NULL, '458.33333333333', 'Sukri AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-11000, @12, Terms -Days', NULL),
(1015, '380', '2022-06-30', 'SO-0413-2022', '', '', '', '', '36', '34', '', '', NULL, '', '1', '', '', '2', NULL, '4125', 'Broker AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-11000, @12, Terms -Days', NULL),
(1016, '380', '2022-06-30', 'SO-0413-2022', '', '', '', '', '36', '34', '', '', NULL, '', '1', '', '', '498', NULL, '122833.66666667', 'Purchase AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-11000, @12, Terms -Days', NULL),
(1025, '381', '2022-06-30', 'PO-0110-2022', '', '43', '48', '', '', '', '', '', NULL, '', '1', '', '', '31', '25000', NULL, 'Purchase AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-2000, @10, Term -Days', NULL),
(1026, '381', '2022-06-30', 'PO-0110-2022', '', '43', '48', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '500', 'Sukri AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-2000, @10, Term -Days', NULL),
(1027, '381', '2022-06-30', 'PO-0110-2022', '', '43', '48', '', '', '', '', '', NULL, '', '1', '', '', '38', NULL, '4500', 'Broker AC - Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-2000, @10, Term -Days', NULL),
(1028, '381', '2022-06-30', 'PO-0110-2022', '', '43', '48', '', '', '', '', '', NULL, '', '1', '', '', '34', NULL, '20000', 'Seller AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-2000, @10, Term -Days', NULL),
(1029, '382', '2022-06-30', 'PO-0111-2022', '', '44', '49', '', '', '', '', '', NULL, '', '1', '', '', '31', '12500', NULL, 'Purchase AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1030, '382', '2022-06-30', 'PO-0111-2022', '', '44', '49', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '250', 'Sukri AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1031, '382', '2022-06-30', 'PO-0111-2022', '', '44', '49', '', '', '', '', '', NULL, '', '1', '', '', '38', NULL, '2250', 'Broker AC - Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1032, '382', '2022-06-30', 'PO-0111-2022', '', '44', '49', '', '', '', '', '', NULL, '', '1', '', '', '34', NULL, '10000', 'Seller AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1033, '383', '2022-06-30', 'PO-0112-2022', '', '45', '50', '', '', '', '', '', NULL, '', '1', '', '', '31', '20000', NULL, 'Purchase AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-2000, @10, Term -Days', NULL),
(1034, '383', '2022-06-30', 'PO-0112-2022', '', '45', '50', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '500', 'Sukri AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-2000, @10, Term -Days', NULL),
(1035, '383', '2022-06-30', 'PO-0112-2022', '', '45', '50', '', '', '', '', '', NULL, '', '1', '', '', '2', NULL, '4500', 'Broker AC - Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-2000, @10, Term -Days', NULL),
(1036, '383', '2022-06-30', 'PO-0112-2022', '', '45', '50', '', '', '', '', '', NULL, '', '1', '', '', '34', NULL, '15000', 'Seller AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-2000, @10, Term -Days', NULL),
(1037, '384', '2022-06-30', 'PO-0113-2022', '', '46', '51', '', '', '', '', '', NULL, '', '1', '', '', '31', '10000', NULL, 'Purchase AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1038, '384', '2022-06-30', 'PO-0113-2022', '', '46', '51', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '250', 'Sukri AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1039, '384', '2022-06-30', 'PO-0113-2022', '', '46', '51', '', '', '', '', '', NULL, '', '1', '', '', '2', NULL, '2250', 'Broker AC - Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1040, '384', '2022-06-30', 'PO-0113-2022', '', '46', '51', '', '', '', '', '', NULL, '', '1', '', '', '34', NULL, '7500', 'Seller AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1041, '385', '2022-06-30', 'SO-0414-2022', '', '', '', '', '37', '35', '', '', NULL, '', '1', '', '', '6', '20000', NULL, 'Buyer AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-2000, @10, Terms -Days', NULL),
(1042, '385', '2022-06-30', 'SO-0414-2022', '', '', '', '', '37', '35', '', '', NULL, '', '1', '', '', '3', NULL, '500', 'Sukri AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-2000, @10, Terms -Days', NULL),
(1043, '385', '2022-06-30', 'SO-0414-2022', '', '', '', '', '37', '35', '', '', NULL, '', '1', '', '', '38', NULL, '4500', 'Broker AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-2000, @10, Terms -Days', NULL),
(1044, '385', '2022-06-30', 'SO-0414-2022', '', '', '', '', '37', '35', '', '', NULL, '', '1', '', '', '498', NULL, '15000', 'Purchase AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-2000, @10, Terms -Days', NULL),
(1045, '386', '2022-06-30', 'SO-0415-2022', '', '', '', '', '38', '36', '', '', NULL, '', '1', '', '', '6', '10000', NULL, 'Buyer AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-1000, @10, Terms -Days', NULL),
(1046, '386', '2022-06-30', 'SO-0415-2022', '', '', '', '', '38', '36', '', '', NULL, '', '1', '', '', '3', NULL, '250', 'Sukri AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-1000, @10, Terms -Days', NULL),
(1047, '386', '2022-06-30', 'SO-0415-2022', '', '', '', '', '38', '36', '', '', NULL, '', '1', '', '', '38', NULL, '2250', 'Broker AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-1000, @10, Terms -Days', NULL),
(1048, '386', '2022-06-30', 'SO-0415-2022', '', '', '', '', '38', '36', '', '', NULL, '', '1', '', '', '498', NULL, '7500', 'Purchase AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-1000, @10, Terms -Days', NULL),
(1049, '387', '2022-07-01', 'SO-0416-2022', '', '', '', '', '39', '37', '', '', NULL, '', '1', '', '', '6', '15000', NULL, 'Buyer AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-2000, @10, Terms -Days', NULL),
(1050, '387', '2022-07-01', 'SO-0416-2022', '', '', '', '', '39', '37', '', '', NULL, '', '1', '', '', '3', NULL, '500', 'Sukri AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-2000, @10, Terms -Days', NULL),
(1051, '387', '2022-07-01', 'SO-0416-2022', '', '', '', '', '39', '37', '', '', NULL, '', '1', '', '', '2', NULL, '4500', 'Broker AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-2000, @10, Terms -Days', NULL),
(1052, '387', '2022-07-01', 'SO-0416-2022', '', '', '', '', '39', '37', '', '', NULL, '', '1', '', '', '498', NULL, '10000', 'Purchase AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-2000, @10, Terms -Days', NULL),
(1053, '388', '2022-07-01', 'SO-0417-2022', '', '', '', '', '40', '38', '', '', NULL, '', '1', '', '', '6', '7500', NULL, 'Buyer AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-1000, @10, Terms -Days', NULL),
(1054, '388', '2022-07-01', 'SO-0417-2022', '', '', '', '', '40', '38', '', '', NULL, '', '1', '', '', '3', NULL, '250', 'Sukri AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-1000, @10, Terms -Days', NULL),
(1055, '388', '2022-07-01', 'SO-0417-2022', '', '', '', '', '40', '38', '', '', NULL, '', '1', '', '', '2', NULL, '2250', 'Broker AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-1000, @10, Terms -Days', NULL),
(1056, '388', '2022-07-01', 'SO-0417-2022', '', '', '', '', '40', '38', '', '', NULL, '', '1', '', '', '498', NULL, '5000', 'Purchase AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-1000, @10, Terms -Days', NULL),
(1057, '389', '2022-06-30', 'PO-0113-2022', '', '46', '51', '', '', '', '', '', NULL, '', '1', '', '', '34', '2500', NULL, 'Seller AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1058, '389', '2022-06-30', 'PO-0113-2022', '', '46', '51', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '250', 'Sukri AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1059, '389', '2022-06-30', 'PO-0113-2022', '', '46', '51', '', '', '', '', '', NULL, '', '1', '', '', '2', NULL, '2250', 'Broker AC - Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1060, '390', '2022-07-01', 'SO-0417-2022', '', '', '', '', '40', '38', '', '', NULL, '', '1', '', '', '6', '2500', NULL, 'Buyer AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-1000, @10, Terms -Days', NULL),
(1061, '390', '2022-07-01', 'SO-0417-2022', '', '', '', '', '40', '38', '', '', NULL, '', '1', '', '', '3', NULL, '250', 'Sukri AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-1000, @10, Terms -Days', NULL),
(1062, '390', '2022-07-01', 'SO-0417-2022', '', '', '', '', '40', '38', '', '', NULL, '', '1', '', '', '2', NULL, '2250', 'Broker AC - Sold to Muhammadi Rice, Yellow Peas, 100 Bags, 30KG, WT-1000, @10, Terms -Days', NULL),
(1063, '391', '2022-07-01', 'PO-0114-2022', '', '47', '52', '', '', '', '', '', NULL, '', '1', '', '', '31', '10045', NULL, 'Purchase AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1064, '391', '2022-07-01', 'PO-0114-2022', '', '47', '52', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '255', 'Sukri AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1065, '391', '2022-07-01', 'PO-0114-2022', '', '47', '52', '', '', '', '', '', NULL, '', '1', '', '', '2', NULL, '2250', 'Broker AC - Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1066, '391', '2022-07-01', 'PO-0114-2022', '', '47', '52', '', '', '', '', '', NULL, '', '1', '', '', '38', NULL, '45', 'Broker AC - Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1067, '391', '2022-07-01', 'PO-0114-2022', '', '47', '52', '', '', '', '', '', NULL, '', '1', '', '', '34', NULL, '7495', 'Seller AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1071, '393', '2022-07-01', 'PO-0114-2022', '', '47', '52', '', '', '', '', '', NULL, '', '1', '', '', '34', '2500', NULL, 'Seller AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1072, '393', '2022-07-01', 'PO-0114-2022', '', '47', '52', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '250', 'Sukri AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1073, '393', '2022-07-01', 'PO-0114-2022', '', '47', '52', '', '', '', '', '', NULL, '', '1', '', '', '2', NULL, '2250', 'Broker AC - Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1074, '394', '2022-07-01', 'PO-0115-2022', '', '48', '53', '', '', '', '', '', NULL, '', '1', '', '', '31', '14545', NULL, 'Purchase AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1075, '394', '2022-07-01', 'PO-0115-2022', '', '48', '53', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '755', 'Sukri AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1076, '394', '2022-07-01', 'PO-0115-2022', '', '48', '53', '', '', '', '', '', NULL, '', '1', '', '', '2', NULL, '2250', 'Broker AC - Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1077, '394', '2022-07-01', 'PO-0115-2022', '', '48', '53', '', '', '', '', '', NULL, '', '1', '', '', '195', NULL, '45', 'Broker AC - Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1078, '394', '2022-07-01', 'PO-0115-2022', '', '48', '53', '', '', '', '', '', NULL, '', '1', '', '', '36', NULL, '2250', 'Broker AC - Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1079, '394', '2022-07-01', 'PO-0115-2022', '', '48', '53', '', '', '', '', '', NULL, '', '1', '', '', '38', NULL, '2250', 'Broker AC - Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1080, '394', '2022-07-01', 'PO-0115-2022', '', '48', '53', '', '', '', '', '', NULL, '', '1', '', '', '34', NULL, '6995', 'Seller AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1081, '395', '2022-07-01', 'PO-0115-2022', '', '48', '53', '', '', '', '', '', NULL, '', '1', '', '', '31', '4500', NULL, 'Purchase AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1082, '395', '2022-07-01', 'PO-0115-2022', '', '48', '53', '', '', '', '', '', NULL, '', '1', '', '', '34', '3000', NULL, 'Seller AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1083, '395', '2022-07-01', 'PO-0115-2022', '', '48', '53', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '750', 'Sukri AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1084, '395', '2022-07-01', 'PO-0115-2022', '', '48', '53', '', '', '', '', '', NULL, '', '1', '', '', '2', NULL, '2250', 'Broker AC - Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1085, '395', '2022-07-01', 'PO-0115-2022', '', '48', '53', '', '', '', '', '', NULL, '', '1', '', '', '36', NULL, '2250', 'Broker AC - Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1086, '395', '2022-07-01', 'PO-0115-2022', '', '48', '53', '', '', '', '', '', NULL, '', '1', '', '', '38', NULL, '2250', 'Broker AC - Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1087, '396', '2022-07-01', 'PO-0116-2022', '', '49', '54', '', '', '', '', '', NULL, '', '1', '', '', '31', '10000', NULL, 'Purchase AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1088, '396', '2022-07-01', 'PO-0116-2022', '', '49', '54', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '250', 'Sukri AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1089, '396', '2022-07-01', 'PO-0116-2022', '', '49', '54', '', '', '', '', '', NULL, '', '1', '', '', '2', NULL, '2250', 'Broker AC - Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1090, '396', '2022-07-01', 'PO-0116-2022', '', '49', '54', '', '', '', '', '', NULL, '', '1', '', '', '34', NULL, '7500', 'Seller AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1091, '397', '2022-07-01', 'PO-0116-2022', '', '49', '54', '', '', '', '', '', NULL, '', '1', '', '', '34', '2500', NULL, 'Seller AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1092, '397', '2022-07-01', 'PO-0116-2022', '', '49', '54', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '250', 'Sukri AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1093, '397', '2022-07-01', 'PO-0116-2022', '', '49', '54', '', '', '', '', '', NULL, '', '1', '', '', '2', NULL, '2250', 'Broker AC - Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 100 Bags, WT-1000, @10, Term -Days', NULL),
(1094, '398', '2022-07-01', 'PO-0117-2022', '', '50', '55', '', '', '', '', '', NULL, '', '1', '', '', '31', '10000', NULL, 'Purchase AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 199 Bags, WT-1000, @10, Term -Days', NULL),
(1095, '398', '2022-07-01', 'PO-0117-2022', '', '50', '55', '', '', '', '', '', NULL, '', '1', '', '', '34', NULL, '10000', 'Seller AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 199 Bags, WT-1000, @10, Term -Days', NULL),
(1098, '399', '2022-07-01', 'PO-0117-2022', '', '50', '56', '', '', '', '', '', NULL, '', '1', '', '', '31', '5000', NULL, 'Purchase AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-500, @10, Term -Days', NULL),
(1099, '399', '2022-07-01', 'PO-0117-2022', '', '50', '56', '', '', '', '', '', NULL, '', '1', '', '', '34', NULL, '5000', 'Seller AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-500, @10, Term -Days', NULL),
(1104, '401', '2022-07-01', 'PO-0117-2022', '', '50', '58', '', '', '', '', '', NULL, '', '1', '', '', '31', '2000', NULL, 'Purchase AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-200, @10, Term -Days', NULL),
(1105, '401', '2022-07-01', 'PO-0117-2022', '', '50', '58', '', '', '', '', '', NULL, '', '1', '', '', '34', NULL, '2000', 'Seller AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 100 Bags, WT-200, @10, Term -Days', NULL),
(1122, '405', '2022-07-05', 'PO-0117-2022', '', '50', '60', '', '', '', '', '', NULL, '', '1', '', '', '31', '3100', NULL, 'Purchase AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 3200 Bags, WT-300, @10, Term -Days', NULL),
(1123, '405', '2022-07-05', 'PO-0117-2022', '', '50', '60', '', '', '', '', '', NULL, '', '1', '', '', '3', NULL, '10', 'Sukri AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 3200 Bags, WT-300, @10, Term -Days', NULL),
(1124, '405', '2022-07-05', 'PO-0117-2022', '', '50', '60', '', '', '', '', '', NULL, '', '1', '', '', '38', NULL, '90', 'Broker AC - Purchased from Nafees Traders Local Purchase / Sale, Pop Corn, 3200 Bags, WT-300, @10, Term -Days', NULL),
(1125, '405', '2022-07-05', 'PO-0117-2022', '', '50', '60', '', '', '', '', '', NULL, '', '1', '', '', '34', NULL, '3000', 'Seller AC - Purchased from Nafees Traders Local Purchase / Sale Pop Corn, 3200 Bags, WT-300, @10, Term -Days', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bi_im`
--

CREATE TABLE `bi_im` (
  `id` int(11) NOT NULL,
  `im_number` text DEFAULT NULL,
  `im_date` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `bi_list_brand`
--

CREATE TABLE `bi_list_brand` (
  `id` int(11) NOT NULL,
  `brand` text DEFAULT NULL,
  `brand_abbr` text DEFAULT NULL,
  `brand_desc` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `bi_list_general_bank`
--

CREATE TABLE `bi_list_general_bank` (
  `id` int(11) NOT NULL,
  `bank_title` text DEFAULT NULL,
  `bank_abbr` text DEFAULT NULL,
  `bank_desc` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_list_general_bank`
--

INSERT INTO `bi_list_general_bank` (`id`, `bank_title`, `bank_abbr`, `bank_desc`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, 'Meezan Bank', 'Mee Bank', '', '2022-05-27', '11:30:13 AM', '5', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bi_list_godown`
--

CREATE TABLE `bi_list_godown` (
  `id` int(11) NOT NULL,
  `godown_name` text DEFAULT NULL,
  `godown_abbr` text DEFAULT NULL,
  `godown_desc` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_list_godown`
--

INSERT INTO `bi_list_godown` (`id`, `godown_name`, `godown_abbr`, `godown_desc`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, 'Baloch Godown', 'BG', '', '2021-07-02', '11:24:09 AM', '1', NULL, NULL, NULL),
(2, 'Muslim Godown', 'MG', '', '2021-07-02', '11:24:18 AM', '1', NULL, NULL, NULL),
(3, 'Madni Godown', 'MG', '', '2021-07-02', '11:24:29 AM', '1', NULL, NULL, NULL),
(4, 'Habib Godown', 'HG', '', '2021-07-02', '11:24:42 AM', '1', NULL, NULL, NULL),
(5, 'MM Dall Mill', 'MM DM', '', '2021-07-02', '11:25:09 AM', '1', NULL, NULL, NULL),
(6, 'Adil Godown', 'AG', '', '2021-07-02', '11:25:15 AM', '1', NULL, NULL, NULL),
(7, 'Famous Godown', 'FG', '', '2021-07-02', '11:25:26 AM', '1', NULL, NULL, NULL),
(8, 'Kisaan Godown', 'KG', '', '2021-07-02', '11:25:34 AM', '1', NULL, NULL, NULL),
(9, 'Bilal Godown', 'BG', '', '2021-07-02', '11:25:44 AM', '1', NULL, NULL, NULL),
(10, 'Rasheed Godown', 'RG', '', '2021-07-02', '11:25:54 AM', '1', NULL, NULL, NULL),
(11, 'Sameer Godown', 'SG', '', '2021-07-02', '11:26:03 AM', '1', NULL, NULL, NULL),
(12, 'Others Godown', 'OG', '', '2021-09-29', '11:51:42 AM', '1', NULL, NULL, NULL),
(13, 'Port Delivery', 'PD', '', '2022-05-20', '10:18:42 AM', '4', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bi_list_item`
--

CREATE TABLE `bi_list_item` (
  `id` int(11) NOT NULL,
  `item_name` text DEFAULT NULL,
  `item_abbr` text DEFAULT NULL,
  `item_desc` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_list_item`
--

INSERT INTO `bi_list_item` (`id`, `item_name`, `item_abbr`, `item_desc`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, 'Yellow Peas', 'YP', '', '2021-07-01', '11:30:12 AM', '1', NULL, NULL, NULL),
(2, 'Kabuli Chick Peas', 'KCP', '', '2021-07-01', '11:30:24 AM', '1', NULL, NULL, NULL),
(3, 'Lentils ', 'Lent', '', '2021-07-01', '11:30:41 AM', '1', NULL, NULL, NULL),
(4, 'Barlay', 'Barlay', '', '2021-07-02', '10:43:20 AM', '1', '2021-07-02', '10:50:46 AM', '1'),
(5, 'Black Matpe', 'BM', '', '2021-07-02', '10:44:12 AM', '1', NULL, NULL, NULL),
(6, 'Desi Chick Peas', 'DCP', '', '2021-07-02', '10:44:46 AM', '1', '2021-07-02', '10:45:13 AM', '1'),
(7, 'Peanut', 'Peanut', '', '2021-07-02', '10:47:59 AM', '1', NULL, NULL, NULL),
(8, 'Date', 'Date', '', '2021-07-02', '10:48:06 AM', '1', NULL, NULL, NULL),
(9, 'Chilli', 'Chilli', '', '2021-07-02', '10:48:17 AM', '1', NULL, NULL, NULL),
(10, 'Millets', 'Millets', '', '2021-07-02', '10:48:58 AM', '1', '2021-07-02', '11:15:31 AM', '1'),
(11, 'Kidney Beans', 'KB', '', '2021-07-02', '10:50:18 AM', '1', NULL, NULL, NULL),
(12, 'Pop Corn', 'PC', '', '2021-07-02', '11:15:46 AM', '1', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bi_list_loader`
--

CREATE TABLE `bi_list_loader` (
  `id` int(11) NOT NULL,
  `loader_name` text DEFAULT NULL,
  `loader_abbr` text DEFAULT NULL,
  `loader_desc` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_list_loader`
--

INSERT INTO `bi_list_loader` (`id`, `loader_name`, `loader_abbr`, `loader_desc`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, 'Saleem Moulana', 'SM', '', '2021-07-31', '12:14:04 PM', '1', '2021-09-27', '01:16:51 PM', '1'),
(2, 'Faizan Moulana', 'FM', '', '2021-09-16', '12:20:39 PM', '1', NULL, NULL, NULL),
(3, 'Army Enterprises', 'AE', '', '2022-05-20', '10:19:37 AM', '4', NULL, NULL, NULL),
(4, 'Sealink Enterprises', 'SE', '', '2022-05-21', '10:43:31 AM', '4', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bi_list_model`
--

CREATE TABLE `bi_list_model` (
  `id` int(11) NOT NULL,
  `item_ref_id` text DEFAULT NULL,
  `model_title` text DEFAULT NULL,
  `model_abbr` text DEFAULT NULL,
  `model_desc` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- --------------------------------------------------------

--
-- Table structure for table `bi_list_origin`
--

CREATE TABLE `bi_list_origin` (
  `id` int(11) NOT NULL,
  `origin` text DEFAULT NULL,
  `origin_abbr` text DEFAULT NULL,
  `origin_desc` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_list_origin`
--

INSERT INTO `bi_list_origin` (`id`, `origin`, `origin_abbr`, `origin_desc`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, 'Canada', 'Canada', '', '2021-07-02', '11:19:29 AM', '1', NULL, NULL, NULL),
(2, 'Turkey', 'Turkey', '', '2021-07-02', '11:19:34 AM', '1', NULL, NULL, NULL),
(3, 'USA', 'USA', '', '2021-07-02', '11:19:40 AM', '1', NULL, NULL, NULL),
(4, 'Argentina', 'Argentina', '', '2021-07-02', '11:19:46 AM', '1', NULL, NULL, NULL),
(5, 'Australia', 'Australia', '', '2021-07-02', '11:19:54 AM', '1', NULL, NULL, NULL),
(6, 'Brazil', 'Brazil', '', '2021-07-02', '11:20:00 AM', '1', NULL, NULL, NULL),
(7, 'Maynmar', 'Maynmar', '', '2021-07-02', '11:20:08 AM', '1', NULL, NULL, NULL),
(8, 'India', 'India', '', '2021-07-02', '11:20:16 AM', '1', NULL, NULL, NULL),
(9, 'Ethiopia', 'Ethiopia', '', '2021-07-02', '11:20:37 AM', '1', NULL, NULL, NULL),
(10, 'Kenya', 'Kenya', '', '2021-07-02', '11:20:46 AM', '1', NULL, NULL, NULL),
(11, 'Uganda', 'Uganda', '', '2021-07-02', '11:20:52 AM', '1', NULL, NULL, NULL),
(12, 'China', 'China', '', '2021-07-02', '11:20:58 AM', '1', NULL, NULL, NULL),
(13, 'Russia', 'Russia', '', '2021-07-02', '11:21:09 AM', '1', NULL, NULL, NULL),
(14, 'Ukraine', 'Ukraine', '', '2021-07-02', '11:21:17 AM', '1', NULL, NULL, NULL),
(15, 'Bulgaria', 'Bulgaria', '', '2021-07-02', '11:21:26 AM', '1', NULL, NULL, NULL),
(16, 'Romania', 'Romania', '', '2021-07-02', '11:21:37 AM', '1', NULL, NULL, NULL),
(17, 'Iran', 'Iran', '', '2021-07-02', '11:21:56 AM', '1', NULL, NULL, NULL),
(18, 'Tanzania', 'T', '', '2022-05-21', '10:52:06 AM', '4', NULL, NULL, NULL),
(19, 'Punjab Peanut', 'PP', '', '2022-05-21', '10:57:59 AM', '4', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bi_list_packing`
--

CREATE TABLE `bi_list_packing` (
  `id` int(11) NOT NULL,
  `packing_title` text DEFAULT NULL,
  `packing_abbr` text DEFAULT NULL,
  `packing_desc` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_list_packing`
--

INSERT INTO `bi_list_packing` (`id`, `packing_title`, `packing_abbr`, `packing_desc`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, '25KG', '25KG', '', '2021-07-02', '11:22:32 AM', '1', NULL, NULL, NULL),
(2, '50KG', '50KG', '', '2021-07-02', '11:22:43 AM', '1', NULL, NULL, NULL),
(3, 'Bulk', 'Bulk', '', '2021-07-02', '11:22:49 AM', '1', NULL, NULL, NULL),
(4, '45KG', '45KG', '', '2021-07-02', '11:23:01 AM', '1', NULL, NULL, NULL),
(5, '30KG', '30KG', '', '2021-07-02', '11:23:08 AM', '1', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bi_list_transporter`
--

CREATE TABLE `bi_list_transporter` (
  `id` int(11) NOT NULL,
  `transporter_name` text DEFAULT NULL,
  `transporter_abbr` text DEFAULT NULL,
  `transporter_desc` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_list_transporter`
--

INSERT INTO `bi_list_transporter` (`id`, `transporter_name`, `transporter_abbr`, `transporter_desc`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, 'Saleem Moulana', 'SM', '', '2021-07-02', '11:23:45 AM', '1', NULL, NULL, NULL),
(2, 'Faizan Molana', 'FM', '', '2021-07-02', '11:23:58 AM', '1', NULL, NULL, NULL),
(3, 'sealink Entp', 'SE', '', '2022-05-27', '11:36:57 AM', '4', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bi_list_variety`
--

CREATE TABLE `bi_list_variety` (
  `id` int(11) NOT NULL,
  `item_ref_id` text DEFAULT NULL,
  `variety_title` text DEFAULT NULL,
  `variety_abbr` text DEFAULT NULL,
  `variety_desc` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_list_variety`
--

INSERT INTO `bi_list_variety` (`id`, `item_ref_id`, `variety_title`, `variety_abbr`, `variety_desc`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, '2', 'Machine Cleaning', 'MC', '', '2021-07-01', '11:31:56 AM', '1', NULL, NULL, NULL),
(2, '2', 'Sortex', 'Sor', '', '2021-07-01', '11:32:06 AM', '1', NULL, NULL, NULL),
(3, '2', 'Farmer Dress', 'FD', '', '2021-07-01', '11:32:32 AM', '1', NULL, NULL, NULL),
(4, '1', 'Machine Cleaning', 'MC', '', '2021-07-02', '11:04:32 AM', '1', NULL, NULL, NULL),
(5, '1', 'Farmer Dress', 'FD', '', '2021-07-02', '11:04:53 AM', '1', NULL, NULL, NULL),
(6, '1', 'Sortex', 'Sor', '', '2021-07-02', '11:05:36 AM', '1', NULL, NULL, NULL),
(7, '3', 'Machine Cleaning', 'MC', '', '2021-07-02', '11:06:17 AM', '1', NULL, NULL, NULL),
(8, '3', 'Sortex', 'Sor', '', '2021-07-02', '11:06:33 AM', '1', NULL, NULL, NULL),
(9, '3', 'Farmer Dress', 'FD', '', '2021-07-02', '11:06:47 AM', '1', NULL, NULL, NULL),
(10, '5', 'Machine Cleaning', 'MC', '', '2021-07-02', '11:08:45 AM', '1', NULL, NULL, NULL),
(11, '5', 'FAQ', 'FAQ', '', '2021-07-02', '11:08:59 AM', '1', '2021-07-02', '11:17:26 AM', '1'),
(12, '5', 'SQ', 'SQ', '', '2021-07-02', '11:09:06 AM', '1', '2021-07-02', '11:17:09 AM', '1'),
(13, '6', 'Machine Cleaning', 'MC', '', '2021-07-02', '11:09:24 AM', '1', NULL, NULL, NULL),
(14, '6', 'Sortex', 'Sor', '', '2021-07-02', '11:10:29 AM', '1', NULL, NULL, NULL),
(15, '6', 'Farmer Dress', 'FD', '', '2021-07-02', '11:10:38 AM', '1', NULL, NULL, NULL),
(16, '11', 'Machine Clean', 'MC', '', '2021-07-02', '11:11:03 AM', '1', '2022-05-27', '10:54:59 AM', '4'),
(17, '11', 'Sortex', 'Sor', '', '2021-07-02', '11:11:11 AM', '1', NULL, NULL, NULL),
(18, '11', 'Farmer Dress', 'FD', '', '2021-07-02', '11:11:19 AM', '1', NULL, NULL, NULL),
(19, '7', 'Filter', 'Filter', '', '2021-10-04', '06:06:47 PM', '1', '2021-10-13', '01:03:19 PM', '1'),
(20, '12', 'Black', 'GR', 'sadf', '2022-03-03', '11:17:19 PM', '35', NULL, NULL, NULL),
(21, '8', 'Aseel', 'A', '', '2022-04-27', '11:12:24 AM', '4', NULL, NULL, NULL),
(22, '7', 'Dana', '50', '', '2022-05-21', '10:57:28 AM', '4', NULL, NULL, NULL),
(23, '8', 'basra', 'B', '', '2022-05-27', '10:23:46 AM', '4', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bi_lot_list`
--

CREATE TABLE `bi_lot_list` (
  `id` int(11) NOT NULL,
  `lot_number` text DEFAULT NULL,
  `lot_abbr` text DEFAULT NULL,
  `lot_desc` text DEFAULT NULL,
  `godown_ref_id` text DEFAULT NULL,
  `status` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bi_lot_list`
--

INSERT INTO `bi_lot_list` (`id`, `lot_number`, `lot_abbr`, `lot_desc`, `godown_ref_id`, `status`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, '123', NULL, NULL, '2', NULL, '2022-04-27', '02:29:22 PM', '4', NULL, NULL, NULL),
(2, '000', NULL, NULL, '13', NULL, '2022-05-20', '10:21:49 AM', '4', NULL, NULL, NULL),
(3, '001', NULL, NULL, '12', NULL, '2022-05-21', '11:12:34 AM', '4', NULL, NULL, NULL),
(4, '2181', NULL, NULL, '2', NULL, '2022-05-27', '11:36:19 AM', '4', NULL, NULL, NULL),
(5, '2182', NULL, NULL, '2', NULL, '2022-05-27', '11:58:18 AM', '4', NULL, NULL, NULL),
(6, '0010', NULL, NULL, '12', NULL, '2022-05-28', '10:38:15 AM', '4', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bi_lot_quantity`
--

CREATE TABLE `bi_lot_quantity` (
  `id` int(11) NOT NULL,
  `lot_ref_id` text DEFAULT NULL,
  `godown_ref_id` text DEFAULT NULL,
  `ac_ref_id` text DEFAULT NULL,
  `quantity_in` text DEFAULT NULL,
  `quantity_out` text DEFAULT NULL,
  `item_ref_id` text DEFAULT NULL,
  `variety_ref_id` text DEFAULT NULL,
  `origin_ref_id` text DEFAULT NULL,
  `model_ref_id` text DEFAULT NULL,
  `brand_ref_id` text DEFAULT NULL,
  `company_ref_id` text DEFAULT NULL,
  `branch_ref_id` text DEFAULT NULL,
  `po_ref_id` text DEFAULT NULL,
  `por_ref_id` text DEFAULT NULL,
  `so_ref_id` text DEFAULT NULL,
  `sor_ref_id` text DEFAULT NULL,
  `status` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bi_lot_quantity`
--

INSERT INTO `bi_lot_quantity` (`id`, `lot_ref_id`, `godown_ref_id`, `ac_ref_id`, `quantity_in`, `quantity_out`, `item_ref_id`, `variety_ref_id`, `origin_ref_id`, `model_ref_id`, `brand_ref_id`, `company_ref_id`, `branch_ref_id`, `po_ref_id`, `por_ref_id`, `so_ref_id`, `sor_ref_id`, `status`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, '2', '13', '477', '24000', NULL, '2', '1', '4', NULL, NULL, '2', '', '6', '1', NULL, NULL, NULL, '2022-05-20', '10:21:51 AM', '4', NULL, NULL, NULL),
(2, '2', '13', '484', '135050', NULL, '2', '2', '1', NULL, NULL, '2', '', '10', '6', NULL, NULL, NULL, '2022-05-21', '10:43:50 AM', '4', NULL, NULL, NULL),
(3, '3', '12', '461', '978', NULL, '7', '22', '19', NULL, NULL, '2', '', '12', '9', NULL, NULL, NULL, '2022-05-21', '11:13:25 AM', '4', NULL, NULL, NULL),
(4, '3', '12', '461', '360', NULL, '7', '22', '19', NULL, NULL, '2', '', '14', '11', NULL, NULL, NULL, '2022-05-21', '11:30:03 AM', '4', NULL, NULL, NULL),
(5, '2', '13', '484', NULL, '26680', '2', '2', '1', NULL, NULL, '2', '', NULL, NULL, '10', '18', NULL, '2022-05-26', '11:12:10 AM', '4', NULL, NULL, NULL),
(6, '3', '12', '461', NULL, '390.6', '7', '22', '19', NULL, NULL, '2', '', NULL, NULL, '13', '19', NULL, '2022-05-26', '11:13:53 AM', '4', NULL, NULL, NULL),
(7, '2', '13', '477', NULL, '23925', '2', '1', '4', NULL, NULL, '2', '', NULL, NULL, '14', '20', NULL, '2022-05-27', '10:49:45 AM', '4', NULL, NULL, NULL),
(8, '4', '2', '446', '23920', NULL, '11', '16', '9', NULL, NULL, '1', '', '25', '24', NULL, NULL, NULL, '2022-05-27', '11:37:01 AM', '4', NULL, NULL, NULL),
(9, '4', '2', '446', NULL, '8150', '11', '16', '9', NULL, NULL, '1', '', NULL, NULL, '19', '23', NULL, '2022-05-27', '11:47:13 AM', '4', NULL, NULL, NULL),
(10, '5', '2', '441', '20880', NULL, '11', '17', '11', NULL, NULL, '2', '', '26', '25', NULL, NULL, NULL, '2022-05-27', '11:58:44 AM', '4', NULL, NULL, NULL),
(11, '6', '12', '432', '190', NULL, '8', '21', '17', NULL, NULL, '1', '', '27', '26', NULL, NULL, NULL, '2022-05-28', '10:38:49 AM', '4', NULL, NULL, NULL),
(12, '6', '12', '432', NULL, '70.3', '8', '21', '17', NULL, NULL, '1', '', NULL, NULL, '24', '24', NULL, '2022-05-28', '11:11:51 AM', '4', NULL, NULL, NULL),
(13, '5', '2', '441', NULL, '11890', '11', '17', '11', NULL, NULL, '2', '', NULL, NULL, '20', '27', NULL, '2022-05-28', '12:05:25 PM', '4', NULL, NULL, NULL),
(14, '4', '2', '446', NULL, '1180', '11', '16', '9', NULL, NULL, '1', '', NULL, NULL, '32', '28', NULL, '2022-05-28', '12:06:40 PM', '4', NULL, NULL, NULL),
(15, '2', '13', '191', '11500', NULL, '7', '22', '15', NULL, NULL, '1', '', '28', '29', NULL, NULL, NULL, '2022-06-03', '04:43:44 PM', '1', '2022-06-03', '04:44:11 PM', '1'),
(16, '3', '12', '191', '12000', NULL, '11', '18', '15', NULL, NULL, '1', '', '29', '30', NULL, NULL, NULL, '2022-06-03', '05:16:26 PM', '1', NULL, NULL, NULL),
(17, '2', '13', '188', '12000', NULL, '11', '18', '15', NULL, NULL, '1', '', '30', '31', NULL, NULL, NULL, '2022-06-03', '05:20:51 PM', '1', NULL, NULL, NULL),
(18, '2', '13', '188', '12000', NULL, '11', '18', '18', NULL, NULL, '1', '', '31', '32', NULL, NULL, NULL, '2022-06-03', '05:22:45 PM', '1', '2022-06-03', '07:00:59 PM', '1'),
(19, '2', '13', '498', '123000', NULL, '1', '5', '13', NULL, NULL, '1', '', '24', '33', NULL, NULL, NULL, '2022-06-03', '05:45:30 PM', '1', NULL, NULL, NULL),
(20, '2', '13', '498', NULL, '12000', '1', '5', '13', NULL, NULL, '1', '', NULL, NULL, '33', '29', NULL, '2022-06-03', '05:46:03 PM', '1', '2022-06-03', '05:49:12 PM', '1'),
(21, '2', '13', '498', NULL, '12000', '1', '5', '13', NULL, NULL, '1', '', NULL, NULL, '34', '30', NULL, '2022-06-03', '05:46:31 PM', '1', '2022-06-03', '07:02:08 PM', '1'),
(22, '2', '13', '484', NULL, '11500', '2', '2', '1', NULL, NULL, '2', '', NULL, NULL, '35', '31', NULL, '2022-06-04', '02:28:41 PM', '1', NULL, NULL, NULL),
(23, '2', '13', '31', '11500', NULL, '12', '20', '19', NULL, NULL, '1', '', '32', '34', NULL, NULL, NULL, '2022-06-05', '04:05:41 PM', '1', NULL, NULL, NULL),
(24, '2', '13', '31', '11500', NULL, '12', '20', '19', NULL, NULL, '1', '', '33', '35', NULL, NULL, NULL, '2022-06-05', '04:06:19 PM', '1', NULL, NULL, NULL),
(25, '2', '13', '191', '12000', NULL, '12', '20', '19', NULL, NULL, '1', '', '34', '36', NULL, NULL, NULL, '2022-06-05', '11:29:46 PM', '1', NULL, NULL, NULL),
(26, '2', '13', '191', '11500', NULL, '12', '20', '19', NULL, NULL, '1', '', '35', '37', NULL, NULL, NULL, '2022-06-05', '11:30:44 PM', '1', NULL, NULL, NULL),
(27, '2', '13', '31', '1200', NULL, '12', '20', '16', NULL, NULL, '1', '', '36', '38', NULL, NULL, NULL, '2022-06-09', '08:13:44 PM', '1', '2022-06-09', '08:56:19 PM', '1'),
(28, '2', '13', '191', '500', NULL, '12', '20', '19', NULL, NULL, '1', '', '35', '39', NULL, NULL, NULL, '2022-06-09', '08:57:34 PM', '1', '2022-06-10', '12:37:13 PM', '1'),
(29, '2', '13', '31', '1200', NULL, '12', '20', '17', NULL, NULL, '1', '', '37', '40', NULL, NULL, NULL, '2022-06-10', '12:38:44 PM', '1', '2022-06-10', '12:39:00 PM', '1'),
(30, '2', '13', '495', '500', NULL, '1', '6', '13', NULL, NULL, '2', '', '21', '41', NULL, NULL, NULL, '2022-06-10', '12:40:26 PM', '1', '2022-06-10', '12:40:46 PM', '1'),
(31, '2', '13', '31', '1000', NULL, '12', '20', '19', NULL, NULL, '1', '', '38', '42', NULL, NULL, NULL, '2022-06-12', '11:26:44 PM', '1', '2022-06-13', '12:15:05 AM', '1'),
(32, '2', '13', '31', '6000', NULL, '12', '20', '19', NULL, NULL, '1', '', '39', '43', NULL, NULL, NULL, '2022-06-29', '11:57:58 PM', '1', NULL, NULL, NULL),
(33, '2', '13', '31', '6000', NULL, '12', '20', '19', NULL, NULL, '1', '', '39', '44', NULL, NULL, NULL, '2022-06-29', '11:58:39 PM', '1', NULL, NULL, NULL),
(34, '2', '13', '31', '12000', NULL, '12', '20', '19', NULL, NULL, '1', '', '40', '45', NULL, NULL, NULL, '2022-06-30', '12:07:35 AM', '1', NULL, NULL, NULL),
(35, '2', '13', '31', '11000', NULL, '12', '20', '19', NULL, NULL, '1', '', '41', '46', NULL, NULL, NULL, '2022-06-30', '12:08:52 AM', '1', NULL, NULL, NULL),
(39, '2', '13', '498', NULL, '11000', '1', '5', '13', NULL, NULL, '1', '', NULL, NULL, '36', '34', NULL, '2022-06-30', '08:59:58 PM', '1', '2022-06-30', '09:24:41 PM', '1'),
(40, '2', '13', '31', '2000', NULL, '12', '20', '19', NULL, NULL, '1', '', '43', '48', NULL, NULL, NULL, '2022-06-30', '10:43:07 PM', '1', '2022-06-30', '11:06:15 PM', '1'),
(41, '2', '13', '31', '1000', NULL, '12', '20', '19', NULL, NULL, '1', '', '44', '49', NULL, NULL, NULL, '2022-06-30', '10:45:39 PM', '1', '2022-06-30', '11:12:40 PM', '1'),
(42, '2', '13', '31', '2000', NULL, '12', '20', '19', NULL, NULL, '1', '', '45', '50', NULL, NULL, NULL, '2022-06-30', '11:17:54 PM', '1', NULL, NULL, NULL),
(43, '2', '13', '31', '1000', NULL, '12', '20', '19', NULL, NULL, '1', '', '46', '51', NULL, NULL, NULL, '2022-06-30', '11:20:25 PM', '1', NULL, NULL, NULL),
(44, '2', '13', '498', NULL, '2000', '1', '5', '13', NULL, NULL, '1', '', NULL, NULL, '37', '35', NULL, '2022-06-30', '11:32:30 PM', '1', NULL, NULL, NULL),
(45, '2', '13', '498', NULL, '1000', '1', '5', '13', NULL, NULL, '1', '', NULL, NULL, '38', '36', NULL, '2022-06-30', '11:38:08 PM', '1', NULL, NULL, NULL),
(46, '2', '13', '498', NULL, '2000', '1', '5', '13', NULL, NULL, '1', '', NULL, NULL, '39', '37', NULL, '2022-07-01', '12:24:17 AM', '1', NULL, NULL, NULL),
(47, '2', '13', '498', NULL, '1000', '1', '5', '13', NULL, NULL, '1', '', NULL, NULL, '40', '38', NULL, '2022-07-01', '12:25:02 AM', '1', NULL, NULL, NULL),
(48, '2', '13', '31', '1000', NULL, '12', '20', '19', NULL, NULL, '1', '', '47', '52', NULL, NULL, NULL, '2022-07-01', '01:17:42 AM', '1', NULL, NULL, NULL),
(49, '2', '13', '31', '1000', NULL, '12', '20', '19', NULL, NULL, '1', '', '48', '53', NULL, NULL, NULL, '2022-07-01', '01:30:42 AM', '1', NULL, NULL, NULL),
(50, '2', '13', '31', '1000', NULL, '12', '20', '19', NULL, NULL, '1', '', '49', '54', NULL, NULL, NULL, '2022-07-01', '01:54:30 AM', '1', NULL, NULL, NULL),
(51, '2', '13', '31', '1000', NULL, '12', '20', '19', NULL, NULL, '1', '', '50', '55', NULL, NULL, NULL, '2022-07-01', '01:57:48 AM', '1', NULL, NULL, NULL),
(52, '2', '13', '31', '500', NULL, '12', '20', '19', NULL, NULL, '1', '', '50', '56', NULL, NULL, NULL, '2022-07-01', '02:22:43 AM', '1', '2022-07-01', '02:23:43 AM', '1'),
(54, '2', '13', '31', '200', NULL, '12', '20', '19', NULL, NULL, '1', '', '50', '58', NULL, NULL, NULL, '2022-07-01', '02:47:22 AM', '1', NULL, NULL, NULL),
(55, '2', '13', '31', '300', NULL, '12', '20', '19', NULL, NULL, '1', '', '50', '59', NULL, NULL, NULL, '2022-07-05', '11:24:03 PM', '1', NULL, NULL, NULL),
(56, '2', '13', '31', '300', NULL, '12', '20', '19', NULL, NULL, '1', '', '50', '60', NULL, NULL, NULL, '2022-07-05', '11:24:47 PM', '1', '2022-07-05', '11:54:45 PM', '1');

-- --------------------------------------------------------

--
-- Table structure for table `bi_po`
--

CREATE TABLE `bi_po` (
  `id` int(11) NOT NULL,
  `po_number` text DEFAULT NULL,
  `po_date` text DEFAULT NULL,
  `ac_ref_id` text DEFAULT NULL,
  `item_ref_id` text DEFAULT NULL,
  `variety_ref_id` text DEFAULT NULL,
  `origin_ref_id` text DEFAULT NULL,
  `model_ref_id` text DEFAULT NULL,
  `brand_ref_id` text DEFAULT NULL,
  `seller_ref_id` text DEFAULT NULL,
  `buyer_as_company_ref_id` text DEFAULT NULL,
  `branch_ref_id` text DEFAULT NULL,
  `quantity` text DEFAULT NULL,
  `allowPartialBrokery` text DEFAULT NULL,
  `brokery_details_json` text DEFAULT NULL,
  `broker_ref_id` text DEFAULT NULL,
  `broker_type_ref_id` text DEFAULT NULL,
  `brokery_value` text DEFAULT NULL,
  `is_multi_on_account` text DEFAULT NULL,
  `on_account_details_json` text DEFAULT NULL,
  `on_account_ref_id` text DEFAULT NULL,
  `on_account_type_ref_id` text DEFAULT NULL,
  `on_account_value` text DEFAULT NULL,
  `on_account_table_ref_id` text DEFAULT NULL,
  `purchase_price` text DEFAULT NULL,
  `market_price` text DEFAULT NULL,
  `term_ref_id` text DEFAULT NULL,
  `term_days` text DEFAULT NULL,
  `term_date` text DEFAULT NULL,
  `packing_ref_id` text DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `delivery_details_json` text DEFAULT NULL,
  `delivery_date` text DEFAULT NULL,
  `delivery_from` text DEFAULT NULL,
  `delivery_quantity` text DEFAULT NULL,
  `delivery_date_nested` text DEFAULT NULL,
  `delivery_from_nested` text DEFAULT NULL,
  `delivery_quantity_nested` text DEFAULT NULL,
  `allowSukri` text DEFAULT NULL,
  `sukriType` text DEFAULT NULL,
  `sukriRatio` text DEFAULT NULL,
  `sukriFixed` text DEFAULT NULL,
  `status` text DEFAULT NULL,
  `oldStatus` text DEFAULT NULL,
  `quantity_close` text DEFAULT NULL,
  `payment_close` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bi_po`
--

INSERT INTO `bi_po` (`id`, `po_number`, `po_date`, `ac_ref_id`, `item_ref_id`, `variety_ref_id`, `origin_ref_id`, `model_ref_id`, `brand_ref_id`, `seller_ref_id`, `buyer_as_company_ref_id`, `branch_ref_id`, `quantity`, `allowPartialBrokery`, `brokery_details_json`, `broker_ref_id`, `broker_type_ref_id`, `brokery_value`, `is_multi_on_account`, `on_account_details_json`, `on_account_ref_id`, `on_account_type_ref_id`, `on_account_value`, `on_account_table_ref_id`, `purchase_price`, `market_price`, `term_ref_id`, `term_days`, `term_date`, `packing_ref_id`, `remarks`, `delivery_details_json`, `delivery_date`, `delivery_from`, `delivery_quantity`, `delivery_date_nested`, `delivery_from_nested`, `delivery_quantity_nested`, `allowSukri`, `sukriType`, `sukriRatio`, `sukriFixed`, `status`, `oldStatus`, `quantity_close`, `payment_close`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, 'PO-0363-2021', '31-03-2022', '413', '3', '8', '1', NULL, NULL, '314', '2', '', '4680', NULL, '{\"broker_ref_id\":{\"1\":\"220\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":500}}', '220', '4', '500', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":4680},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '4680', NULL, '166', '', '5', '', '11-05-2022', '2', 'Payment Term ', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'pending', NULL, NULL, NULL, '2022-05-11', '11:01:14 AM', '4', '2022-05-23', '11:57:58 AM', '4'),
(2, 'PO-0132-2022', '25-04-2022', '474', '2', '1', '1', NULL, NULL, '397', '2', '', '54000', NULL, '{\"broker_ref_id\":{\"1\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":4000}}', '2', '4', '4000', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":54000},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '54000', NULL, '253', '', '5', '', '11-05-2022', '3', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', 'partial', NULL, NULL, '2022-05-11', '11:20:28 AM', '4', '2022-06-04', '03:43:21 PM', '1'),
(3, 'PO-0135-2022', '30-04-2022', '475', '1', '5', '13', NULL, NULL, '454', '2', '', '81000', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":81000},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '81000', NULL, '96.5', '', '5', '', '12-05-2022', '3', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'pending', NULL, NULL, NULL, '2022-05-12', '11:27:53 AM', '4', '2022-05-23', '12:00:26 PM', '4'),
(4, 'PO-0004-2022', '12-05-2022', '475', '1', '5', '13', NULL, NULL, '455', '2', '', '131620', NULL, '{\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":10000},\"broker_ref_id\":{\"1\":\"2\"}}', '2', '4', '10000', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":131620},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '131620', NULL, '96', '', '5', '', '12-05-2022', '3', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, 'true', NULL, '2022-05-12', '11:33:54 AM', '4', '2022-05-20', '11:17:15 AM', '4'),
(5, 'PO-0137-2022', '07-05-2022', '476', '1', '5', '13', NULL, NULL, '455', '2', '', '54000', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":54000},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '54000', NULL, '97.25', '', '5', '', '12-05-2022', '3', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'pending', NULL, NULL, NULL, '2022-05-12', '11:44:02 AM', '4', '2022-05-24', '10:24:54 AM', '4'),
(6, 'PO-0006-2022', '09-05-2022', '477', '2', '1', '4', NULL, NULL, '302', '2', '', '24000', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":24000},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '24000', NULL, '220', NULL, '8', NULL, '12-05-2022', '1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, NULL, NULL, '2022-05-12', '11:48:16 AM', '4', NULL, NULL, NULL),
(7, 'PO-0140-2022', '09-05-2022', '478', '1', '5', '13', NULL, NULL, '455', '2', '', '32080', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":32080},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '32080', NULL, '98', '', '5', '', '09-05-2022', '3', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, 'true', NULL, '2022-05-12', '11:50:35 AM', '4', '2022-05-24', '10:28:34 AM', '4'),
(8, 'PO-0008-2022', '09-05-2022', '479', '1', '5', '13', NULL, NULL, '455', '2', '', '32770', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":32770},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '32770', NULL, '98', '', '5', '', '09-05-2022', '3', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, 'true', NULL, '2022-05-12', '11:54:15 AM', '4', '2022-05-21', '10:46:28 AM', '4'),
(9, 'PO-0139-2022', '09-05-2022', '475', '1', '5', '13', NULL, NULL, '455', '2', '', '32350', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":32350},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '32350', NULL, '97.5', '', '5', '', '12-05-2022', '3', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, 'true', NULL, '2022-05-12', '11:59:52 AM', '4', '2022-05-24', '11:37:56 AM', '4'),
(10, 'PO-0010-2022', '09-05-2022', '484', '2', '2', '1', NULL, NULL, '302', '2', '', '135050', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":135050},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '135050', NULL, '219', NULL, '5', NULL, '09-05-2022', '3', '2FCL Saleem Tasbi, 2FCL Classic Broker, 1FCL Self', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, NULL, NULL, '2022-05-21', '10:39:52 AM', '4', NULL, NULL, NULL),
(11, 'PO-0011-2022', '21-05-2022', '485', '6', '13', '18', NULL, NULL, '374', '2', '', '5000', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":5000},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '5000', NULL, '152', NULL, '5', NULL, '21-05-2022', '2', '6080/40 ,  Payment Cash', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, 'true', NULL, '2022-05-21', '10:53:16 AM', '4', NULL, NULL, NULL),
(12, 'PO-0012-2022', '21-05-2022', '461', '7', '22', '19', NULL, NULL, '324', '2', '', '978', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":978},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '978', NULL, '315', NULL, '7', '10-15', '', '4', '12600/40', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, NULL, NULL, '2022-05-21', '11:08:08 AM', '4', NULL, NULL, NULL),
(13, 'PO-0013-2022', '21-05-2022', '461', '7', '22', '19', NULL, NULL, '324', '2', '', '397.5', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":397.5},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '397.5', NULL, '255', NULL, '7', '10-15', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, NULL, NULL, '2022-05-21', '11:10:26 AM', '4', NULL, NULL, NULL),
(14, 'PO-0014-2022', '21-05-2022', '461', '7', '22', '19', NULL, NULL, '218', '2', '', '360', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":360},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '360', NULL, '405', NULL, '7', '20-25', '', '4', '16200/40', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, NULL, NULL, '2022-05-21', '11:29:01 AM', '4', NULL, NULL, NULL),
(15, 'PO-0015-2022', '21-05-2022', '461', '7', '22', '19', NULL, NULL, '218', '2', '', '200', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":200},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '200', NULL, '407.5', NULL, '7', '20-25', '', '5', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, NULL, NULL, '2022-05-21', '11:33:05 AM', '4', NULL, NULL, NULL),
(16, 'PO-0016-2022', '16-05-2022', '487', '6', '13', '5', NULL, NULL, '252', '2', '', '32170', NULL, '{\"broker_ref_id\":{\"1\":\"35\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":2500}}', '35', '4', '2500', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":32170},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '32170', NULL, '141.5', NULL, '5', NULL, '21-05-2022', '2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, 'true', NULL, '2022-05-21', '11:48:12 AM', '4', NULL, NULL, NULL),
(17, 'PO-0149-2022', '16-05-2022', '475', '1', '5', '13', NULL, NULL, '455', '2', '', '32000', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":32000},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '32000', NULL, '107.5', '', '8', '', '16-05-2022', '2', 'Advance 23-05-22 Payment', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'pending', NULL, NULL, NULL, '2022-05-21', '11:58:22 AM', '4', '2022-05-24', '10:31:36 AM', '4'),
(19, 'PO-0150-2022', '16-05-2022', '494', '6', '14', '5', NULL, NULL, '314', '2', '', '31075', NULL, '{\"broker_ref_id\":{\"1\":\"220\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":2500}}', '220', '4', '2500', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":31075},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '31075', NULL, '142', NULL, '5', NULL, '16-05-2022', '2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, NULL, NULL, '2022-05-24', '10:35:31 AM', '4', NULL, NULL, NULL),
(20, 'PO-0151-2022', '17-05-2022', '493', '6', '14', '13', NULL, NULL, '414', '2', '', '72000', NULL, '{\"broker_ref_id\":{\"1\":\"465\"},\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '465', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":72000},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '72000', NULL, '109', '', '5', '', '16-05-2022', '2', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, 'true', NULL, '2022-05-24', '10:38:17 AM', '4', '2022-05-27', '11:16:19 AM', '4'),
(21, 'PO-0152-2022', '19-05-2022', '495', '1', '6', '13', NULL, NULL, '414', '2', '', '72000', NULL, '{\"broker_ref_id\":{\"1\":\"465\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":2000}}', '465', '4', '2000', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":72000},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '72000', NULL, '107', NULL, '5', NULL, '16-05-2022', '2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'partial', NULL, NULL, NULL, '2022-05-24', '10:40:01 AM', '4', NULL, NULL, NULL),
(22, 'PO-0153-2022', '21-05-2022', '496', '6', '15', '5', NULL, NULL, '364', '2', '', '24660', NULL, '{\"broker_ref_id\":{\"1\":\"35\"},\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '35', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":24660},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '24660', NULL, '141.5', '', '5', '', '24-05-2022', '2', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, 'true', NULL, '2022-05-24', '10:48:16 AM', '4', '2022-05-24', '10:48:34 AM', '4'),
(23, 'PO-0154-2022', '27-05-2022', '376', '8', '23', '17', NULL, NULL, '207', '1', '', '2650', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":2650},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '2650', NULL, '187.5', NULL, '7', '10-12', '', '3', '7500/40', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, 'true', NULL, '2022-05-27', '10:25:31 AM', '4', NULL, NULL, NULL),
(24, 'PO-0155-2022', '25-05-2022', '498', '1', '5', '13', NULL, NULL, '497', '1', '', '123000', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":123000},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '123000', NULL, '107.75', NULL, '5', NULL, '27-05-2022', '3', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, NULL, NULL, '2022-05-27', '10:31:01 AM', '4', NULL, NULL, NULL),
(25, 'PO-0084-2022', '16-03-2022', '446', '11', '16', '9', NULL, NULL, '302', '1', '', '23920', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":23920},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '23920', NULL, '1', NULL, '5', NULL, '16-03-2022', '1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, NULL, NULL, '2022-05-27', '11:35:20 AM', '4', NULL, NULL, NULL),
(26, 'PO-0096-2022', '22-05-2022', '441', '11', '17', '11', NULL, NULL, '302', '2', '', '20880', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":20880},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '20880', NULL, '1', NULL, '5', NULL, '27-05-2022', '1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, NULL, NULL, '2022-05-27', '11:57:05 AM', '4', NULL, NULL, NULL),
(27, 'PO-0093-2022', '18-03-2022', '432', '8', '21', '17', NULL, NULL, '302', '1', '', '190', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":190},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '190', NULL, '1', NULL, '5', NULL, '28-05-2022', '1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, NULL, NULL, '2022-05-28', '10:37:07 AM', '4', NULL, NULL, NULL),
(28, 'PO-0094-2022', '03-06-2022', '191', '7', '22', '15', NULL, NULL, '74', '1', '', '12000', NULL, '{\"broker_ref_id\":{\"1\":\"37\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":4500}}', '37', '4', '4500', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":12000},\"on_account_of\":{\"1\":\"38\"}}', '38', '10', '12000', NULL, '12', NULL, '5', NULL, '03-06-2022', '5', 'df asdf asdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', 'partial', NULL, NULL, '2022-06-03', '04:41:42 PM', '1', '2022-06-03', '04:44:34 PM', '1'),
(29, 'PO-0095-2022', '03-06-2022', '191', '11', '18', '15', NULL, NULL, '136', '1', '', '12000', NULL, '{\"broker_ref_id\":{\"1\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":4500}}', '2', '4', '4500', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":12000},\"on_account_of\":{\"1\":\"34\"}}', '34', '10', '12000', NULL, '54', NULL, '5', NULL, '03-06-2022', '3', 'fgsdfg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, NULL, NULL, '2022-06-03', '05:11:15 PM', '1', NULL, NULL, NULL),
(30, 'PO-0097-2022', '03-06-2022', '188', '11', '18', '15', NULL, NULL, '74', '1', '', '12000', NULL, '{\"broker_ref_id\":{\"1\":\"465\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":4500}}', '465', '4', '4500', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":12000},\"on_account_of\":{\"1\":\"38\"}}', '38', '10', '12000', NULL, '34', NULL, '5', NULL, '03-06-2022', '4', 'dfgsdfg', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, NULL, NULL, '2022-06-03', '05:20:24 PM', '1', NULL, NULL, NULL),
(31, 'PO-0098-2022', '03-06-2022', '188', '11', '18', '18', NULL, NULL, '133', '1', '', '12000', NULL, '{\"broker_ref_id\":{\"1\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":4500}}', '2', '4', '4500', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":12000},\"on_account_of\":{\"1\":\"84\"}}', '84', '10', '12000', NULL, '34', NULL, '5', NULL, '03-06-2022', '4', 'asdasdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, NULL, NULL, '2022-06-03', '05:22:20 PM', '1', NULL, NULL, NULL),
(32, 'PO-0099-2022', '05-06-2022', '31', '12', '20', '19', NULL, NULL, '74', '1', '', '12000', NULL, '{\"broker_ref_id\":{\"1\":\"38\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":4500}}', '38', '4', '4500', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":12000},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '12000', NULL, '12', NULL, '5', NULL, '05-06-2022', '5', ' fsdf asf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', 'partial', NULL, NULL, '2022-06-05', '04:04:12 PM', '1', '2022-06-05', '04:14:33 PM', '1'),
(33, 'PO-0100-2022', '05-06-2022', '31', '12', '20', '19', NULL, NULL, '74', '1', '', '12000', NULL, '{\"broker_ref_id\":{\"1\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":4500}}', '2', '4', '4500', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":12000},\"on_account_of\":{\"1\":\"193\"}}', '193', '10', '12000', NULL, '12', NULL, '5', NULL, '05-06-2022', '5', 'fas fa', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', 'partial', NULL, NULL, '2022-06-05', '04:05:07 PM', '1', '2022-06-05', '04:14:39 PM', '1'),
(34, 'PO-0101-2022', '05-06-2022', '191', '12', '20', '19', NULL, NULL, '74', '1', '', '12000', NULL, '{\"broker_ref_id\":{\"1\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":4500}}', '2', '4', '4500', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":12000},\"on_account_of\":{\"1\":\"6\"}}', '6', '10', '12000', NULL, '12', NULL, '5', NULL, '05-06-2022', '5', 'asdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, NULL, NULL, '2022-06-05', '11:27:51 PM', '1', NULL, NULL, NULL),
(35, 'PO-0102-2022', '05-06-2022', '191', '12', '20', '19', NULL, NULL, '74', '1', '', '12000', NULL, '{\"broker_ref_id\":{\"1\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":4500}}', '2', '4', '4500', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":12000},\"on_account_of\":{\"1\":\"6\"}}', '6', '10', '12000', NULL, '12', NULL, '5', NULL, '05-06-2022', '5', 'asdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, NULL, NULL, '2022-06-05', '11:29:03 PM', '1', NULL, NULL, NULL),
(36, 'PO-0103-2022', '09-06-2022', '31', '12', '20', '16', NULL, NULL, '133', '1', '', '12000', NULL, '{\"broker_ref_id\":{\"1\":\"38\"},\"brokery_type_ref_id\":{\"1\":\"3\"},\"brokery\":{\"1\":0.5}}', '38', '3', '0.5', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":12000},\"on_account_of\":{\"1\":\"39\"}}', '39', '10', '12000', NULL, '45', NULL, '5', NULL, '09-06-2022', '3', ' fasdf ', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '', NULL, '10', NULL, 'partial', NULL, NULL, NULL, '2022-06-09', '07:22:06 PM', '1', NULL, NULL, NULL),
(37, 'PO-0104-2022', '10-06-2022', '31', '12', '20', '17', NULL, NULL, '136', '1', '', '1200', NULL, NULL, NULL, NULL, NULL, 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":1200},\"on_account_of\":{\"1\":\"6\"}}', '6', '10', '1200', NULL, '45', NULL, '5', NULL, '10-06-2022', '5', 'sfas df', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'received', NULL, NULL, NULL, '2022-06-10', '12:37:59 PM', '1', NULL, NULL, NULL),
(38, 'PO-0105-2022', '11-06-2022', '31', '12', '20', '19', NULL, NULL, '34', '1', '', '12000', 'true', '{\"broker_ref_id\":{\"1\":\"38\",\"2\":\"36\"},\"brokery_type_ref_id\":{\"1\":\"1\",\"2\":\"2\"},\"brokery\":{\"1\":10,\"2\":0.5}}', '38,36', '1,2', '10,0.5', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":12000},\"on_account_of\":{\"1\":\"33\"}}', '33', '10', '12000', NULL, '45', '', '5', '', '11-06-2022', '4', 'csdfgdsfg vsdfg sdfg ', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', '1', '12', '1500', 'partial', NULL, NULL, NULL, '2022-06-11', '04:04:59 PM', '1', '2022-06-12', '11:26:32 PM', '1'),
(39, 'PO-0106-2022', '29-06-2022', '31', '12', '20', '19', NULL, NULL, '34', '1', '', '12000', 'true', '{\"broker_ref_id\":{\"1\":\"38\",\"2\":\"195\"},\"brokery_type_ref_id\":{\"1\":\"2\",\"2\":\"3\"},\"brokery\":{\"1\":0.5,\"2\":1}}', '38,195', '2,3', '0.5,1', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":12000},\"on_account_of\":{\"1\":\"6\"}}', '6', '10', '12000', NULL, '12', NULL, '5', NULL, '29-06-2022', '5', 'asdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', '1', '10', '0', 'received', NULL, NULL, NULL, '2022-06-29', '09:15:17 PM', '1', NULL, NULL, NULL),
(40, 'PO-0107-2022', '29-06-2022', '31', '12', '20', '19', NULL, NULL, '34', '1', '', '12000', 'true', '{\"broker_ref_id\":{\"1\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"3\"},\"brokery\":{\"1\":1}}', '2', '3', '1', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":12000},\"on_account_of\":{\"1\":\"6\"}}', '6', '10', '12000', NULL, '12', '', '5', '', '29-06-2022', '5', '1234', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', '1', '10', '0', 'received', NULL, NULL, NULL, '2022-06-29', '09:26:17 PM', '1', '2022-06-30', '12:05:05 AM', '1'),
(41, 'PO-0108-2022', '30-06-2022', '31', '12', '20', '19', NULL, NULL, '34', '1', '', '12000', 'true', '{\"broker_ref_id\":{\"1\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"3\"},\"brokery\":{\"1\":1}}', '2', '3', '1', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":12000},\"on_account_of\":{\"1\":\"6\"}}', '6', '10', '12000', NULL, '12', NULL, '5', NULL, '30-06-2022', '5', 'asdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', '1', '10', '0', 'partial', NULL, NULL, NULL, '2022-06-30', '12:06:39 AM', '1', NULL, NULL, NULL),
(42, 'PO-0109-2022', '30-06-2022', '31', '12', '20', '19', NULL, NULL, '34', '1', '', '12000', 'true', '{\"broker_ref_id\":{\"1\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":5000}}', '2', '4', '5000', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":12000},\"on_account_of\":{\"1\":\"6\"}}', '6', '10', '12000', NULL, '12', NULL, '5', NULL, '30-06-2022', '5', 'cvcv', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', '1', '10', '0', 'partial', NULL, NULL, NULL, '2022-06-30', '12:57:35 AM', '1', NULL, NULL, NULL),
(43, 'PO-0110-2022', '30-06-2022', '31', '12', '20', '19', NULL, NULL, '34', '1', '', '2000', 'true', '{\"broker_ref_id\":{\"1\":\"38\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":5000}}', '38', '4', '5000', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":2000},\"on_account_of\":{\"1\":\"6\"}}', '6', '10', '2000', NULL, '10', NULL, '5', NULL, '30-06-2022', '5', 'asdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', '1', '10', '0', 'received', NULL, NULL, NULL, '2022-06-30', '10:38:41 PM', '1', NULL, NULL, NULL),
(44, 'PO-0111-2022', '30-06-2022', '31', '12', '20', '19', NULL, NULL, '34', '1', '', '2000', 'true', '{\"broker_ref_id\":{\"1\":\"38\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":5000}}', '38', '4', '5000', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":2000},\"on_account_of\":{\"1\":\"6\"}}', '6', '10', '2000', NULL, '10', NULL, '5', NULL, '30-06-2022', '5', 'asdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', '1', '10', '0', 'partial', NULL, NULL, NULL, '2022-06-30', '10:45:10 PM', '1', NULL, NULL, NULL),
(45, 'PO-0112-2022', '30-06-2022', '31', '12', '20', '19', NULL, NULL, '34', '1', '', '2000', 'true', '{\"broker_ref_id\":{\"1\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":5000}}', '2', '4', '5000', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":2000},\"on_account_of\":{\"1\":\"6\"}}', '6', '10', '2000', NULL, '10', NULL, '5', NULL, '30-06-2022', '5', 'adsf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', '1', '10', '0', 'received', NULL, NULL, NULL, '2022-06-30', '11:16:45 PM', '1', NULL, NULL, NULL),
(46, 'PO-0113-2022', '30-06-2022', '31', '12', '20', '19', NULL, NULL, '34', '1', '', '2000', 'true', '{\"broker_ref_id\":{\"1\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":5000}}', '2', '4', '5000', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":2000},\"on_account_of\":{\"1\":\"6\"}}', '6', '10', '2000', NULL, '10', NULL, '5', NULL, '30-06-2022', '5', 'asdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', '1', '10', '0', 'received', 'partial', NULL, NULL, '2022-06-30', '11:17:17 PM', '1', '2022-07-01', '01:14:37 AM', '1'),
(47, 'PO-0114-2022', '01-07-2022', '31', '12', '20', '19', NULL, NULL, '34', '1', '', '2000', 'true', '{\"broker_ref_id\":{\"1\":\"38\",\"2\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"3\",\"2\":\"4\"},\"brokery\":{\"1\":0.5,\"2\":5000}}', '38,2', '3,4', '0.5,5000', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":2000},\"on_account_of\":{\"1\":\"6\"}}', '6', '10', '2000', NULL, '10', NULL, '5', NULL, '01-07-2022', '5', 'asdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', '1', '10', '0', 'received', 'partial', NULL, NULL, '2022-07-01', '01:17:05 AM', '1', '2022-07-01', '01:27:45 AM', '1'),
(48, 'PO-0115-2022', '01-07-2022', '31', '12', '20', '19', NULL, NULL, '34', '1', '', '2000', 'true', '{\"broker_ref_id\":{\"1\":\"38\",\"2\":\"36\",\"3\":\"195\",\"4\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"4\",\"2\":\"4\",\"3\":\"3\",\"4\":\"4\"},\"brokery\":{\"1\":5000,\"2\":5000,\"3\":0.5,\"4\":5000}}', '38,36,195,2', '4,4,3,4', '5000,5000,0.5,5000', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":2000},\"on_account_of\":{\"1\":\"6\"}}', '6', '10', '2000', NULL, '10', NULL, '5', NULL, '01-07-2022', '5', 'asdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', '1', '10', '0', 'received', 'partial', NULL, NULL, '2022-07-01', '01:29:29 AM', '1', '2022-07-01', '01:50:47 AM', '1'),
(49, 'PO-0116-2022', '01-07-2022', '31', '12', '20', '19', NULL, NULL, '34', '1', '', '2000', 'true', '{\"broker_ref_id\":{\"1\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":5000}}', '2', '4', '5000', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":2000},\"on_account_of\":{\"1\":\"6\"}}', '6', '10', '2000', NULL, '10', NULL, '5', NULL, '01-07-2022', '5', 'asdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', '1', '10', '0', 'received', 'partial', NULL, NULL, '2022-07-01', '01:53:50 AM', '1', '2022-07-01', '01:55:30 AM', '1'),
(50, 'PO-0117-2022', '01-07-2022', '31', '12', '20', '19', NULL, NULL, '34', '1', '', '2000', '', '{\"broker_ref_id\":{\"1\":\"38\"},\"brokery_type_ref_id\":{\"1\":\"3\"},\"brokery\":{\"1\":0.5}}', '38', '3', '0.5', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":2000},\"on_account_of\":{\"1\":\"6\"}}', '6', '10', '2000', NULL, '10', NULL, '5', NULL, '01-07-2022', '5', 'asdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', '1', '10', '0', 'received', NULL, NULL, NULL, '2022-07-01', '01:57:04 AM', '1', NULL, NULL, NULL),
(51, 'PO-0118-2022', '05-07-2022', '31', '12', '20', '19', NULL, NULL, '34', '1', '', '12000', 'true', '{\"broker_ref_id\":{\"1\":\"38\",\"2\":\"35\"},\"brokery_type_ref_id\":{\"1\":\"3\",\"2\":\"3\"},\"brokery\":{\"1\":0.5,\"2\":0.7}}', '38,35', '3,3', '0.5,0.7', 'true', '{\"on_account_type\":{\"1\":\"10\"},\"on_account_percent_or_amount\":{\"1\":12000},\"on_account_of\":{\"1\":\"6\"}}', '6', '10', '12000', NULL, '10', NULL, '5', NULL, '05-07-2022', '5', 'zsf asdfasdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', '1', '10', '0', 'pending', NULL, NULL, NULL, '2022-07-05', '02:54:26 PM', '1', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bi_por`
--

CREATE TABLE `bi_por` (
  `id` int(11) NOT NULL,
  `gj_ref_id` text DEFAULT NULL,
  `gj_entry_all_debit_ref_ids` text DEFAULT NULL,
  `gj_entry_all_credit_ref_ids` text DEFAULT NULL,
  `gj_entry_desc_ref_id` text DEFAULT NULL,
  `po_ref_id` text DEFAULT NULL,
  `por_date` text DEFAULT NULL,
  `receiving_mode` text DEFAULT NULL,
  `godown_ref_id` text DEFAULT NULL,
  `no_of_bags` text DEFAULT NULL,
  `truck_number` text DEFAULT NULL,
  `loader_ref_id` text DEFAULT NULL,
  `transporter_ref_id` text DEFAULT NULL,
  `eachBrokery` text DEFAULT NULL,
  `totalBrokery` text DEFAULT NULL,
  `isSukriEdit` text DEFAULT NULL,
  `sukri` text DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `lot_details_json` text DEFAULT NULL,
  `lot_ref_id` text DEFAULT NULL,
  `lot_quantity` text DEFAULT NULL,
  `cross_sor_quantity` text DEFAULT NULL,
  `cross_so_ref_id` text DEFAULT NULL,
  `cross_sor_ref_id` text DEFAULT NULL,
  `cross_by` text DEFAULT NULL,
  `status` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bi_por`
--

INSERT INTO `bi_por` (`id`, `gj_ref_id`, `gj_entry_all_debit_ref_ids`, `gj_entry_all_credit_ref_ids`, `gj_entry_desc_ref_id`, `po_ref_id`, `por_date`, `receiving_mode`, `godown_ref_id`, `no_of_bags`, `truck_number`, `loader_ref_id`, `transporter_ref_id`, `eachBrokery`, `totalBrokery`, `isSukriEdit`, `sukri`, `remarks`, `lot_details_json`, `lot_ref_id`, `lot_quantity`, `cross_sor_quantity`, `cross_so_ref_id`, `cross_sor_ref_id`, `cross_by`, `status`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, '1', '1', '2', '1', '6', '09-05-2022', 'by_godown', '13', '940', '-', '3', '1', '', '', '', '', '', '{\"quantity\":{\"1\":24000},\"lot_ref_id\":{\"1\":\"2\"}}', '2', '24000', NULL, NULL, NULL, NULL, NULL, '2022-05-20', '10:21:51 AM', '4', NULL, NULL, NULL),
(2, '2', '3', '4,5,6', '3', '2', '09-05-2022', 'by_so', NULL, NULL, 'TKH-866', '2', '2', '1986.6666666666665', '1986.6666666666665', '', '198.67', '', NULL, NULL, NULL, '26820', '1', '1', 'po', NULL, '2022-05-20', '10:41:55 AM', '4', NULL, NULL, NULL),
(3, '4', '9', '10,11,12', '9', '2', '09-05-2022', 'by_so', NULL, NULL, 'LS-7500', '2', '2', '1988.5185185185185', '1988.5185185185185', '', '198.85', '', NULL, NULL, NULL, '26845', '1', '2', 'po', NULL, '2022-05-20', '10:42:55 AM', '4', NULL, NULL, NULL),
(4, '10', '25', '26', '25', '7', '16-05-2022', 'by_so', NULL, '300', 'JU-9595', '1', '1', '', '', '', '', '', NULL, NULL, NULL, '14560', '3', '3', 'po', NULL, '2022-05-21', '10:20:54 AM', '4', NULL, NULL, NULL),
(5, '15', '37', '38', '37', '7', '17-05-2022', 'by_so', NULL, '220', 'JT-4136', '1', '1', '', '', '', '', '', NULL, NULL, NULL, '10330', '3', '4', 'po', NULL, '2022-05-21', '10:22:28 AM', '4', NULL, NULL, NULL),
(6, '43', '95', '96', '95', '10', '09-05-2022', 'by_godown', '13', '', 'LY-456', '4', '1', '', '', '', '', '', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":135050}}', '2', '135050', NULL, NULL, NULL, NULL, NULL, '2022-05-21', '10:43:50 AM', '4', NULL, NULL, NULL),
(7, '49', '107', '108', '107', '8', '12-05-2022', 'by_so', NULL, '670', 'TKV-550', '1', '1', '', '', '', '', '', NULL, NULL, NULL, '32770', '4', '5', 'po', NULL, '2022-05-21', '10:49:18 AM', '4', NULL, NULL, NULL),
(8, '63', '137', '138', '137', '11', '12-05-2022', 'by_so', NULL, '100', 'YU-25', '1', '2', '', '', '', '', '', NULL, NULL, NULL, '5000', '5', '6', 'po', NULL, '2022-05-21', '10:56:08 AM', '4', NULL, NULL, NULL),
(9, '86', '185', '186', '185', '12', '12-05-2022', 'by_godown', '12', '25', 'XYZ-52', '1', '1', '', '', '', '', '', '{\"lot_ref_id\":{\"1\":\"3\"},\"quantity\":{\"1\":978}}', '3', '978', NULL, NULL, NULL, NULL, NULL, '2022-05-21', '11:13:25 AM', '4', NULL, NULL, NULL),
(10, '95', '205', '206', '205', '13', '12-05-2022', 'by_so', NULL, '10', 'LU-520', '1', '1', '', '', '', '', '', NULL, NULL, NULL, '397.5', '6', '7', 'so', NULL, '2022-05-21', '11:17:20 AM', '4', NULL, NULL, NULL),
(11, '109', '233', '234', '233', '14', '14-05-2022', 'by_godown', '12', '8', 'Lu-95', '1', '1', '', '', '', '', '', '{\"lot_ref_id\":{\"1\":\"3\"},\"quantity\":{\"1\":360}}', '3', '360', NULL, NULL, NULL, NULL, NULL, '2022-05-21', '11:30:03 AM', '4', NULL, NULL, NULL),
(12, '118', '253', '254', '253', '15', '16-05-2022', 'by_so', NULL, '5', 'LU-51', '1', '1', '', '', '', '', '', NULL, NULL, NULL, '200', '7', '8', 'so', NULL, '2022-05-21', '11:35:58 AM', '4', NULL, NULL, NULL),
(13, '132', '281', '282,283,284', '281', '16', '18-05-2022', 'by_so', NULL, '720', 'SBB-645', '1', '1', '2500', '2500', '', '250', '', NULL, NULL, NULL, '32170', '8', '9', 'po', NULL, '2022-05-21', '11:53:13 AM', '4', NULL, NULL, NULL),
(14, '149', '321', '322,323,324', '321', '4', '08-05-2022', 'by_so', NULL, '', 'GLT-7732', '1', '1', '1973.8641543838323', '1973.8641543838323', '', '197', '', NULL, NULL, NULL, '25980', '2', '10', 'po', NULL, '2022-05-21', '05:33:46 PM', '5', NULL, NULL, NULL),
(16, '172', '391', '392,393,394', '391', '4', '08-05-2022', 'by_so', NULL, '', 'TKZ-477', '1', '1', '2064.2759459048775', '2064.2759459048775', '', '206', '', NULL, NULL, NULL, '27170', '2', '12', 'po', NULL, '2022-05-23', '10:42:22 AM', '4', NULL, NULL, NULL),
(17, '174', '399', '400,401,402', '399', '4', '08-05-2022', 'by_so', NULL, '', 'GLT-8421', '1', '1', '1943.4736362254978', '1943.4736362254978', '', '194', '', NULL, NULL, NULL, '25580', '2', '13', 'po', NULL, '2022-05-23', '10:43:03 AM', '4', NULL, NULL, NULL),
(18, '177', '409', '410,411,412', '409', '4', '08-05-2022', 'by_so', NULL, '', 'TKF-065', '1', '1', '2037.684242516335', '2037.684242516335', '', '204', '', NULL, NULL, NULL, '26820', '2', '14', 'po', NULL, '2022-05-23', '10:46:25 AM', '4', NULL, NULL, NULL),
(19, '179', '419', '420,421,422', '419', '4', '08-05-2022', 'by_so', NULL, '', 'TKT-456', '1', '1', '1980.7020209694574', '1980.7020209694574', '', '198', '', NULL, NULL, NULL, '26070', '2', '15', 'po', NULL, '2022-05-23', '10:47:36 AM', '4', NULL, NULL, NULL),
(20, '295', '671', '672', '671', '7', '17-05-2022', 'by_so', NULL, '147', 'JT-4136', '1', '1', '', '', '', '', '', NULL, NULL, NULL, '7190', '3', '16', 'po', NULL, '2022-05-26', '10:39:17 AM', '4', NULL, NULL, NULL),
(21, '297', '677', '678', '677', '9', '12-05-2022', 'by_so', NULL, '660', 'EX-2253', '1', '1', '', '', '', '', '', NULL, NULL, NULL, '32350', '15', '17', 'po', NULL, '2022-05-26', '10:45:30 AM', '4', NULL, NULL, NULL),
(22, '305', '701', '702', '701', '20', '18-05-2022', 'by_so', NULL, '1440', '00', '1', '1', '0', '', '', '0', '', NULL, NULL, NULL, '72000', '18', '21', 'po', NULL, '2022-05-27', '11:18:28 AM', '4', NULL, NULL, NULL),
(23, '308', '709', '710,711,712', '709', '19', '20-05-2022', 'by_so', NULL, '615', 'SBB-645', '1', '1', '2500', '2500', '', '250', '', NULL, NULL, NULL, '31075', '17', '22', 'so', NULL, '2022-05-27', '11:20:20 AM', '4', NULL, NULL, NULL),
(24, '309', '713', '714', '713', '25', '16-03-2022', 'by_godown', '2', '960', '00', '1', '3', '', '', '', '', '', '{\"lot_ref_id\":{\"1\":\"4\"},\"quantity\":{\"1\":23920}}', '4', '23920', NULL, NULL, NULL, NULL, NULL, '2022-05-27', '11:37:01 AM', '4', NULL, NULL, NULL),
(25, '312', '719', '720', '719', '26', '22-03-2022', 'by_godown', '2', '840', '00', '4', '3', '', '', '', '', '', '{\"lot_ref_id\":{\"1\":\"5\"},\"quantity\":{\"1\":20880}}', '5', '20880', NULL, NULL, NULL, NULL, NULL, '2022-05-27', '11:58:44 AM', '4', NULL, NULL, NULL),
(26, '325', '747', '748', '747', '27', '18-03-2022', 'by_godown', '12', '', '000', '1', '1', '', '', '', '', '', '{\"lot_ref_id\":{\"1\":\"6\"},\"quantity\":{\"1\":190}}', '6', '190', NULL, NULL, NULL, NULL, NULL, '2022-05-28', '10:38:49 AM', '4', NULL, NULL, NULL),
(27, '333', '771', '772', '771', '22', '21-05-2022', 'by_so', NULL, '473', 'E-7781', '1', '1', '0', '', '', '0', '', NULL, NULL, NULL, '24660', '23', '25', 'po', NULL, '2022-05-28', '11:25:52 AM', '4', NULL, NULL, NULL),
(28, '337', '779', '780', '779', '23', '24-05-2022', 'by_so', NULL, '250', '00', '1', '1', '', '', '', '', '', NULL, NULL, NULL, '2650', '26', '26', 'po', NULL, '2022-05-28', '11:26:37 AM', '4', NULL, NULL, NULL),
(29, '341', '793', '794,795,796', '793', '28', '03-06-2022', 'by_godown', '13', '450', 'TR-456', '3', '3', '4312.500000000001', '4312.500000000001', '', '431', 'sdf sadfsdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":11500}}', '2', '11500', '', '', '', NULL, NULL, '2022-06-03', '04:43:44 PM', '1', '2022-06-03', '04:44:11 PM', '1'),
(30, '343', '800', '801,802,803', '800', '29', '03-06-2022', 'by_godown', '12', '45', 'TR0485', '4', '3', '4500', '4500', '', '450', 'sdasfasd', '{\"lot_ref_id\":{\"1\":\"3\"},\"quantity\":{\"1\":12000}}', '3', '12000', NULL, NULL, NULL, NULL, NULL, '2022-06-03', '05:16:26 PM', '1', NULL, NULL, NULL),
(31, '344', '804', '805,806,807', '804', '30', '03-06-2022', 'by_godown', '13', '45', 'TR-4789', '4', '3', '4500', '4500', '', '450', 'fwserqwer', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":12000}}', '2', '12000', NULL, NULL, NULL, NULL, NULL, '2022-06-03', '05:20:51 PM', '1', NULL, NULL, NULL),
(32, '345', '842', '843,844,845', '842', '31', '03-06-2022', 'by_godown', '13', '7896', '345', '4', '3', '4500', '4500', '', '450', 'fgsdfg', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":12000}}', '2', '12000', '', '', '', NULL, NULL, '2022-06-03', '05:22:45 PM', '1', '2022-06-03', '07:00:59 PM', '1'),
(33, '346', '816', '817', '816', '24', '03-06-2022', 'by_godown', '13', '4560', 'TR-4579', '3', '3', '', '', '', '', '', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":123000}}', '2', '123000', NULL, NULL, NULL, NULL, NULL, '2022-06-03', '05:45:30 PM', '1', NULL, NULL, NULL),
(34, '355', '869', '870,871,872', '869', '32', '05-06-2022', 'by_godown', '13', '120', '123', '4', '3', '4312.500000000001', '4312.500000000001', '', '431', '', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":11500}}', '2', '11500', NULL, NULL, NULL, NULL, NULL, '2022-06-05', '04:05:41 PM', '1', NULL, NULL, NULL),
(35, '356', '873', '874,875,876', '873', '33', '05-06-2022', 'by_godown', '13', '120', '123', '4', '3', '4312.500000000001', '4312.500000000001', '', '431', 'sddf asdfa', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":11500}}', '2', '11500', NULL, NULL, NULL, NULL, NULL, '2022-06-05', '04:06:19 PM', '1', NULL, NULL, NULL),
(36, '359', '883', '884,885,886', '883', '34', '05-06-2022', 'by_godown', '13', '120', 'TR-123', '4', '3', '4500', '4500', '', '450', 'asdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":12000}}', '2', '12000', NULL, NULL, NULL, NULL, NULL, '2022-06-05', '11:29:46 PM', '1', NULL, NULL, NULL),
(37, '360', '887', '888,889,890', '887', '35', '05-06-2022', 'by_godown', '13', '120', 'TR-123', '4', '3', '4312.500000000001', '4312.500000000001', '', '431', 'asdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":11500}}', '2', '11500', NULL, NULL, NULL, NULL, NULL, '2022-06-05', '11:30:44 PM', '1', NULL, NULL, NULL),
(38, '366', '908', '909,910', '908', '36', '09-06-2022', 'by_godown', '13', '450', 'TR-123', '4', '3', '270', '270', '', '', 'sd fasdf asf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":1200}}', '2', '1200', '', '', '', NULL, NULL, '2022-06-09', '08:13:44 PM', '1', '2022-06-09', '08:56:19 PM', '1'),
(39, '367', '915', '916,917,918', '915', '35', '05-07-2022', 'by_godown', '13', '', '321', '3', '3', '187.49999999999997', '187.49999999999997', '', '19', 'ffffffff', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":500}}', '2', '500', '', '', '', NULL, NULL, '2022-06-09', '08:57:34 PM', '1', '2022-06-10', '12:37:13 PM', '1'),
(40, '368', '921', '922', '921', '37', '10-06-2022', 'by_godown', '13', '450', '234234', '4', '3', '', '', '', '', '', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":1200}}', '2', '1200', '', '', '', NULL, NULL, '2022-06-10', '12:38:44 PM', '1', '2022-06-10', '12:39:00 PM', '1'),
(41, '369', '927', '928,929,930', '927', '21', '10-06-2022', 'by_godown', '13', '', 'trasdf', '4', '3', '13.88888888888889', '13.88888888888889', '', '1', 'asdf', '{\"quantity\":{\"1\":500},\"lot_ref_id\":{\"1\":\"2\"}}', '2', '500', '', '', '', NULL, NULL, '2022-06-10', '12:40:26 PM', '1', '2022-06-10', '12:40:46 PM', '1'),
(42, '370', '960', '961,962,963,964', '960', '38', '12-06-2022', 'by_godown', '13', '450', 'TR-456', '4', '3', '4500,500', '5000', '', '600', '32321321dfdfdffd', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":1000}}', '2', '1000', '', '', '', NULL, NULL, '2022-06-12', '11:26:44 PM', '1', '2022-06-13', '12:15:05 AM', '1'),
(43, '371', '965', '966,967,968,969', '965', '39', '01-06-2022', 'by_godown', '13', '100', 'TR-123', '4', '3', '3000,720', '3720', '', '372', 'asdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":6000}}', '2', '6000', NULL, NULL, NULL, NULL, NULL, '2022-06-29', '11:57:58 PM', '1', NULL, NULL, NULL),
(44, '372', '970', '971,972,973,974', '970', '39', '01-06-2022', 'by_godown', '13', '100', 'TR-123', '4', '3', '3000,720', '3720', '', '372', 'asdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":6000}}', '2', '6000', NULL, NULL, NULL, NULL, NULL, '2022-06-29', '11:58:39 PM', '1', NULL, NULL, NULL),
(45, '373', '975', '976,977,978', '975', '40', '01-06-2022', 'by_godown', '13', '100', 'TR-123', '4', '3', '1440', '1440', '', '144', 'asdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":12000}}', '2', '12000', NULL, NULL, NULL, NULL, NULL, '2022-06-30', '12:07:35 AM', '1', NULL, NULL, NULL),
(46, '374', '979', '980,981,982', '979', '41', '01-06-2022', 'by_godown', '13', '100', 'TR-123', '4', '3', '1320', '1320', '', '132', 'asdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":11000}}', '2', '11000', NULL, NULL, NULL, NULL, NULL, '2022-06-30', '12:08:52 AM', '1', NULL, NULL, NULL),
(48, '381', '1025', '1026,1027,1028', '1025', '43', '30-06-2022', 'by_godown', '13', '100', 'TR-123', '4', '3', '5000', '5000', '', '500', 'asdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":2000}}', '2', '2000', '', '', '', NULL, NULL, '2022-06-30', '10:43:07 PM', '1', '2022-06-30', '11:06:15 PM', '1'),
(49, '382', '1029', '1030,1031,1032', '1029', '44', '30-06-2022', 'by_godown', '13', '100', 'TR-123', '4', '3', '2500', '2500', '', '250', 'asdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":1000}}', '2', '1000', '', '', '', NULL, NULL, '2022-06-30', '10:45:39 PM', '1', '2022-06-30', '11:12:40 PM', '1'),
(50, '383', '1033', '1034,1035,1036', '1033', '45', '30-06-2022', 'by_godown', '13', '100', 'TR-123', '4', '3', '5000', '5000', '', '500', 'asdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":2000}}', '2', '2000', NULL, NULL, NULL, NULL, NULL, '2022-06-30', '11:17:54 PM', '1', NULL, NULL, NULL),
(51, '384', '1037', '1038,1039,1040', '1037', '46', '30-06-2022', 'by_godown', '13', '100', 'TR-123', '4', '3', '2500', '2500', '', '250', 'asdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":1000}}', '2', '1000', NULL, NULL, NULL, NULL, NULL, '2022-06-30', '11:20:25 PM', '1', NULL, NULL, NULL),
(52, '391', '1063', '1064,1065,1066,1067', '1063', '47', '01-07-2022', 'by_godown', '13', '100', '1234', '4', '3', '50,2500', '2550', '', '255', 'asdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":1000}}', '2', '1000', NULL, NULL, NULL, NULL, NULL, '2022-07-01', '01:17:42 AM', '1', NULL, NULL, NULL),
(53, '394', '1074', '1075,1076,1077,1078,1079,1080', '1074', '48', '01-07-2022', 'by_godown', '13', '100', 'TR-123', '4', '3', '2500,2500,50,2500', '7550', '', '755', '', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":1000}}', '2', '1000', NULL, NULL, NULL, NULL, NULL, '2022-07-01', '01:30:42 AM', '1', NULL, NULL, NULL),
(54, '396', '1087', '1088,1089,1090', '1087', '49', '01-07-2022', 'by_godown', '13', '100', 'TR-123', '4', '3', '2500', '2500', '', '250', 'asdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":1000}}', '2', '1000', NULL, NULL, NULL, NULL, NULL, '2022-07-01', '01:54:30 AM', '1', NULL, NULL, NULL),
(55, '398', '1094', '1095', '1094', '50', '01-07-2022', 'by_godown', '13', '199', 'TR-123', '4', '3', '50', '50', '', '5', 'asdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":1000}}', '2', '1000', NULL, NULL, NULL, NULL, NULL, '2022-07-01', '01:57:48 AM', '1', NULL, NULL, NULL),
(56, '399', '1098', '1099', '1098', '50', '01-07-2022', 'by_godown', '13', '100', 'wer', '4', '3', '25', '25', '', '2.5', 'adf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":500}}', '2', '500', '', '', '', NULL, NULL, '2022-07-01', '02:22:43 AM', '1', '2022-07-01', '02:23:43 AM', '1'),
(58, '401', '1104', '1105', '1104', '50', '01-07-2022', 'by_godown', '13', '100', '345632', '4', '3', '10', '10', '', '1', 'asdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":200}}', '2', '200', NULL, NULL, NULL, NULL, NULL, '2022-07-01', '02:47:22 AM', '1', NULL, NULL, NULL),
(60, '405', '1122', '1123,1124,1125', '1122', '50', '05-07-2022', 'by_godown', '13', '3200', 'TR-456', '4', '3', '15', '15', '', '1.5', 'sdfasdfasdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":300}}', '2', '300', '', '', '', NULL, NULL, '2022-07-05', '11:24:47 PM', '1', '2022-07-05', '11:54:45 PM', '1');

-- --------------------------------------------------------

--
-- Table structure for table `bi_po_so_amount`
--

CREATE TABLE `bi_po_so_amount` (
  `id` int(11) NOT NULL,
  `gj_ref_id` text DEFAULT NULL,
  `gj_entry_all_debit_ref_ids` text DEFAULT NULL,
  `gj_entry_all_credit_ref_ids` text DEFAULT NULL,
  `gj_entry_desc_ref_id` text DEFAULT NULL,
  `tr_date` text DEFAULT NULL,
  `po_ref_id` text DEFAULT NULL,
  `por_ref_id` text DEFAULT NULL,
  `so_ref_id` text DEFAULT NULL,
  `sor_ref_id` text DEFAULT NULL,
  `py_ref_id` text DEFAULT NULL,
  `re_ref_id` text DEFAULT NULL,
  `re_rec_link_ids_rows` text DEFAULT NULL,
  `re_pay_link_ids_rows` text DEFAULT NULL,
  `ch_ref_id` text DEFAULT NULL,
  `ch_rec_link_ids_rows` text DEFAULT NULL,
  `ch_pay_link_ids_rows` text DEFAULT NULL,
  `link_ids_rows` text DEFAULT NULL,
  `company_ref_id` text DEFAULT NULL,
  `branch_ref_id` text DEFAULT NULL,
  `seller_ref_id` text DEFAULT NULL,
  `buyer_ref_id` text DEFAULT NULL,
  `item_ref_id` text DEFAULT NULL,
  `variety_ref_id` text DEFAULT NULL,
  `origin_ref_id` text DEFAULT NULL,
  `ac_ref_id` text DEFAULT NULL,
  `amount_in` text DEFAULT NULL,
  `amount_out` text DEFAULT NULL,
  `status` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bi_po_so_amount`
--

INSERT INTO `bi_po_so_amount` (`id`, `gj_ref_id`, `gj_entry_all_debit_ref_ids`, `gj_entry_all_credit_ref_ids`, `gj_entry_desc_ref_id`, `tr_date`, `po_ref_id`, `por_ref_id`, `so_ref_id`, `sor_ref_id`, `py_ref_id`, `re_ref_id`, `re_rec_link_ids_rows`, `re_pay_link_ids_rows`, `ch_ref_id`, `ch_rec_link_ids_rows`, `ch_pay_link_ids_rows`, `link_ids_rows`, `company_ref_id`, `branch_ref_id`, `seller_ref_id`, `buyer_ref_id`, `item_ref_id`, `variety_ref_id`, `origin_ref_id`, `ac_ref_id`, `amount_in`, `amount_out`, `status`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, '1', '1', '2', '1', '09-05-2022', '6', '1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '302', NULL, '2', '1', '4', '477', '5280000', NULL, NULL, '2022-05-20', '10:21:51 AM', '4', NULL, NULL, NULL),
(2, '2', '3', '4,5,6', '3', '09-05-2022', '2', '2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '397', NULL, '2', '1', '1', '474', '6785460', NULL, NULL, '2022-05-20', '10:41:55 AM', '4', NULL, NULL, NULL),
(3, '3', '7', '8', '7', '09-05-2022', NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '3,5,15,16,17,18,19,21,24,25,26,28,29', '2', '', NULL, '34', '2', '1', '1', '474', NULL, '6839100', 'set', '2022-05-20', '10:41:55 AM', '4', NULL, NULL, NULL),
(4, '4', '9', '10,11,12', '9', '09-05-2022', '2', '3', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '397', NULL, '2', '1', '1', '474', '6791785', NULL, NULL, '2022-05-20', '10:42:55 AM', '4', NULL, NULL, NULL),
(5, '5', '13', '14', '13', '09-05-2022', NULL, NULL, '1', '2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '3,5,15,16,17,18,19,21,24,25,26,28,29', '2', '', NULL, '34', '2', '1', '1', '474', NULL, '6845475', 'set', '2022-05-20', '10:42:55 AM', '4', NULL, NULL, NULL),
(6, '10', '25', '26', '25', '16-05-2022', '7', '4', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '455', NULL, '1', '5', '13', '478', '1426880', NULL, NULL, '2022-05-21', '10:20:54 AM', '4', NULL, NULL, NULL),
(7, '11', '27', '28,29,30', '27', '16-05-2022', NULL, NULL, '3', '3', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '483', '1', '5', '13', '478', NULL, '1456000', NULL, '2022-05-21', '10:20:54 AM', '4', NULL, NULL, NULL),
(8, '15', '37', '38', '37', '17-05-2022', '7', '5', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '455', NULL, '1', '5', '13', '478', '1012340', NULL, NULL, '2022-05-21', '10:22:28 AM', '4', NULL, NULL, NULL),
(9, '16', '39', '40,41,42', '39', '17-05-2022', NULL, NULL, '3', '4', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '483', '1', '5', '13', '478', NULL, '1033000', NULL, '2022-05-21', '10:22:28 AM', '4', NULL, NULL, NULL),
(10, '43', '95', '96', '95', '09-05-2022', '10', '6', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '302', NULL, '2', '2', '1', '484', '29575950', NULL, NULL, '2022-05-21', '10:43:50 AM', '4', NULL, NULL, NULL),
(11, '49', '107', '108', '107', '12-05-2022', '8', '7', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '455', NULL, '1', '5', '13', '479', '3211460', NULL, NULL, '2022-05-21', '10:49:18 AM', '4', NULL, NULL, NULL),
(12, '50', '109', '110,111,112', '109', '12-05-2022', NULL, NULL, '4', '5', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '393', '1', '5', '13', '479', NULL, '3342540', NULL, '2022-05-21', '10:49:18 AM', '4', NULL, NULL, NULL),
(13, '63', '137', '138', '137', '12-05-2022', '11', '8', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '374', NULL, '6', '13', '18', '485', '760000', NULL, NULL, '2022-05-21', '10:56:08 AM', '4', NULL, NULL, NULL),
(14, '64', '139', '140,141,142', '139', '12-05-2022', NULL, NULL, '5', '6', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '14,30', '2', '', NULL, '344', '6', '13', '18', '485', NULL, '790000', '', '2022-05-21', '10:56:08 AM', '4', NULL, NULL, NULL),
(19, '81', '175', '176', '176', '12-05-2022', NULL, NULL, '1', NULL, NULL, '67', '19', NULL, NULL, NULL, NULL, '3,5,15,16,17,18,19,21,24,25,26,28,29', '2', '', NULL, '34', '2', '1', '1', '474', '270000', NULL, 'set', '2022-05-21', '11:10:47 AM', '5', NULL, NULL, NULL),
(20, '86', '185', '186', '185', '12-05-2022', '12', '9', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '324', NULL, '7', '22', '19', '461', '308070', NULL, NULL, '2022-05-21', '11:13:25 AM', '4', NULL, NULL, NULL),
(22, '94', '201', '202,203,204', '201', '12-05-2022', NULL, NULL, '6', '7', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '403', '7', '22', '19', '461', NULL, '109313', NULL, '2022-05-21', '11:17:20 AM', '4', NULL, NULL, NULL),
(23, '95', '205', '206', '205', '12-05-2022', '13', '10', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '', NULL, '7', '22', '19', '461', '101362.5', NULL, NULL, '2022-05-21', '11:17:20 AM', '4', NULL, NULL, NULL),
(27, '109', '233', '234', '233', '14-05-2022', '14', '11', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '218', NULL, '7', '22', '19', '461', '145800', NULL, NULL, '2022-05-21', '11:30:03 AM', '4', NULL, NULL, NULL),
(28, '110', '235', '236', '236', '16-05-2022', NULL, NULL, '1', NULL, NULL, '92', '28', NULL, NULL, NULL, NULL, '3,5,15,16,17,18,19,21,24,25,26,28,29', '2', '', NULL, '34', '2', '1', '1', '474', '2500000', NULL, 'set', '2022-05-21', '11:30:28 AM', '5', NULL, NULL, NULL),
(29, '111', '237', '238', '238', '16-05-2022', NULL, NULL, '1', NULL, NULL, '93', '29', NULL, NULL, NULL, NULL, '3,5,15,16,17,18,19,21,24,25,26,28,29', '2', '', NULL, '34', '2', '1', '1', '474', '2500000', NULL, 'set', '2022-05-21', '11:31:26 AM', '5', NULL, NULL, NULL),
(30, '112', '239', '240', '240', '16-05-2022', NULL, NULL, '5', NULL, NULL, '94', '30', NULL, NULL, NULL, NULL, '14,30', '2', '', NULL, '344', '6', '13', '18', '485', '70310', NULL, '', '2022-05-21', '11:32:19 AM', '5', NULL, NULL, NULL),
(31, '117', '249', '250,251,252', '249', '16-05-2022', NULL, NULL, '7', '8', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '417', '7', '22', '19', '461', NULL, '86000', NULL, '2022-05-21', '11:35:58 AM', '4', NULL, NULL, NULL),
(32, '118', '253', '254', '253', '16-05-2022', '15', '12', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '', NULL, '7', '22', '19', '461', '81500', NULL, NULL, '2022-05-21', '11:35:58 AM', '4', NULL, NULL, NULL),
(33, '132', '281', '282,283,284', '281', '18-05-2022', '16', '13', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '252', NULL, '6', '13', '5', '487', '4552055', NULL, NULL, '2022-05-21', '11:53:13 AM', '4', NULL, NULL, NULL),
(34, '133', '285', '286,287,288', '285', '18-05-2022', NULL, NULL, '8', '9', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '489', '6', '13', '5', '487', NULL, '4664650', NULL, '2022-05-21', '11:53:13 AM', '4', NULL, NULL, NULL),
(35, '149', '321', '322,323,324', '321', '08-05-2022', '4', '14', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '455', NULL, '1', '5', '13', '475', '2494080', NULL, NULL, '2022-05-21', '05:33:46 PM', '5', NULL, NULL, NULL),
(36, '150', '325', '326,327,328', '325', '08-05-2022', NULL, NULL, '2', '10', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '481', '1', '5', '13', '475', NULL, '2494080', NULL, '2022-05-21', '05:33:46 PM', '5', NULL, NULL, NULL),
(39, '172', '391', '392,393,394', '391', '08-05-2022', '4', '16', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '455', NULL, '1', '5', '13', '475', '2608320', NULL, NULL, '2022-05-23', '10:42:22 AM', '4', NULL, NULL, NULL),
(40, '173', '395', '396,397,398', '395', '08-05-2022', NULL, NULL, '2', '12', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '481', '1', '5', '13', '475', NULL, '2608320', NULL, '2022-05-23', '10:42:22 AM', '4', NULL, NULL, NULL),
(41, '174', '399', '400,401,402', '399', '08-05-2022', '4', '17', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '455', NULL, '1', '5', '13', '475', '2455680', NULL, NULL, '2022-05-23', '10:43:03 AM', '4', NULL, NULL, NULL),
(42, '175', '403', '404,405,406', '403', '08-05-2022', NULL, NULL, '2', '13', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '481', '1', '5', '13', '475', NULL, '2455680', NULL, '2022-05-23', '10:43:03 AM', '4', NULL, NULL, NULL),
(43, '177', '409', '410,411,412', '409', '08-05-2022', '4', '18', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '455', NULL, '1', '5', '13', '475', '2574720', NULL, NULL, '2022-05-23', '10:46:25 AM', '4', NULL, NULL, NULL),
(44, '178', '413', '414,415,416', '413', '08-05-2022', NULL, NULL, '2', '14', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '481', '1', '5', '13', '475', NULL, '2574720', NULL, '2022-05-23', '10:46:25 AM', '4', NULL, NULL, NULL),
(45, '179', '419', '420,421,422', '419', '08-05-2022', '4', '19', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '455', NULL, '1', '5', '13', '475', '2502720', NULL, NULL, '2022-05-23', '10:47:36 AM', '4', NULL, NULL, NULL),
(46, '180', '423', '424,425,426', '423', '08-05-2022', NULL, NULL, '2', '15', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '481', '1', '5', '13', '475', NULL, '2502720', NULL, '2022-05-23', '10:47:36 AM', '4', NULL, NULL, NULL),
(47, '295', '671', '672', '671', '17-05-2022', '7', '20', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '455', NULL, '1', '5', '13', '478', '704620', NULL, NULL, '2022-05-26', '10:39:17 AM', '4', NULL, NULL, NULL),
(48, '296', '673', '674,675,676', '673', '17-05-2022', NULL, NULL, '3', '16', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '483', '1', '5', '13', '478', NULL, '719000', NULL, '2022-05-26', '10:39:17 AM', '4', NULL, NULL, NULL),
(49, '297', '677', '678', '677', '12-05-2022', '9', '21', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '455', NULL, '1', '5', '13', '475', '3154125', NULL, NULL, '2022-05-26', '10:45:30 AM', '4', NULL, NULL, NULL),
(50, '298', '679', '680,681,682', '679', '12-05-2022', NULL, NULL, '15', '17', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '159', '1', '5', '13', '475', NULL, '3137950', NULL, '2022-05-26', '10:45:30 AM', '4', NULL, NULL, NULL),
(51, '299', '683', '684,685,686', '683', '10-05-2022', NULL, NULL, '10', '18', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '404', '2', '2', '1', '484', NULL, '6856760', NULL, '2022-05-26', '11:12:10 AM', '4', NULL, NULL, NULL),
(52, '300', '687', '688,689,690', '687', '09-05-2022', NULL, NULL, '13', '19', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '216', '7', '22', '19', '461', NULL, '166005', NULL, '2022-05-26', '11:13:53 AM', '4', NULL, NULL, NULL),
(53, '304', '697', '698,699,700', '697', '12-05-2022', NULL, NULL, '14', '20', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '34', '2', '1', '4', '477', NULL, '6029100', NULL, '2022-05-27', '10:49:45 AM', '4', NULL, NULL, NULL),
(54, '305', '701', '702', '701', '18-05-2022', '20', '22', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '414', NULL, '6', '14', '13', '493', '7848000', NULL, NULL, '2022-05-27', '11:18:28 AM', '4', NULL, NULL, NULL),
(55, '306', '703', '704', '703', '18-05-2022', NULL, NULL, '18', '21', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '481', '6', '14', '13', '493', NULL, '8064000', NULL, '2022-05-27', '11:18:28 AM', '4', NULL, NULL, NULL),
(56, '307', '705', '706,707,708', '705', '20-05-2022', NULL, NULL, '17', '22', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '499', '6', '14', '5', '494', NULL, '4536950', NULL, '2022-05-27', '11:20:20 AM', '4', NULL, NULL, NULL),
(57, '308', '709', '710,711,712', '709', '20-05-2022', '19', '23', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '', NULL, '6', '14', '5', '494', '4412650', NULL, NULL, '2022-05-27', '11:20:20 AM', '4', NULL, NULL, NULL),
(58, '309', '713', '714', '713', '16-03-2022', '25', '24', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '302', NULL, '11', '16', '9', '446', '23920', NULL, NULL, '2022-05-27', '11:37:01 AM', '4', NULL, NULL, NULL),
(59, '311', '717', '718', '717', '13-05-2022', NULL, NULL, '19', '23', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', NULL, '384', '11', '16', '9', '446', NULL, '961700', NULL, '2022-05-27', '11:47:13 AM', '4', NULL, NULL, NULL),
(60, '312', '719', '720', '719', '22-03-2022', '26', '25', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '302', NULL, '11', '17', '11', '441', '20880', NULL, NULL, '2022-05-27', '11:58:44 AM', '4', NULL, NULL, NULL),
(61, '325', '747', '748', '747', '18-03-2022', '27', '26', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '302', NULL, '8', '21', '17', '432', '190', NULL, NULL, '2022-05-28', '10:38:49 AM', '4', NULL, NULL, NULL),
(62, '328', '757', '758', '757', '17-05-2022', NULL, NULL, '24', '24', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', NULL, '207', '8', '21', '17', '432', NULL, '21969', NULL, '2022-05-28', '11:11:51 AM', '4', NULL, NULL, NULL),
(63, '333', '771', '772', '771', '21-05-2022', '22', '27', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '364', NULL, '6', '15', '5', '496', '3489390', NULL, NULL, '2022-05-28', '11:25:52 AM', '4', NULL, NULL, NULL),
(64, '334', '773', '774', '773', '21-05-2022', NULL, NULL, '23', '25', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '489', '6', '15', '5', '496', NULL, '3551040', NULL, '2022-05-28', '11:25:52 AM', '4', NULL, NULL, NULL),
(65, '337', '779', '780', '779', '24-05-2022', '23', '28', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '207', NULL, '8', '23', '17', '376', '496875', NULL, NULL, '2022-05-28', '11:26:37 AM', '4', NULL, NULL, NULL),
(66, '338', '781', '782', '781', '24-05-2022', NULL, NULL, '26', '26', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', NULL, '377', '8', '23', '17', '376', NULL, '495550', NULL, '2022-05-28', '11:26:37 AM', '4', NULL, NULL, NULL),
(67, '339', '783', '784,785,786', '783', '21-05-2022', NULL, NULL, '20', '27', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', NULL, '500', '11', '17', '11', '441', NULL, '1819170', NULL, '2022-05-28', '12:05:25 PM', '4', NULL, NULL, NULL),
(68, '340', '787', '788', '787', '25-05-2022', NULL, NULL, '32', '28', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', NULL, '501', '11', '16', '9', '446', NULL, '141600', NULL, '2022-05-28', '12:06:40 PM', '4', NULL, NULL, NULL),
(69, '341', '793', '794,795,796', '793', '03-06-2022', '28', '29', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '74', NULL, '7', '22', '15', '191', '138000', NULL, NULL, '2022-06-03', '04:43:44 PM', '1', '2022-06-03', '04:44:11 PM', '1'),
(70, '343', '800', '801,802,803', '800', '03-06-2022', '29', '30', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '136', NULL, '11', '18', '15', '191', '648000', NULL, NULL, '2022-06-03', '05:16:26 PM', '1', NULL, NULL, NULL),
(71, '344', '804', '805,806,807', '804', '03-06-2022', '30', '31', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '74', NULL, '11', '18', '15', '188', '408000', NULL, NULL, '2022-06-03', '05:20:51 PM', '1', NULL, NULL, NULL),
(72, '345', '842', '843,844,845', '842', '03-06-2022', '31', '32', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '133', NULL, '11', '18', '18', '188', '408000', NULL, NULL, '2022-06-03', '05:22:45 PM', '1', '2022-06-03', '07:00:59 PM', '1'),
(73, '346', '816', '817', '816', '03-06-2022', '24', '33', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '497', NULL, '1', '5', '13', '498', '13253250', NULL, NULL, '2022-06-03', '05:45:30 PM', '1', NULL, NULL, NULL),
(74, '347', '826', '827,828,829', '826', '03-06-2022', NULL, NULL, '33', '29', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '74,93', '1', '', NULL, '6', '1', '5', '13', '498', NULL, '540000', '', '2022-06-03', '05:46:03 PM', '1', '2022-06-03', '05:49:12 PM', '1'),
(75, '348', '846', '847,848,849', '846', '03-06-2022', NULL, NULL, '34', '30', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', NULL, '6', '1', '5', '13', '498', NULL, '540000', NULL, '2022-06-03', '05:46:31 PM', '1', '2022-06-03', '07:02:08 PM', '1'),
(76, '349', '850', '851,852,853', '850', '04-06-2022', NULL, NULL, '35', '31', NULL, NULL, NULL, NULL, NULL, NULL, NULL, '76,94', '2', '', NULL, '6', '2', '2', '1', '484', NULL, '517500', '', '2022-06-04', '02:28:41 PM', '1', NULL, NULL, NULL),
(77, '355', '869', '870,871,872', '869', '05-06-2022', '32', '34', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '74', NULL, '12', '20', '19', '31', '138000', NULL, NULL, '2022-06-05', '04:05:41 PM', '1', NULL, NULL, NULL),
(78, '356', '873', '874,875,876', '873', '05-06-2022', '33', '35', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '74', NULL, '12', '20', '19', '31', '138000', NULL, NULL, '2022-06-05', '04:06:19 PM', '1', NULL, NULL, NULL),
(79, '359', '883', '884,885,886', '883', '05-06-2022', '34', '36', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '74', NULL, '12', '20', '19', '191', '144000', NULL, NULL, '2022-06-05', '11:29:46 PM', '1', NULL, NULL, NULL),
(80, '360', '887', '888,889,890', '887', '05-06-2022', '35', '37', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '74', NULL, '12', '20', '19', '191', '138000', NULL, NULL, '2022-06-05', '11:30:44 PM', '1', NULL, NULL, NULL),
(81, '366', '908', '909,910', '908', '09-06-2022', '36', '38', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '133', NULL, '12', '20', '16', '31', '54000', NULL, NULL, '2022-06-09', '08:13:44 PM', '1', '2022-06-09', '08:56:19 PM', '1'),
(82, '367', '915', '916,917,918', '915', '05-07-2022', '35', '39', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '74', NULL, '12', '20', '19', '191', '6000', NULL, NULL, '2022-06-09', '08:57:34 PM', '1', '2022-06-10', '12:37:13 PM', '1'),
(83, '368', '921', '922', '921', '10-06-2022', '37', '40', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '136', NULL, '12', '20', '17', '31', '54000', NULL, NULL, '2022-06-10', '12:38:44 PM', '1', '2022-06-10', '12:39:00 PM', '1'),
(84, '369', '927', '928,929,930', '927', '10-06-2022', '21', '41', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '2', '', '414', NULL, '1', '6', '13', '495', '53500', NULL, NULL, '2022-06-10', '12:40:26 PM', '1', '2022-06-10', '12:40:46 PM', '1'),
(85, '370', '960', '961,962,963,964', '960', '12-06-2022', '38', '42', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '34', NULL, '12', '20', '19', '31', '45000', NULL, NULL, '2022-06-12', '11:27:31 PM', '1', '2022-06-13', '12:15:05 AM', '1'),
(86, '371', '965', '966,967,968,969', '965', '01-06-2022', '39', '43', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '86,87,92', '1', '', '34', NULL, '12', '20', '19', '31', '72000', NULL, '', '2022-06-29', '11:57:58 PM', '1', NULL, NULL, NULL),
(87, '372', '970', '971,972,973,974', '970', '01-06-2022', '39', '44', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '86,87,92', '1', '', '34', NULL, '12', '20', '19', '31', '72000', NULL, '', '2022-06-29', '11:58:39 PM', '1', NULL, NULL, NULL),
(88, '373', '975', '976,977,978', '975', '01-06-2022', '40', '45', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '88,96', '1', '', '34', NULL, '12', '20', '19', '31', '144000', NULL, '', '2022-06-30', '12:07:35 AM', '1', NULL, NULL, NULL),
(89, '374', '979', '980,981,982', '979', '01-06-2022', '41', '46', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '34', NULL, '12', '20', '19', '31', '132000', NULL, NULL, '2022-06-30', '12:08:52 AM', '1', NULL, NULL, NULL),
(92, '377', '991', '992', '992', '30-06-2022', '39', NULL, NULL, NULL, '85', NULL, NULL, NULL, NULL, NULL, NULL, '86,87,92', '1', '', '34', NULL, '12', '20', '19', '31', NULL, '12000', '', '2022-06-30', '05:41:36 PM', '1', NULL, NULL, NULL),
(93, '378', '993', '994', '994', '30-06-2022', NULL, NULL, '33', NULL, NULL, '170', '93,94', NULL, NULL, NULL, NULL, '74,93', '1', '', NULL, '6', '1', '5', '13', '498', '4000', NULL, '', '2022-06-30', '05:47:35 PM', '1', NULL, NULL, NULL),
(94, '378', '993', '994', '994', '30-06-2022', NULL, NULL, '35', NULL, NULL, '170', '93,94', NULL, NULL, NULL, NULL, '76,94', '2', '', NULL, '6', '2', '2', '1', '484', '2000', NULL, '', '2022-06-30', '05:47:35 PM', '1', NULL, NULL, NULL),
(96, '378', '993', '994', '994', '30-06-2022', '40', NULL, NULL, NULL, NULL, '170', NULL, '95,96', NULL, NULL, NULL, '88,96', '1', '', '34', NULL, '12', '20', '19', '31', NULL, '3000', '', '2022-06-30', '05:47:35 PM', '1', NULL, NULL, NULL),
(98, '380', '1013', '1014,1015,1016', '1013', '30-06-2022', NULL, NULL, '36', '34', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', NULL, '6', '1', '5', '13', '498', NULL, '132000', NULL, '2022-06-30', '08:59:58 PM', '1', '2022-06-30', '09:24:41 PM', '1'),
(99, '381', '1025', '1026,1027,1028', '1025', '30-06-2022', '43', '48', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '34', NULL, '12', '20', '19', '31', '20000', NULL, NULL, '2022-06-30', '10:43:07 PM', '1', '2022-06-30', '11:06:15 PM', '1'),
(100, '382', '1029', '1030,1031,1032', '1029', '30-06-2022', '44', '49', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '34', NULL, '12', '20', '19', '31', '10000', NULL, NULL, '2022-06-30', '10:45:39 PM', '1', '2022-06-30', '11:12:40 PM', '1'),
(101, '383', '1033', '1034,1035,1036', '1033', '30-06-2022', '45', '50', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '34', NULL, '12', '20', '19', '31', '20000', NULL, NULL, '2022-06-30', '11:17:54 PM', '1', NULL, NULL, NULL),
(102, '384', '1037', '1038,1039,1040', '1037', '30-06-2022', '46', '51', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '34', NULL, '12', '20', '19', '31', '10000', NULL, NULL, '2022-06-30', '11:20:25 PM', '1', NULL, NULL, NULL),
(103, '385', '1041', '1042,1043,1044', '1041', '30-06-2022', NULL, NULL, '37', '35', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', NULL, '6', '1', '5', '13', '498', NULL, '20000', NULL, '2022-06-30', '11:32:30 PM', '1', NULL, NULL, NULL),
(104, '386', '1045', '1046,1047,1048', '1045', '30-06-2022', NULL, NULL, '38', '36', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', NULL, '6', '1', '5', '13', '498', NULL, '10000', NULL, '2022-06-30', '11:38:08 PM', '1', NULL, NULL, NULL),
(105, '387', '1049', '1050,1051,1052', '1049', '01-07-2022', NULL, NULL, '39', '37', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', NULL, '6', '1', '5', '13', '498', NULL, '20000', NULL, '2022-07-01', '12:24:17 AM', '1', NULL, NULL, NULL),
(106, '388', '1053', '1054,1055,1056', '1053', '01-07-2022', NULL, NULL, '40', '38', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', NULL, '6', '1', '5', '13', '498', NULL, '10000', NULL, '2022-07-01', '12:25:02 AM', '1', NULL, NULL, NULL),
(107, '391', '1063', '1064,1065,1066,1067', '1063', '01-07-2022', '47', '52', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '34', NULL, '12', '20', '19', '31', '10000', NULL, NULL, '2022-07-01', '01:17:42 AM', '1', NULL, NULL, NULL),
(108, '394', '1074', '1075,1076,1077,1078,1079,1080', '1074', '01-07-2022', '48', '53', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '34', NULL, '12', '20', '19', '31', '10000', NULL, NULL, '2022-07-01', '01:30:42 AM', '1', NULL, NULL, NULL),
(109, '396', '1087', '1088,1089,1090', '1087', '01-07-2022', '49', '54', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '34', NULL, '12', '20', '19', '31', '10000', NULL, NULL, '2022-07-01', '01:54:30 AM', '1', NULL, NULL, NULL),
(110, '398', '1094', '1095', '1094', '01-07-2022', '50', '55', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '34', NULL, '12', '20', '19', '31', '10000', NULL, NULL, '2022-07-01', '01:57:48 AM', '1', NULL, NULL, NULL),
(111, '399', '1098', '1099', '1098', '01-07-2022', '50', '56', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '34', NULL, '12', '20', '19', '31', '5000', NULL, NULL, '2022-07-01', '02:22:43 AM', '1', '2022-07-01', '02:23:43 AM', '1'),
(113, '401', '1104', '1105', '1104', '01-07-2022', '50', '58', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '34', NULL, '12', '20', '19', '31', '2000', NULL, NULL, '2022-07-01', '02:47:22 AM', '1', NULL, NULL, NULL),
(115, '405', '1122', '1123,1124,1125', '1122', '05-07-2022', '50', '60', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, '1', '', '34', NULL, '12', '20', '19', '31', '3000', NULL, NULL, '2022-07-05', '11:24:47 PM', '1', '2022-07-05', '11:54:45 PM', '1');

-- --------------------------------------------------------

--
-- Table structure for table `bi_po_so_on_account`
--

CREATE TABLE `bi_po_so_on_account` (
  `id` int(11) NOT NULL,
  `po_ref_id` text DEFAULT NULL,
  `por_ref_id` text DEFAULT NULL,
  `so_ref_id` text DEFAULT NULL,
  `sor_ref_id` text DEFAULT NULL,
  `company_ref_id` text DEFAULT NULL,
  `branch_ref_id` text DEFAULT NULL,
  `on_account_ref_id` text DEFAULT NULL,
  `item_ref_id` text DEFAULT NULL,
  `variety_ref_id` text DEFAULT NULL,
  `origin_ref_id` text DEFAULT NULL,
  `ac_ref_id` text DEFAULT NULL,
  `qty_in` text DEFAULT NULL,
  `qty_out` text DEFAULT NULL,
  `status` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bi_po_so_on_account`
--

INSERT INTO `bi_po_so_on_account` (`id`, `po_ref_id`, `por_ref_id`, `so_ref_id`, `sor_ref_id`, `company_ref_id`, `branch_ref_id`, `on_account_ref_id`, `item_ref_id`, `variety_ref_id`, `origin_ref_id`, `ac_ref_id`, `qty_in`, `qty_out`, `status`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, '6', '1', NULL, NULL, '2', '', '193', '2', '1', '4', '477', '24000', NULL, 'received', '2022-05-20', '10:21:51 AM', '4', NULL, NULL, NULL),
(2, '2', '2', NULL, NULL, '2', '', '193', '2', '1', '1', '474', '26820', NULL, 'received', '2022-05-20', '10:41:55 AM', '4', NULL, NULL, NULL),
(3, NULL, NULL, '1', '1', '2', '', '193', '2', '1', '1', '474', NULL, '26820', 'delivered', '2022-05-20', '10:41:55 AM', '4', NULL, NULL, NULL),
(4, '2', '3', NULL, NULL, '2', '', '193', '2', '1', '1', '474', '26845', NULL, 'received', '2022-05-20', '10:42:55 AM', '4', NULL, NULL, NULL),
(5, NULL, NULL, '1', '2', '2', '', '193', '2', '1', '1', '474', NULL, '26845', 'delivered', '2022-05-20', '10:42:55 AM', '4', NULL, NULL, NULL),
(6, '7', '4', NULL, NULL, '2', '', '193', '1', '5', '13', '478', '14560', NULL, 'received', '2022-05-21', '10:20:54 AM', '4', NULL, NULL, NULL),
(7, NULL, NULL, '3', '3', '2', '', '193', '1', '5', '13', '478', NULL, '14560', 'delivered', '2022-05-21', '10:20:54 AM', '4', NULL, NULL, NULL),
(8, '7', '5', NULL, NULL, '2', '', '193', '1', '5', '13', '478', '10330', NULL, 'received', '2022-05-21', '10:22:28 AM', '4', NULL, NULL, NULL),
(9, NULL, NULL, '3', '4', '2', '', '193', '1', '5', '13', '478', NULL, '10330', 'delivered', '2022-05-21', '10:22:28 AM', '4', NULL, NULL, NULL),
(10, '10', '6', NULL, NULL, '2', '', '193', '2', '2', '1', '484', '135050', NULL, 'received', '2022-05-21', '10:43:50 AM', '4', NULL, NULL, NULL),
(11, '8', '7', NULL, NULL, '2', '', '193', '1', '5', '13', '479', '32770', NULL, 'received', '2022-05-21', '10:49:18 AM', '4', NULL, NULL, NULL),
(12, NULL, NULL, '4', '5', '2', '', '193', '1', '5', '13', '479', NULL, '32770', 'delivered', '2022-05-21', '10:49:18 AM', '4', NULL, NULL, NULL),
(13, '11', '8', NULL, NULL, '2', '', '193', '6', '13', '18', '485', '5000', NULL, 'received', '2022-05-21', '10:56:08 AM', '4', NULL, NULL, NULL),
(14, NULL, NULL, '5', '6', '2', '', '193', '6', '13', '18', '485', NULL, '5000', 'delivered', '2022-05-21', '10:56:08 AM', '4', NULL, NULL, NULL),
(15, '12', '9', NULL, NULL, '2', '', '193', '7', '22', '19', '461', '978', NULL, 'received', '2022-05-21', '11:13:25 AM', '4', NULL, NULL, NULL),
(16, NULL, NULL, '6', '7', '2', '', '193', '7', '22', '19', '461', NULL, '397.5', 'delivered', '2022-05-21', '11:17:20 AM', '4', NULL, NULL, NULL),
(17, '13', '10', NULL, NULL, '2', '', '193', '7', '22', '19', '461', '397.5', NULL, 'received', '2022-05-21', '11:17:20 AM', '4', NULL, NULL, NULL),
(18, '14', '11', NULL, NULL, '2', '', '193', '7', '22', '19', '461', '360', NULL, 'received', '2022-05-21', '11:30:03 AM', '4', NULL, NULL, NULL),
(19, NULL, NULL, '7', '8', '2', '', '193', '7', '22', '19', '461', NULL, '200', 'delivered', '2022-05-21', '11:35:58 AM', '4', NULL, NULL, NULL),
(20, '15', '12', NULL, NULL, '2', '', '193', '7', '22', '19', '461', '200', NULL, 'received', '2022-05-21', '11:35:58 AM', '4', NULL, NULL, NULL),
(21, '16', '13', NULL, NULL, '2', '', '193', '6', '13', '5', '487', '32170', NULL, 'received', '2022-05-21', '11:53:13 AM', '4', NULL, NULL, NULL),
(22, NULL, NULL, '8', '9', '2', '', '193', '6', '13', '5', '487', NULL, '32170', 'delivered', '2022-05-21', '11:53:13 AM', '4', NULL, NULL, NULL),
(23, '4', '14', NULL, NULL, '2', '', '193', '1', '5', '13', '475', '25980', NULL, 'received', '2022-05-21', '05:33:46 PM', '5', NULL, NULL, NULL),
(24, NULL, NULL, '2', '10', '2', '', '193', '1', '5', '13', '475', NULL, '25980', 'delivered', '2022-05-21', '05:33:46 PM', '5', NULL, NULL, NULL),
(27, '4', '16', NULL, NULL, '2', '', '193', '1', '5', '13', '475', '27170', NULL, 'received', '2022-05-23', '10:42:22 AM', '4', NULL, NULL, NULL),
(28, NULL, NULL, '2', '12', '2', '', '193', '1', '5', '13', '475', NULL, '27170', 'delivered', '2022-05-23', '10:42:22 AM', '4', NULL, NULL, NULL),
(29, '4', '17', NULL, NULL, '2', '', '193', '1', '5', '13', '475', '25580', NULL, 'received', '2022-05-23', '10:43:03 AM', '4', NULL, NULL, NULL),
(30, NULL, NULL, '2', '13', '2', '', '193', '1', '5', '13', '475', NULL, '25580', 'delivered', '2022-05-23', '10:43:03 AM', '4', NULL, NULL, NULL),
(31, '4', '18', NULL, NULL, '2', '', '193', '1', '5', '13', '475', '26820', NULL, 'received', '2022-05-23', '10:46:25 AM', '4', NULL, NULL, NULL),
(32, NULL, NULL, '2', '14', '2', '', '193', '1', '5', '13', '475', NULL, '26820', 'delivered', '2022-05-23', '10:46:25 AM', '4', NULL, NULL, NULL),
(33, '4', '19', NULL, NULL, '2', '', '193', '1', '5', '13', '475', '26070', NULL, 'received', '2022-05-23', '10:47:36 AM', '4', NULL, NULL, NULL),
(34, NULL, NULL, '2', '15', '2', '', '193', '1', '5', '13', '475', NULL, '26070', 'delivered', '2022-05-23', '10:47:36 AM', '4', NULL, NULL, NULL),
(35, '7', '20', NULL, NULL, '2', '', '193', '1', '5', '13', '478', '7190', NULL, 'received', '2022-05-26', '10:39:17 AM', '4', NULL, NULL, NULL),
(36, NULL, NULL, '3', '16', '2', '', '193', '1', '5', '13', '478', NULL, '7190', 'delivered', '2022-05-26', '10:39:17 AM', '4', NULL, NULL, NULL),
(37, '9', '21', NULL, NULL, '2', '', '193', '1', '5', '13', '475', '32350', NULL, 'received', '2022-05-26', '10:45:30 AM', '4', NULL, NULL, NULL),
(38, NULL, NULL, '15', '17', '2', '', '193', '1', '5', '13', '475', NULL, '32350', 'delivered', '2022-05-26', '10:45:30 AM', '4', NULL, NULL, NULL),
(39, NULL, NULL, '10', '18', '2', '', '193', '2', '2', '1', '484', NULL, '26680', 'delivered', '2022-05-26', '11:12:10 AM', '4', NULL, NULL, NULL),
(40, NULL, NULL, '13', '19', '2', '', '193', '7', '22', '19', '461', NULL, '390.6', 'delivered', '2022-05-26', '11:13:53 AM', '4', NULL, NULL, NULL),
(41, NULL, NULL, '14', '20', '2', '', '193', '2', '1', '4', '477', NULL, '23925', 'delivered', '2022-05-27', '10:49:45 AM', '4', NULL, NULL, NULL),
(42, '20', '22', NULL, NULL, '2', '', '193', '6', '14', '13', '493', '72000', NULL, 'received', '2022-05-27', '11:18:28 AM', '4', NULL, NULL, NULL),
(43, NULL, NULL, '18', '21', '2', '', '193', '6', '14', '13', '493', NULL, '72000', 'delivered', '2022-05-27', '11:18:28 AM', '4', NULL, NULL, NULL),
(44, NULL, NULL, '17', '22', '2', '', '193', '6', '14', '5', '494', NULL, '31075', 'delivered', '2022-05-27', '11:20:20 AM', '4', NULL, NULL, NULL),
(45, '19', '23', NULL, NULL, '2', '', '193', '6', '14', '5', '494', '31075', NULL, 'received', '2022-05-27', '11:20:20 AM', '4', NULL, NULL, NULL),
(46, '25', '24', NULL, NULL, '1', '', '193', '11', '16', '9', '446', '23920', NULL, 'received', '2022-05-27', '11:37:01 AM', '4', NULL, NULL, NULL),
(47, NULL, NULL, '19', '23', '1', '', '193', '11', '16', '9', '446', NULL, '8150', 'delivered', '2022-05-27', '11:47:13 AM', '4', NULL, NULL, NULL),
(48, '26', '25', NULL, NULL, '2', '', '193', '11', '17', '11', '441', '20880', NULL, 'received', '2022-05-27', '11:58:44 AM', '4', NULL, NULL, NULL),
(49, '27', '26', NULL, NULL, '1', '', '193', '8', '21', '17', '432', '190', NULL, 'received', '2022-05-28', '10:38:49 AM', '4', NULL, NULL, NULL),
(50, NULL, NULL, '24', '24', '1', '', '193', '8', '21', '17', '432', NULL, '70.3', 'delivered', '2022-05-28', '11:11:51 AM', '4', NULL, NULL, NULL),
(51, '22', '27', NULL, NULL, '2', '', '193', '6', '15', '5', '496', '24660', NULL, 'received', '2022-05-28', '11:25:52 AM', '4', NULL, NULL, NULL),
(52, NULL, NULL, '23', '25', '2', '', '193', '6', '15', '5', '496', NULL, '24660', 'delivered', '2022-05-28', '11:25:52 AM', '4', NULL, NULL, NULL),
(53, '23', '28', NULL, NULL, '1', '', '193', '8', '23', '17', '376', '2650', NULL, 'received', '2022-05-28', '11:26:37 AM', '4', NULL, NULL, NULL),
(54, NULL, NULL, '26', '26', '1', '', '193', '8', '23', '17', '376', NULL, '2650', 'delivered', '2022-05-28', '11:26:37 AM', '4', NULL, NULL, NULL),
(55, NULL, NULL, '20', '27', '2', '', '193', '11', '17', '11', '441', NULL, '11890', 'delivered', '2022-05-28', '12:05:25 PM', '4', NULL, NULL, NULL),
(56, NULL, NULL, '32', '28', '1', '', '193', '11', '16', '9', '446', NULL, '1180', 'delivered', '2022-05-28', '12:06:40 PM', '4', NULL, NULL, NULL),
(57, '28', '29', NULL, NULL, '1', '', '38', '7', '22', '15', '191', '11500', NULL, 'received', '2022-06-03', '04:43:44 PM', '1', '2022-06-03', '04:44:11 PM', '1'),
(58, '29', '30', NULL, NULL, '1', '', '34', '11', '18', '15', '191', '12000', NULL, 'received', '2022-06-03', '05:16:26 PM', '1', NULL, NULL, NULL),
(59, '30', '31', NULL, NULL, '1', '', '38', '11', '18', '15', '188', '12000', NULL, 'received', '2022-06-03', '05:20:51 PM', '1', NULL, NULL, NULL),
(60, '31', '32', NULL, NULL, '1', '', '84', '11', '18', '18', '188', '12000', NULL, 'received', '2022-06-03', '05:22:45 PM', '1', '2022-06-03', '07:00:59 PM', '1'),
(61, '24', '33', NULL, NULL, '1', '', '193', '1', '5', '13', '498', '123000', NULL, 'received', '2022-06-03', '05:45:30 PM', '1', NULL, NULL, NULL),
(62, NULL, NULL, '33', '29', '1', '', '193', '1', '5', '13', '498', NULL, '12000', 'delivered', '2022-06-03', '05:46:03 PM', '1', '2022-06-03', '05:49:12 PM', '1'),
(63, NULL, NULL, '34', '30', '1', '', '193', '1', '5', '13', '498', NULL, '12000', 'delivered', '2022-06-03', '05:46:31 PM', '1', '2022-06-03', '07:02:08 PM', '1'),
(64, NULL, NULL, '35', '31', '2', '', '193', '2', '2', '1', '484', NULL, '11500', 'delivered', '2022-06-04', '02:28:41 PM', '1', NULL, NULL, NULL),
(65, '32', '34', NULL, NULL, '1', '', '193', '12', '20', '19', '31', '11500', NULL, 'received', '2022-06-05', '04:05:41 PM', '1', NULL, NULL, NULL),
(66, '33', '35', NULL, NULL, '1', '', '193', '12', '20', '19', '31', '11500', NULL, 'received', '2022-06-05', '04:06:19 PM', '1', NULL, NULL, NULL),
(67, '34', '36', NULL, NULL, '1', '', '6', '12', '20', '19', '191', '12000', NULL, 'received', '2022-06-05', '11:29:46 PM', '1', NULL, NULL, NULL),
(68, '35', '37', NULL, NULL, '1', '', '6', '12', '20', '19', '191', '11500', NULL, 'received', '2022-06-05', '11:30:44 PM', '1', NULL, NULL, NULL),
(69, '36', '38', NULL, NULL, '1', '', '39', '12', '20', '16', '31', '1200', NULL, 'received', '2022-06-09', '08:13:44 PM', '1', '2022-06-09', '08:56:19 PM', '1'),
(70, '35', '39', NULL, NULL, '1', '', '6', '12', '20', '19', '191', '500', NULL, 'received', '2022-06-09', '08:57:34 PM', '1', '2022-06-10', '12:37:13 PM', '1'),
(71, '37', '40', NULL, NULL, '1', '', '6', '12', '20', '17', '31', '1200', NULL, 'received', '2022-06-10', '12:38:44 PM', '1', '2022-06-10', '12:39:00 PM', '1'),
(72, '21', '41', NULL, NULL, '2', '', '193', '1', '6', '13', '495', '500', NULL, 'received', '2022-06-10', '12:40:26 PM', '1', '2022-06-10', '12:40:46 PM', '1'),
(73, '38', '42', NULL, NULL, '1', '', '33', '12', '20', '19', '31', '12000', NULL, 'received', '2022-06-12', '11:27:31 PM', '1', NULL, NULL, NULL),
(74, '38', '42', NULL, NULL, '1', '', '33', '12', '20', '19', '31', '12000', NULL, 'received', '2022-06-12', '11:47:06 PM', '1', NULL, NULL, NULL),
(75, '38', '42', NULL, NULL, '1', '', '33', '12', '20', '19', '31', '12000', NULL, 'received', '2022-06-12', '11:51:19 PM', '1', NULL, NULL, NULL),
(76, '38', '42', NULL, NULL, '1', '', '33', '12', '20', '19', '31', '12000', NULL, 'received', '2022-06-12', '11:51:48 PM', '1', NULL, NULL, NULL),
(77, '38', '42', NULL, NULL, '1', '', '33', '12', '20', '19', '31', '12000', NULL, 'received', '2022-06-12', '11:52:22 PM', '1', NULL, NULL, NULL),
(78, '38', '42', NULL, NULL, '1', '', '33', '12', '20', '19', '31', '12000', NULL, 'received', '2022-06-13', '12:04:08 AM', '1', NULL, NULL, NULL),
(79, '38', '42', NULL, NULL, '1', '', '33', '12', '20', '19', '31', '12000', NULL, 'received', '2022-06-13', '12:13:12 AM', '1', NULL, NULL, NULL),
(80, '38', '42', NULL, NULL, '1', '', '33', '12', '20', '19', '31', '1000', NULL, 'received', '2022-06-13', '12:15:05 AM', '1', NULL, NULL, NULL),
(81, '39', '43', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '6000', NULL, 'received', '2022-06-29', '11:57:58 PM', '1', NULL, NULL, NULL),
(82, '39', '44', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '6000', NULL, 'received', '2022-06-29', '11:58:39 PM', '1', NULL, NULL, NULL),
(83, '40', '45', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '12000', NULL, 'received', '2022-06-30', '12:07:35 AM', '1', NULL, NULL, NULL),
(84, '41', '46', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '11000', NULL, 'received', '2022-06-30', '12:08:52 AM', '1', NULL, NULL, NULL),
(89, NULL, NULL, '36', '34', '1', '', '193', '1', '5', '13', '498', NULL, '11000', 'delivered', '2022-06-30', '08:59:58 PM', '1', '2022-06-30', '09:24:41 PM', '1'),
(90, '43', '48', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '2000', NULL, 'received', '2022-06-30', '10:43:07 PM', '1', NULL, NULL, NULL),
(91, '44', '49', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '1000', NULL, 'received', '2022-06-30', '10:45:39 PM', '1', NULL, NULL, NULL),
(92, '43', '48', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '2000', NULL, 'received', '2022-06-30', '11:06:15 PM', '1', NULL, NULL, NULL),
(93, '44', '49', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '1000', NULL, 'received', '2022-06-30', '11:12:40 PM', '1', NULL, NULL, NULL),
(94, '45', '50', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '2000', NULL, 'received', '2022-06-30', '11:17:54 PM', '1', NULL, NULL, NULL),
(95, '46', '51', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '1000', NULL, 'received', '2022-06-30', '11:20:25 PM', '1', NULL, NULL, NULL),
(96, NULL, NULL, '37', '35', '1', '', '193', '1', '5', '13', '498', NULL, '2000', 'delivered', '2022-06-30', '11:32:30 PM', '1', NULL, NULL, NULL),
(97, NULL, NULL, '38', '36', '1', '', '193', '1', '5', '13', '498', NULL, '1000', 'delivered', '2022-06-30', '11:38:08 PM', '1', NULL, NULL, NULL),
(98, NULL, NULL, '39', '37', '1', '', '193', '1', '5', '13', '498', NULL, '2000', 'delivered', '2022-07-01', '12:24:17 AM', '1', NULL, NULL, NULL),
(99, NULL, NULL, '40', '38', '1', '', '193', '1', '5', '13', '498', NULL, '1000', 'delivered', '2022-07-01', '12:25:02 AM', '1', NULL, NULL, NULL),
(100, '47', '52', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '1000', NULL, 'received', '2022-07-01', '01:17:42 AM', '1', NULL, NULL, NULL),
(101, '48', '53', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '1000', NULL, 'received', '2022-07-01', '01:30:42 AM', '1', NULL, NULL, NULL),
(102, '49', '54', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '1000', NULL, 'received', '2022-07-01', '01:54:30 AM', '1', NULL, NULL, NULL),
(103, '50', '55', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '1000', NULL, 'received', '2022-07-01', '01:57:48 AM', '1', NULL, NULL, NULL),
(104, '50', '56', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '500', NULL, 'received', '2022-07-01', '02:22:43 AM', '1', NULL, NULL, NULL),
(105, '50', '56', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '500', NULL, 'received', '2022-07-01', '02:23:43 AM', '1', NULL, NULL, NULL),
(107, '50', '58', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '200', NULL, 'received', '2022-07-01', '02:47:22 AM', '1', NULL, NULL, NULL),
(109, '50', '60', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '300', NULL, 'received', '2022-07-05', '11:24:47 PM', '1', NULL, NULL, NULL),
(110, '50', '60', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '300', NULL, 'received', '2022-07-05', '11:31:53 PM', '1', NULL, NULL, NULL),
(111, '50', '60', NULL, NULL, '1', '', '6', '12', '20', '19', '31', '300', NULL, 'received', '2022-07-05', '11:54:45 PM', '1', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bi_report_column_preset_data`
--

CREATE TABLE `bi_report_column_preset_data` (
  `id` int(11) NOT NULL,
  `preset_name` text DEFAULT NULL,
  `report_title_ref_id` text DEFAULT NULL,
  `columnRefIds` text DEFAULT NULL,
  `columnWidths` text DEFAULT NULL,
  `columnAlign` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bi_report_column_preset_data`
--

INSERT INTO `bi_report_column_preset_data` (`id`, `preset_name`, `report_title_ref_id`, `columnRefIds`, `columnWidths`, `columnAlign`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(6, 'PO Details', '1', '3,4,5,6,9,1,2,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24', '10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,-110%', 'left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left', '2021-11-04', '11:29:17 AM', '1', '2021-11-05', '06:53:26 PM', '1'),
(7, 'PO Receive Details', '2', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,31,20,21,22,23,24,25,26,27,28,29,30,32,33,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51', '10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,-380%', 'left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left', '2021-11-05', '11:19:35 AM', '1', '2021-12-18', '01:20:28 PM', '1'),
(8, 'So Details', '3', '1,2,3,4,5,6,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26', '10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,-130%', 'left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left', '2021-11-05', '11:20:31 AM', '1', NULL, NULL, NULL),
(9, 'So Delivery Details', '4', '1,2,3,4,5,6,7,8,9,10,11,12,13,14,16', '10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,-40%', 'left,left,left,left,left,left,left,left,left,left,left,left,left,left,left', '2021-11-05', '11:24:13 AM', '1', NULL, NULL, NULL),
(10, 'PO Report for Seller', '1', '1,2,9,12,18,11', '10%,10%,30%,26%,14%,10%', 'left,left,left,left,left,left', '2021-11-08', '12:13:18 PM', '1', '2021-12-13', '04:32:48 AM', '1'),
(11, 'PO Pending Report', '1', '1,2,12,4,3,18,11,19', '10%,10%,10%,10%,10%,10%,10%,30%', 'left,left,left,left,left,left,left,left', '2021-11-08', '12:19:20 PM', '1', NULL, NULL, NULL),
(12, 'Sample RE List', '24', '0,1,2,3,4,5,6,7,8,9,11,10,12,13,14', '10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,-40%', 'left,left,left,left,left,left,left,left,left,left,left,left,left,left,left', '2021-11-25', '02:47:10 AM', '1', NULL, NULL, NULL),
(13, 'PO Pending', '1', '1,2,4,3,18,20,9,23', '10%,10%,10%,10%,10%,10%,10%,30%', 'left,left,left,left,left,left,left,left', '2021-11-27', '06:20:19 PM', '1', NULL, NULL, NULL),
(14, 'SO Pending', '3', '1,2,10,12,4,3,19,11,22', '10%,10%,10%,10%,10%,10%,10%,10%,20%', 'left,left,left,left,left,left,left,left,left', '2021-11-30', '12:37:26 PM', '1', '2021-11-30', '12:43:23 PM', '1'),
(15, 'PO Rec All', '2', '0,1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51', '10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,-390%', 'left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left', '2021-12-12', '10:47:12 PM', '1', NULL, NULL, NULL),
(16, 'SO Delivery All', '4', '0,1,2,3,4,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32,33,36,37,38,39,40,41,42,43,44,45,46,47,48,49,50,51,52,53', '10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,-400%', 'left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left,left', '2021-12-18', '09:06:10 PM', '1', '2021-12-19', '03:52:27 PM', '1'),
(17, 'Variety Preset All', '6', '0,1,2,3,4,5,6,7,8,9,10,11,12', '10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,10%,-20%', 'left,left,left,left,left,left,left,left,left,left,left,left,left', '2021-12-19', '04:54:39 PM', '1', NULL, NULL, NULL),
(18, 'This is preset # 1', '15', '0,1,2,3,6,7', '10%,10%,10%,10%,10%,50%', 'left,left,left,left,left,left', '2021-12-19', '06:15:56 PM', '1', NULL, NULL, NULL),
(19, 'Arif Preset', '1', '0,1,2,3,25', '10%,10%,11%,59%,10%', 'left,left,left,left,left', '2022-05-21', '06:33:36 PM', '5', '2022-05-21', '06:36:46 PM', '5');

-- --------------------------------------------------------

--
-- Table structure for table `bi_report_column_preset_title`
--

CREATE TABLE `bi_report_column_preset_title` (
  `id` int(11) NOT NULL,
  `report_title` text DEFAULT NULL,
  `report_main_table` text DEFAULT NULL,
  `date_col_name` text DEFAULT NULL,
  `possible_status` text DEFAULT NULL,
  `where_condition` text DEFAULT NULL,
  `col_data` text NOT NULL,
  `filter_data` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bi_report_column_preset_title`
--

INSERT INTO `bi_report_column_preset_title` (`id`, `report_title`, `report_main_table`, `date_col_name`, `possible_status`, `where_condition`, `col_data`, `filter_data`) VALUES
(1, 'Purchase Order List', 'bi_po', NULL, '[{\"value\":\"pending\",\"label\":\"Pending\"},{\"value\":\"partial\",\"label\":\"Partial\"},{\"value\":\"received\",\"label\":\"Received\"},{\"value\":\"deleted\",\"label\":\"Deleted\"}]', NULL, '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"PO Number\", \"colName\": \"po_number\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"PO Date\", \"colName\": \"po_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Account Title\", \"colName\": \"ac_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"coaat\", \"leftJoinData\": [\"ac_name\", \"bi_coa\"], \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Item Name\", \"colName\": \"item_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"liin\", \"leftJoinData\": [\"item_name\", \"bi_list_item\"], \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Variety\", \"colName\": \"variety_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"lvvn\", \"leftJoinData\": [\"variety_title\", \"bi_list_variety\"], \"type\": \"main\" },\r\n  { \"value\": \"6\", \"label\": \"Origin\", \"colName\": \"origin_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"loon\", \"leftJoinData\": [\"origin\", \"bi_list_origin\"], \"type\": \"main\" },\r\n  { \"value\": \"7\", \"label\": \"Model\", \"colName\": \"model_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"lmmn\", \"leftJoinData\": [\"model_title\", \"bi_list_model\"], \"type\": \"mobile\" },\r\n  { \"value\": \"8\", \"label\": \"Brand\", \"colName\": \"brand_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"lbbn\", \"leftJoinData\": [\"brand\", \"bi_list_brand\"], \"type\": \"mobile\" },\r\n  { \"value\": \"9\", \"label\": \"Seller\", \"colName\": \"seller_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"coase\", \"leftJoinData\": [\"ac_name\", \"bi_coa\"], \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"Buyer as company\", \"colName\": \"buyer_as_company_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"comcn\", \"leftJoinData\": [\"company_name\", \"bi_companies\"], \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Quantity\", \"colName\": \"quantity\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"12\", \"label\": \"Broker Name\", \"colName\": \"broker_ref_id\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"13\", \"label\": \"Brokery Type\", \"colName\": \"broker_type_ref_id\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"14\", \"label\": \"Brokery Ratio\", \"colName\": \"brokery_value\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"15\", \"label\": \"On Account Of\", \"colName\": \"on_account_ref_id\", \"sortType\": \"string\", \"type\": \"main\" },\r\n  { \"value\": \"16\", \"label\": \"On Account Type\", \"colName\": \"on_account_type_ref_id\", \"sortType\": \"string\", \"type\": \"main\" },\r\n  { \"value\": \"17\", \"label\": \"On Account Quantity\", \"colName\": \"on_account_value\", \"sortType\": \"number\", \"type\": \"main\" },\r\n  { \"value\": \"18\", \"label\": \"Purchase Price\", \"colName\": \"purchase_price\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"19\", \"label\": \"Term As\", \"colName\": \"term_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"dlta\", \"leftJoinData\": [\"name\", \"bi_dropdown_list\"], \"type\": \"mutual\" },\r\n  { \"value\": \"20\", \"label\": \"Term Days\", \"colName\": \"term_days\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"21\", \"label\": \"Term Date\", \"colName\": \"term_date\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"22\", \"label\": \"Packing\", \"colName\": \"packing_ref_id\", \"sortType\": \"number\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"lppn\", \"leftJoinData\": [\"packing_title\", \"bi_list_packing\"], \"type\": \"main\" },\r\n  { \"value\": \"23\", \"label\": \"Remarks\", \"colName\": \"remarks\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"24\", \"label\": \"Sukri Ratio\", \"colName\": \"sukriRatio\", \"sortType\": \"number\", \"type\": \"main\" },\r\n  { \"value\": \"25\", \"label\": \"Status\", \"colName\": \"status\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"26\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"27\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"28\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"29\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"30\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"31\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"32\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"33\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', '[{ \"key\": \"1\", \"value\": \"po_date\", \"label\": \"PO Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"2\", \"value\": \"ac_ref_id\", \"label\": \"Account Title\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'4\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"3\", \"value\": \"item_ref_id\", \"label\": \"Item\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_list_item\", \"colName\": \"id AS value,item_name AS label\", \"type\": \"mutual\" },\r\n  { \"key\": \"4\", \"value\": \"variety_ref_id\", \"label\": \"Variety\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_list_variety AS vt\", \"colName\": \"vt.id AS value,CONCAT(vt.variety_title,\' (\',it.item_abbr,\')\') AS label\", \"leftJoin\": [\"bi_list_item AS it\", \"vt.item_ref_id = it.id\"], \"type\": \"main\" },\r\n  { \"key\": \"5\", \"value\": \"origin_ref_id\", \"label\": \"Origin\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_list_origin\", \"colName\": \"id AS value,origin AS label\", \"type\": \"main\" },\r\n  { \"key\": \"6\", \"value\": \"model_ref_id\", \"label\": \"Model\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_list_model\", \"colName\": \"id AS value,model_title AS label\", \"type\": \"mobile\" },\r\n  { \"key\": \"7\", \"value\": \"brand_ref_id\", \"label\": \"Brand\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_list_brand\", \"colName\": \"id AS value,brand AS label\", \"type\": \"mobile\" },\r\n  { \"key\": \"8\", \"value\": \"seller_ref_id\", \"label\": \"Seller\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'1\' OR ac_category_ref_id_joint LIKE \'%1%\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"9\", \"value\": \"buyer_as_company_ref_id\", \"label\": \"Company\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_companies\", \"colName\": \"id AS value,company_name AS label\", \"type\": \"mutual\" },\r\n  { \"key\": \"10\", \"value\": \"quantity\", \"label\": \"Quantity\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"11\", \"value\": \"broker_ref_id\", \"label\": \"Broker\", \"mode\": \"json\", \"operator\": \"3\", \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'3\' OR ac_category_ref_id_joint LIKE \'%3%\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"12\", \"value\": \"broker_type_ref_id\", \"label\": \"Brokery Type\", \"mode\": \"json\", \"operator\": \"3\", \"tableName\": \"bi_dropdown_list\", \"colName\": \"id AS value,name AS label\", \"whereCon\": \"list_name = \'brokery_rate\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"13\", \"value\": \"brokery_value\", \"label\": \"Brokery Value\", \"mode\": \"jsonInt\", \"operator\": \"3\", \"type\": \"mutual\" },\r\n  { \"key\": \"14\", \"value\": \"on_account_ref_id\", \"label\": \"On Account Of\", \"mode\": \"json\", \"operator\": \"3\", \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'2\' OR ac_category_ref_id_joint LIKE \'%2%\'\", \"type\": \"main\" },\r\n  { \"key\": \"15\", \"value\": \"on_account_type_ref_id\", \"label\": \"On Account Of Type\", \"mode\": \"json\", \"operator\": \"3\", \"tableName\": \"bi_dropdown_list\", \"colName\": \"id AS value,name AS label\", \"whereCon\": \"list_name = \'on_account\'\", \"type\": \"main\" },\r\n  { \"key\": \"16\", \"value\": \"on_account_value\", \"label\": \"On Account Of Value\", \"mode\": \"jsonInt\", \"operator\": \"3\", \"type\": \"main\" },\r\n  { \"key\": \"17\", \"value\": \"purchase_price\", \"label\": \"Purchase Price\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"18\", \"value\": \"term_ref_id\", \"label\": \"Term\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_dropdown_list\", \"colName\": \"id AS value,name AS label\", \"whereCon\": \"list_name = \'term\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"19\", \"value\": \"term_days\", \"label\": \"Term Days\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"20\", \"value\": \"term_date\", \"label\": \"Term Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"21\", \"value\": \"packing_ref_id\", \"label\": \"Packing\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_list_packing\", \"colName\": \"id AS value,packing_title AS label\", \"type\": \"main\" },\r\n  { \"key\": \"22\", \"value\": \"sukriRatio\", \"label\": \"Sukri Ratio\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"23\", \"value\": \"inserted_date\", \"label\": \"Inserted Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"24\", \"value\": \"inserted_time\", \"label\": \"Inserted Time\", \"mode\": \"time\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"25\", \"value\": \"inserted_by\", \"label\": \"Inserted By\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_users\", \"colName\": \"id AS value,CONCAT(first_name,\' \',last_name) AS label\", \"whereCon\": \"role != \'1\'\", \"type\": \"main\" },\r\n  { \"key\": \"26\", \"value\": \"updated_date\", \"label\": \"Updated Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"27\", \"value\": \"updated_time\", \"label\": \"Updated Time\", \"mode\": \"time\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"28\", \"value\": \"updated_by\", \"label\": \"Updated By\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_users\", \"colName\": \"id AS value,CONCAT(first_name,\' \',last_name) AS label\", \"whereCon\": \"role != \'1\'\", \"type\": \"main\" }]'),
(2, 'PO Receive List', 'bi_por', NULL, NULL, NULL, '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"Date\", \"colName\": \"por_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"PO Number\", \"colName\": \"po_po_number\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpopn\", \"leftJoinWithIdData\": [\"po_number\", \"po_ref_id\", \"bi_po\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"PO Date\", \"colName\": \"po_po_date\", \"sortType\": \"date\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpopd\", \"leftJoinWithIdData\": [\"po_date\", \"po_ref_id\", \"bi_po\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Receiving Mode\", \"colName\": \"receiving_mode\", \"sortType\": \"string\", \"type\": \"main\" },\r\n  { \"value\": \"5\", \"label\": \"Godown\", \"colName\": \"godown_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"glgn\", \"leftJoinData\": [\"godown_name\", \"bi_list_godown\"], \"type\": \"main\" },\r\n  { \"value\": \"6\", \"label\": \"No of Bags\", \"colName\": \"no_of_bags\", \"sortType\": \"number\", \"type\": \"main\" },\r\n  { \"value\": \"7\", \"label\": \"Truck Number\", \"colName\": \"truck_number\", \"sortType\": \"string\", \"type\": \"main\" },\r\n  { \"value\": \"8\", \"label\": \"Loader\", \"colName\": \"loader_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"llln\", \"leftJoinData\": [\"loader_name\", \"bi_list_loader\"], \"type\": \"main\" },\r\n  { \"value\": \"9\", \"label\": \"Transporter\", \"colName\": \"transporter_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"lttn\", \"leftJoinData\": [\"transporter_name\", \"bi_list_transporter\"], \"type\": \"main\" },\r\n  { \"value\": \"10\", \"label\": \"Brokery\", \"colName\": \"totalBrokery\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Sukri\", \"colName\": \"sukri\", \"sortType\": \"number\", \"type\": \"main\" },\r\n  { \"value\": \"12\", \"label\": \"Remarks\", \"colName\": \"remarks\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"13\", \"label\": \"Lot Number\", \"colName\": \"lot_ref_id\", \"sortType\": \"string\", \"type\": \"main\" },\r\n  { \"value\": \"14\", \"label\": \"Quantity\", \"colName\": \"lotOrCrossSOQuantity\", \"sortType\": \"number\", \"status\": \"empty\", \"requiredCol\": [\"lot_quantity\", \"cross_sor_quantity\"], \"type\": \"main\" },\r\n  { \"value\": \"15\", \"label\": \"Lot Quantity\", \"colName\": \"lot_quantity\", \"sortType\": \"number\", \"type\": \"main\" },\r\n  { \"value\": \"16\", \"label\": \"Cross Quantity\", \"colName\": \"cross_sor_quantity\", \"sortType\": \"number\", \"type\": \"main\" },\r\n  { \"value\": \"17\", \"label\": \"Purchase Price\", \"colName\": \"po_purchase_price\", \"sortType\": \"number\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpopp\", \"leftJoinWithIdData\": [\"purchase_price\", \"po_ref_id\", \"bi_po\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"18\", \"label\": \"Amount\", \"colName\": \"por_amount\", \"sortType\": \"number\", \"status\": \"custom\", \"requiredCol\": [\"lot_quantity\", \"cross_sor_quantity\"], \"requiredCustomCol\": [\"po_purchase_price\"], \"type\": \"mutual\" },\r\n  { \"value\": \"19\", \"label\": \"Net Brokery\", \"colName\": \"po_net_brokery\", \"sortType\": \"number\", \"status\": \"custom\", \"requiredCol\": [\"totalBrokery\", \"sukri\"], \"type\": \"mutual\" },\r\n  { \"value\": \"20\", \"label\": \"SO Number\", \"colName\": \"cross_so_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"sosn\", \"leftJoinData\": [\"so_number\", \"bi_so\"], \"type\": \"main\" },\r\n  { \"value\": \"21\", \"label\": \"Cross By\", \"colName\": \"cross_by\", \"sortType\": \"string\", \"type\": \"main\" },\r\n  { \"value\": \"22\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"string\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"23\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"24\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"25\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"26\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"27\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"28\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"29\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"30\", \"label\": \"Account Title\", \"colName\": \"ac_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpoat\", \"leftJoinWithIdData\": [\"ac_ref_id\", \"po_ref_id\", \"bi_po\", false, \"ac_name\", \"bi_coa\"], \"type\": \"mutual\" },\r\n  { \"value\": \"31\", \"label\": \"Item Name\", \"colName\": \"item_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpoin\", \"leftJoinWithIdData\": [\"item_ref_id\", \"po_ref_id\", \"bi_po\", false, \"item_name\", \"bi_list_item\"], \"type\": \"mutual\" },\r\n  { \"value\": \"32\", \"label\": \"Variety\", \"colName\": \"variety_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpovn\", \"leftJoinWithIdData\": [\"variety_ref_id\", \"po_ref_id\", \"bi_po\", false, \"variety_title\", \"bi_list_variety\"], \"type\": \"main\" },\r\n  { \"value\": \"33\", \"label\": \"Origin\", \"colName\": \"origin_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpoon\", \"leftJoinWithIdData\": [\"origin_ref_id\", \"po_ref_id\", \"bi_po\", false, \"origin\", \"bi_list_origin\"], \"type\": \"main\" },\r\n  { \"value\": \"34\", \"label\": \"Model\", \"colName\": \"model_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpomn\", \"leftJoinWithIdData\": [\"model_ref_id\", \"po_ref_id\", \"bi_po\", false, \"model_title\", \"bi_list_model\"], \"type\": \"mobile\" },\r\n  { \"value\": \"35\", \"label\": \"Brand\", \"colName\": \"brand_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpobrn\", \"leftJoinWithIdData\": [\"brand_ref_id\", \"po_ref_id\", \"bi_po\", false, \"brand\", \"bi_list_brand\"], \"type\": \"mobile\" },\r\n  { \"value\": \"36\", \"label\": \"Seller\", \"colName\": \"seller_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditposn\", \"leftJoinWithIdData\": [\"seller_ref_id\", \"po_ref_id\", \"bi_po\", false, \"ac_name\", \"bi_coa\"], \"type\": \"mutual\" },\r\n  { \"value\": \"37\", \"label\": \"Buyer as Company\", \"colName\": \"buyer_as_company_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpocn\", \"leftJoinWithIdData\": [\"buyer_as_company_ref_id\", \"po_ref_id\", \"bi_po\", false, \"company_name\", \"bi_companies\"], \"type\": \"mutual\" },\r\n  { \"value\": \"38\", \"label\": \"PO Quantity\", \"colName\": \"po_quantity\", \"sortType\": \"number\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpoqt\", \"leftJoinWithIdData\": [\"quantity\", \"po_ref_id\", \"bi_po\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"39\", \"label\": \"Broker Name\", \"colName\": \"po_broker_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpobyn\", \"leftJoinWithIdData\": [\"broker_ref_id\", \"po_ref_id\", \"bi_po\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"40\", \"label\": \"Brokery Type\", \"colName\": \"po_broker_type_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpobt\", \"leftJoinWithIdData\": [\"broker_type_ref_id\", \"po_ref_id\", \"bi_po\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"41\", \"label\": \"Brokery Ratio\", \"colName\": \"po_brokery_value\", \"sortType\": \"number\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpobv\", \"leftJoinWithIdData\": [\"brokery_value\", \"po_ref_id\", \"bi_po\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"42\", \"label\": \"On Account Of\", \"colName\": \"po_on_account_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpooa\", \"leftJoinWithIdData\": [\"on_account_ref_id\", \"po_ref_id\", \"bi_po\", true], \"type\": \"main\" },\r\n  { \"value\": \"43\", \"label\": \"On Account Type\", \"colName\": \"po_on_account_type_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpoot\", \"leftJoinWithIdData\": [\"on_account_type_ref_id\", \"po_ref_id\", \"bi_po\", true], \"type\": \"main\" },\r\n  { \"value\": \"44\", \"label\": \"On Account Quantity\", \"colName\": \"po_on_account_value\", \"sortType\": \"number\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"ldpoovit\", \"leftJoinWithIdData\": [\"on_account_value\", \"po_ref_id\", \"bi_po\", true], \"type\": \"main\" },\r\n  { \"value\": \"45\", \"label\": \"Term As\", \"colName\": \"term_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpotn\", \"leftJoinWithIdData\": [\"term_ref_id\", \"po_ref_id\", \"bi_po\", false, \"name\", \"bi_dropdown_list\"], \"type\": \"mutual\" },\r\n  { \"value\": \"46\", \"label\": \"Term Days\", \"colName\": \"po_term_days\", \"sortType\": \"number\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpotday\", \"leftJoinWithIdData\": [\"term_days\", \"po_ref_id\", \"bi_po\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"47\", \"label\": \"Term Date\", \"colName\": \"po_term_date\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpotdate\", \"leftJoinWithIdData\": [\"term_date\", \"po_ref_id\", \"bi_po\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"48\", \"label\": \"Packing\", \"colName\": \"packing_ref_id\", \"sortType\": \"number\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpopk\", \"leftJoinWithIdData\": [\"packing_ref_id\", \"po_ref_id\", \"bi_po\", false, \"packing_title\", \"bi_list_packing\"], \"type\": \"main\" },\r\n  { \"value\": \"49\", \"label\": \"PO Remarks\", \"colName\": \"po_remarks\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditporm\", \"leftJoinWithIdData\": [\"remarks\", \"po_ref_id\", \"bi_po\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"50\", \"label\": \"Sukri Ratio\", \"colName\": \"po_sukriRatio\", \"sortType\": \"number\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditposr\", \"leftJoinWithIdData\": [\"sukriRatio\", \"po_ref_id\", \"bi_po\", true], \"type\": \"main\" },\r\n  { \"value\": \"51\", \"label\": \"PO Status\", \"colName\": \"po_status\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditpost\", \"leftJoinWithIdData\": [\"status\", \"po_ref_id\", \"bi_po\", true], \"type\": \"mutual\" }]', '[{ \"key\": \"1\", \"value\": \"por_date\", \"label\": \"Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"2\", \"value\": \"receiving_mode\", \"label\": \"Received Mode\", \"mode\": \"string\", \"operator\": \"1\", \"dropdownValue\": [{ \"label\": \"By SO\", \"value\": \"by_so\", \"key\": \"1\" }, { \"label\": \"By Godown\", \"value\": \"by_godown\", \"key\": \"2\" }], \"type\": \"mutual\" },\r\n  { \"key\": \"3\", \"value\": \"godown_ref_id\", \"label\": \"Godown\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_list_godown\", \"colName\": \"id AS value,godown_name AS label\", \"type\": \"main\" },\r\n  { \"key\": \"4\", \"value\": \"no_of_bags\", \"label\": \"No of Bags\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"5\", \"value\": \"truck_number\", \"label\": \"Truck Number\", \"mode\": \"stringType\", \"operator\": \"1\", \"type\": \"main\" },\r\n  { \"key\": \"6\", \"value\": \"loader_ref_id\", \"label\": \"Loader\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_list_loader\", \"colName\": \"id AS value,loader_name AS label\", \"type\": \"main\" },\r\n  { \"key\": \"7\", \"value\": \"transporter_ref_id\", \"label\": \"Transporter\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_list_transporter\", \"colName\": \"id AS value,transporter_name AS label\", \"type\": \"main\" },\r\n  { \"key\": \"8\", \"value\": \"totalBrokery\", \"label\": \"Brokery\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"9\", \"value\": \"totalBrokery%\", \"label\": \"Net Brokery\", \"mode\": \"intLess\", \"lessCol\": \"sukri\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"10\", \"value\": \"sukri\", \"label\": \"Sukri\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"11\", \"value\": \"lot_ref_id\", \"label\": \"Lot Number\", \"mode\": \"json\", \"operator\": \"3\", \"tableName\": \"bi_lot_list AS lt\", \"colName\": \"lt.id AS value,CONCAT(lt.lot_number,\' (\',gd.godown_abbr,\')\') AS label\", \"leftJoin\": [\"bi_list_godown AS gd\", \"lt.godown_ref_id = gd.id\"], \"type\": \"main\" },\r\n  { \"key\": \"12\", \"value\": \"lot_quantity\", \"label\": \"Lot Quantity\", \"mode\": \"jsonInt\", \"operator\": \"3\", \"type\": \"main\" },\r\n  { \"key\": \"13\", \"value\": \"cross_sor_quantity\", \"label\": \"Cross Quantity\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"14\", \"value\": \"cross_so_ref_id\", \"label\": \"SO Number\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_so\", \"colName\": \"id AS value,so_number AS label\", \"type\": \"main\" },\r\n  { \"key\": \"15\", \"value\": \"cross_by\", \"label\": \"Cross By\", \"mode\": \"string\", \"operator\": \"2\", \"dropdownValue\": [{ \"label\": \"PO\", \"value\": \"po\", \"key\": \"1\" }, { \"label\": \"SO\", \"value\": \"so\", \"key\": \"2\" }], \"type\": \"main\" },\r\n  { \"key\": \"16\", \"value\": \"po_date\", \"label\": \"PO Date\", \"mode\": \"date\", \"operator\": \"2\", \"leftJoinParent\": [\"bi_po\", \"lditpopn1\", \"po_ref_id\"], \"type\": \"main\" },\r\n  { \"key\": \"17\", \"value\": \"ac_ref_id\", \"label\": \"Account Title\", \"mode\": \"string\", \"operator\": \"1\", \"leftJoinParent\": [\"bi_coa\", \"lditpoat2\", \"id\", \"lditpopn1\"], \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'4\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"18\", \"value\": \"item_ref_id\", \"label\": \"Item\", \"mode\": \"string\", \"operator\": \"1\", \"leftJoinParent\": [\"bi_list_item\", \"lditpoin2\", \"id\", \"lditpopn1\"], \"tableName\": \"bi_list_item\", \"colName\": \"id AS value,item_name AS label\", \"type\": \"mutual\" },\r\n  { \"key\": \"19\", \"value\": \"variety_ref_id\", \"label\": \"Variety\", \"mode\": \"string\", \"operator\": \"1\", \"leftJoinParent\": [\"bi_list_variety\", \"lditpovn2\", \"id\", \"lditpopn1\"], \"tableName\": \"bi_list_variety AS vt\", \"colName\": \"vt.id AS value,CONCAT(vt.variety_title,\' (\',it.item_abbr,\')\') AS label\", \"leftJoin\": [\"bi_list_item AS it\", \"vt.item_ref_id = it.id\"], \"type\": \"main\" },\r\n  { \"key\": \"20\", \"value\": \"origin_ref_id\", \"label\": \"Origin\", \"mode\": \"string\", \"operator\": \"1\", \"leftJoinParent\": [\"bi_list_origin\", \"lditpoon2\", \"id\", \"lditpopn1\"], \"tableName\": \"bi_list_origin\", \"colName\": \"id AS value,origin AS label\", \"type\": \"main\" },\r\n  { \"key\": \"21\", \"value\": \"model_ref_id\", \"label\": \"Model\", \"mode\": \"string\", \"operator\": \"1\", \"leftJoinParent\": [\"bi_list_model\", \"lditpomn2\", \"id\", \"lditpopn1\"], \"tableName\": \"bi_list_model\", \"colName\": \"id AS value,model_title AS label\", \"type\": \"mobile\" },\r\n  { \"key\": \"22\", \"value\": \"brand_ref_id\", \"label\": \"Brand\", \"mode\": \"string\", \"operator\": \"1\", \"leftJoinParent\": [\"bi_list_brand\", \"lditpobrn\", \"id\", \"lditpopn1\"], \"tableName\": \"bi_list_brand\", \"colName\": \"id AS value,brand AS label\", \"type\": \"mobile\" },\r\n  { \"key\": \"23\", \"value\": \"seller_ref_id\", \"label\": \"Seller\", \"mode\": \"string\", \"operator\": \"1\", \"leftJoinParent\": [\"bi_coa\", \"lditposn2\", \"id\", \"lditpopn1\"], \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'1\' OR ac_category_ref_id_joint LIKE \'%1%\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"24\", \"value\": \"buyer_as_company_ref_id\", \"label\": \"Company\", \"mode\": \"string\", \"operator\": \"1\", \"leftJoinParent\": [\"bi_companies\", \"lditpocn2\", \"id\", \"lditpopn1\"], \"tableName\": \"bi_companies\", \"colName\": \"id AS value,company_name AS label\", \"type\": \"mutual\" },\r\n  { \"key\": \"25\", \"value\": \"parent_filter_quantity\", \"label\": \"PO Quantity\", \"mode\": \"int\", \"operator\": \"2\", \"leftJoinParent\": [\"bi_po\", \"lditpopn1\", \"po_ref_id\"], \"type\": \"mutual\" },\r\n  { \"key\": \"26\", \"value\": \"parent_filter_broker_ref_id\", \"label\": \"Broker\", \"mode\": \"json\", \"operator\": \"3\", \"leftJoinParent\": [\"bi_po\", \"lditpopn1\", \"po_ref_id\"], \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'3\' OR ac_category_ref_id_joint LIKE \'%3%\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"27\", \"value\": \"parent_filter_broker_type_ref_id\", \"label\": \"Brokery Type\", \"mode\": \"json\", \"operator\": \"3\", \"leftJoinParent\": [\"bi_po\", \"lditpopn1\", \"po_ref_id\"], \"tableName\": \"bi_dropdown_list\", \"colName\": \"id AS value,name AS label\", \"whereCon\": \"list_name = \'brokery_rate\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"28\", \"value\": \"parent_filter_brokery_value\", \"label\": \"Brokery Value\", \"mode\": \"jsonInt\", \"operator\": \"3\", \"leftJoinParent\": [\"bi_po\", \"lditpopn1\", \"po_ref_id\"], \"type\": \"mutual\" },\r\n  { \"key\": \"29\", \"value\": \"parent_filter_on_account_ref_id\", \"label\": \"On Account Of\", \"mode\": \"json\", \"operator\": \"3\", \"leftJoinParent\": [\"bi_po\", \"lditpopn1\", \"po_ref_id\"], \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'2\' OR ac_category_ref_id_joint LIKE \'%2%\'\", \"type\": \"main\" },\r\n  { \"key\": \"30\", \"value\": \"parent_filter_on_account_type_ref_id\", \"label\": \"On Account Of Type\", \"mode\": \"json\", \"operator\": \"3\", \"leftJoinParent\": [\"bi_po\", \"lditpopn1\", \"po_ref_id\"], \"tableName\": \"bi_dropdown_list\", \"colName\": \"id AS value,name AS label\", \"whereCon\": \"list_name = \'on_account\'\", \"type\": \"main\" },\r\n  { \"key\": \"31\", \"value\": \"parent_filter_on_account_value\", \"label\": \"On Account Of Value\", \"mode\": \"jsonInt\", \"operator\": \"3\", \"leftJoinParent\": [\"bi_po\", \"lditpopn1\", \"po_ref_id\"], \"type\": \"main\" },\r\n  { \"key\": \"32\", \"value\": \"parent_filter_purchase_price\", \"label\": \"Purchase Price\", \"mode\": \"int\", \"operator\": \"2\", \"leftJoinParent\": [\"bi_po\", \"lditpopn1\", \"po_ref_id\"], \"type\": \"mutual\" },\r\n  { \"key\": \"33\", \"value\": \"term_ref_id\", \"label\": \"Term\", \"mode\": \"string\", \"operator\": \"1\", \"leftJoinParent\": [\"bi_dropdown_list\", \"lditpotn2\", \"id\", \"lditpopn1\"], \"tableName\": \"bi_dropdown_list\", \"colName\": \"id AS value,name AS label\", \"whereCon\": \"list_name = \'term\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"34\", \"value\": \"parent_filter_term_days\", \"label\": \"Term Days\", \"mode\": \"int\", \"operator\": \"2\", \"leftJoinParent\": [\"bi_po\", \"lditpopn1\", \"po_ref_id\"], \"type\": \"mutual\" },\r\n  { \"key\": \"35\", \"value\": \"parent_filter_term_date\", \"label\": \"Term Date\", \"mode\": \"date\", \"operator\": \"2\", \"leftJoinParent\": [\"bi_po\", \"lditpopn1\", \"po_ref_id\"], \"type\": \"mutual\" },\r\n  { \"key\": \"36\", \"value\": \"packing_ref_id\", \"label\": \"Packing\", \"mode\": \"string\", \"operator\": \"1\", \"leftJoinParent\": [\"bi_list_packing\", \"lditpopk2\", \"id\", \"lditpopn1\"], \"tableName\": \"bi_list_packing\", \"colName\": \"id AS value,packing_title AS label\", \"type\": \"main\" },\r\n  { \"key\": \"37\", \"value\": \"parent_filter_sukriRatio\", \"label\": \"Sukri Ratio\", \"mode\": \"int\", \"operator\": \"2\", \"leftJoinParent\": [\"bi_po\", \"lditpopn1\", \"po_ref_id\"], \"type\": \"main\" },\r\n  { \"key\": \"38\", \"value\": \"inserted_date\", \"label\": \"Inserted Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"39\", \"value\": \"inserted_time\", \"label\": \"Inserted Time\", \"mode\": \"time\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"40\", \"value\": \"inserted_by\", \"label\": \"Inserted By\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_users\", \"colName\": \"id AS value,CONCAT(first_name,\' \',last_name) AS label\", \"whereCon\": \"role != \'1\'\", \"type\": \"main\" },\r\n  { \"key\": \"41\", \"value\": \"updated_date\", \"label\": \"Updated Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"42\", \"value\": \"updated_time\", \"label\": \"Updated Time\", \"mode\": \"time\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"43\", \"value\": \"updated_by\", \"label\": \"Updated By\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_users\", \"colName\": \"id AS value,CONCAT(first_name,\' \',last_name) AS label\", \"whereCon\": \"role != \'1\'\", \"type\": \"main\" }]'),
(3, 'Sale Order List', 'bi_so', NULL, '[{\"value\":\"pending\", \"label\":\"Pending\"},{\"value\":\"partial\", \"label\":\"Partial\"},{\"value\":\"delivered\", \"label\":\"Delivered\"},{\"value\":\"deleted\", \"label\":\"Deleted\"}]', NULL, '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"SO Number\", \"colName\": \"so_number\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"Date\", \"colName\": \"so_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Account Title\", \"colName\": \"ac_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"coaat\", \"leftJoinData\": [\"ac_name\", \"bi_coa\"], \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Item\", \"colName\": \"item_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"liin\", \"leftJoinData\": [\"item_name\", \"bi_list_item\"], \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Variety\", \"colName\": \"variety_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"lvvn\", \"leftJoinData\": [\"variety_title\", \"bi_list_variety\"], \"type\": \"main\" },\r\n  { \"value\": \"6\", \"label\": \"Origin\", \"colName\": \"origin_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"loon\", \"leftJoinData\": [\"origin\", \"bi_list_origin\"], \"type\": \"main\" },\r\n  { \"value\": \"7\", \"label\": \"Model\", \"colName\": \"model_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"lmmn\", \"leftJoinData\": [\"model_title\", \"bi_list_model\"], \"type\": \"mobile\" },\r\n  { \"value\": \"8\", \"label\": \"Brand\", \"colName\": \"brand_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"lbbn\", \"leftJoinData\": [\"brand\", \"bi_list_brand\"], \"type\": \"mobile\" },\r\n  { \"value\": \"9\", \"label\": \"Seller\", \"colName\": \"seller_as_company_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"comcn\", \"leftJoinData\": [\"company_name\", \"bi_companies\"], \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"Buyer\", \"colName\": \"buyer_ref_id\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Quantity\", \"colName\": \"quantity\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"12\", \"label\": \"Broker\", \"colName\": \"broker_ref_id\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"13\", \"label\": \"Brokery type\", \"colName\": \"broker_type_ref_id\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"14\", \"label\": \"Brokery Ratio\", \"colName\": \"brokery_value\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"15\", \"label\": \"On Account of\", \"colName\": \"on_acc_buyer_reduce_id\", \"sortType\": \"string\", \"type\": \"main\" },\r\n  { \"value\": \"16\", \"label\": \"On Account Type\", \"colName\": \"on_acc_buyer_reduce_type\", \"sortType\": \"string\", \"type\": \"main\" },\r\n  { \"value\": \"17\", \"label\": \"On Acc Percentage\", \"colName\": \"on_acc_buyer_reduce_percentage\", \"sortType\": \"number\", \"type\": \"main\" },\r\n  { \"value\": \"18\", \"label\": \"On Acc Quantity\", \"colName\": \"on_acc_buyer_reduce_qty\", \"sortType\": \"number\", \"type\": \"main\" },\r\n  { \"value\": \"19\", \"label\": \"Selling Price\", \"colName\": \"selling_price\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"20\", \"label\": \"Bags\", \"colName\": \"bags\", \"sortType\": \"number\", \"type\": \"main\" },\r\n  { \"value\": \"21\", \"label\": \"Term\", \"colName\": \"term_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"dltn\", \"leftJoinData\": [\"name\", \"bi_dropdown_list\"], \"type\": \"mutual\" },\r\n  { \"value\": \"22\", \"label\": \"Term Days\", \"colName\": \"term_days\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"23\", \"label\": \"Term Date\", \"colName\": \"term_date\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"24\", \"label\": \"Packing\", \"colName\": \"packing_ref_id\", \"sortType\": \"number\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"lppn\", \"leftJoinData\": [\"packing_title\", \"bi_list_packing\"], \"type\": \"main\" },\r\n  { \"value\": \"25\", \"label\": \"Remarks\", \"colName\": \"remarks\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"26\", \"label\": \"Sukri Ratio\", \"colName\": \"sukriRatio\", \"sortType\": \"number\", \"type\": \"main\" },\r\n  { \"value\": \"27\", \"label\": \"Status\", \"colName\": \"status\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"28\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"29\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"30\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"31\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"32\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"33\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"34\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"35\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', '[{ \"key\": \"1\", \"value\": \"so_date\", \"label\": \"SO Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"2\", \"value\": \"ac_ref_id\", \"label\": \"Account Title\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'4\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"3\", \"value\": \"item_ref_id\", \"label\": \"Item\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_list_item\", \"colName\": \"id AS value,item_name AS label\", \"type\": \"mutual\" },\r\n  { \"key\": \"4\", \"value\": \"variety_ref_id\", \"label\": \"Variety\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_list_variety AS vt\", \"colName\": \"vt.id AS value,CONCAT(vt.variety_title,\' (\',it.item_abbr,\')\') AS label\", \"leftJoin\": [\"bi_list_item AS it\", \"vt.item_ref_id = it.id\"], \"type\": \"main\" },\r\n  { \"key\": \"5\", \"value\": \"origin_ref_id\", \"label\": \"Origin\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_list_origin\", \"colName\": \"id AS value,origin AS label\", \"type\": \"main\" },\r\n  { \"key\": \"6\", \"value\": \"model_ref_id\", \"label\": \"Model\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_list_model\", \"colName\": \"id AS value,model_title AS label\", \"type\": \"mobile\" },\r\n  { \"key\": \"7\", \"value\": \"brand_ref_id\", \"label\": \"Brand\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_list_brand\", \"colName\": \"id AS value,brand AS label\", \"type\": \"mobile\" },\r\n  { \"key\": \"8\", \"value\": \"seller_as_company_ref_id\", \"label\": \"Company\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_companies\", \"colName\": \"id AS value,company_name AS label\", \"type\": \"mutual\" },\r\n  { \"key\": \"9\", \"value\": \"buyer_ref_id\", \"label\": \"Buyer\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'2\' OR ac_category_ref_id_joint LIKE \'%2%\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"10\", \"value\": \"quantity\", \"label\": \"Quantity\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"11\", \"value\": \"broker_ref_id\", \"label\": \"Broker\", \"mode\": \"json\", \"operator\": \"3\", \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'3\' OR ac_category_ref_id_joint LIKE \'%3%\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"12\", \"value\": \"broker_type_ref_id\", \"label\": \"Brokery Type\", \"mode\": \"json\", \"operator\": \"3\", \"tableName\": \"bi_dropdown_list\", \"colName\": \"id AS value,name AS label\", \"whereCon\": \"list_name = \'brokery_rate\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"13\", \"value\": \"brokery_value\", \"label\": \"Brokery Value\", \"mode\": \"jsonInt\", \"operator\": \"3\", \"type\": \"mutual\" },\r\n  { \"key\": \"14\", \"value\": \"on_acc_buyer_reduce_id\", \"label\": \"On Account Of\", \"mode\": \"json\", \"operator\": \"3\", \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'2\' OR ac_category_ref_id_joint LIKE \'%2%\'\", \"type\": \"main\" },\r\n  { \"key\": \"15\", \"value\": \"on_acc_buyer_reduce_type\", \"label\": \"On Account Of Type\", \"mode\": \"json\", \"operator\": \"3\", \"tableName\": \"bi_dropdown_list\", \"colName\": \"id AS value,name AS label\", \"whereCon\": \"list_name = \'on_account\'\", \"type\": \"main\" },\r\n  { \"key\": \"16\", \"value\": \"on_acc_buyer_reduce_percentage\", \"label\": \"On Account Of Percentage\", \"mode\": \"jsonInt\", \"operator\": \"3\", \"type\": \"main\" },\r\n  { \"key\": \"17\", \"value\": \"on_acc_buyer_reduce_qty\", \"label\": \"On Account Of Quantity\", \"mode\": \"jsonInt\", \"operator\": \"3\", \"type\": \"main\" },\r\n  { \"key\": \"18\", \"value\": \"selling_price\", \"label\": \"Selling Price\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"19\", \"value\": \"bags\", \"label\": \"Bags\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"20\", \"value\": \"term_ref_id\", \"label\": \"Term\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_dropdown_list\", \"colName\": \"id AS value,name AS label\", \"whereCon\": \"list_name = \'term\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"21\", \"value\": \"term_days\", \"label\": \"Term Days\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"22\", \"value\": \"term_date\", \"label\": \"Term Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"23\", \"value\": \"packing_ref_id\", \"label\": \"Packing\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_list_packing\", \"colName\": \"id AS value,packing_title AS label\", \"type\": \"main\" },\r\n  { \"key\": \"24\", \"value\": \"sukriRatio\", \"label\": \"Sukri Ratio\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"25\", \"value\": \"inserted_date\", \"label\": \"Inserted Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"26\", \"value\": \"inserted_time\", \"label\": \"Inserted Time\", \"mode\": \"time\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"27\", \"value\": \"inserted_by\", \"label\": \"Inserted By\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_users\", \"colName\": \"id AS value,CONCAT(first_name,\' \',last_name) AS label\", \"whereCon\": \"role != \'1\'\", \"type\": \"main\" },\r\n  { \"key\": \"28\", \"value\": \"updated_date\", \"label\": \"Updated Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"29\", \"value\": \"updated_time\", \"label\": \"Updated Time\", \"mode\": \"time\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"30\", \"value\": \"updated_by\", \"label\": \"Updated By\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_users\", \"colName\": \"id AS value,CONCAT(first_name,\' \',last_name) AS label\", \"whereCon\": \"role != \'1\'\", \"type\": \"main\" }]');
INSERT INTO `bi_report_column_preset_title` (`id`, `report_title`, `report_main_table`, `date_col_name`, `possible_status`, `where_condition`, `col_data`, `filter_data`) VALUES
(4, 'SO Deliver List', 'bi_sor', NULL, NULL, NULL, '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"Date\", \"colName\": \"sor_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"SO Number\", \"colName\": \"so_so_number\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsosn\", \"leftJoinWithIdData\": [\"so_number\", \"so_ref_id\", \"bi_so\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"PO Date\", \"colName\": \"so_so_date\", \"sortType\": \"date\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsosd\", \"leftJoinWithIdData\": [\"so_date\", \"so_ref_id\", \"bi_so\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Delivery Mode\", \"colName\": \"delivery_mode\", \"sortType\": \"string\", \"type\": \"main\" },\r\n  { \"value\": \"5\", \"label\": \"Godown\", \"colName\": \"godown_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"glgn\", \"leftJoinData\": [\"godown_name\", \"bi_list_godown\"], \"type\": \"main\" },\r\n  { \"value\": \"6\", \"label\": \"No of Bags\", \"colName\": \"no_of_bags\", \"sortType\": \"number\", \"type\": \"main\" },\r\n  { \"value\": \"7\", \"label\": \"Truck Number\", \"colName\": \"truck_number\", \"sortType\": \"string\", \"type\": \"main\" },\r\n  { \"value\": \"8\", \"label\": \"Loader\", \"colName\": \"loader_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"llln\", \"leftJoinData\": [\"loader_name\", \"bi_list_loader\"], \"type\": \"main\" },\r\n  { \"value\": \"9\", \"label\": \"Transporter\", \"colName\": \"transporter_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"lttn\", \"leftJoinData\": [\"transporter_name\", \"bi_list_transporter\"], \"type\": \"main\" },\r\n  { \"value\": \"10\", \"label\": \"Brokery\", \"colName\": \"totalBrokery\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Sukri\", \"colName\": \"sukri\", \"sortType\": \"number\", \"type\": \"main\" },\r\n  { \"value\": \"12\", \"label\": \"Remarks\", \"colName\": \"remarks\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"13\", \"label\": \"Lot Number\", \"colName\": \"lot_ref_id\", \"sortType\": \"string\", \"type\": \"main\" },\r\n  { \"value\": \"14\", \"label\": \"Quantity\", \"colName\": \"lotOrCrossPOQuantity\", \"sortType\": \"number\", \"status\": \"empty\", \"requiredCol\": [\"lot_quantity\", \"cross_por_quantity\"], \"type\": \"mutual\" },\r\n  { \"value\": \"15\", \"label\": \"Lot Quantity\", \"colName\": \"lot_quantity\", \"sortType\": \"string\", \"type\": \"main\" },\r\n  { \"value\": \"16\", \"label\": \"Cross Quantity\", \"colName\": \"cross_por_quantity\", \"sortType\": \"number\", \"type\": \"main\" },\r\n  { \"value\": \"17\", \"label\": \"Selling Price\", \"colName\": \"so_selling_price\", \"sortType\": \"number\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsosp\", \"leftJoinWithIdData\": [\"selling_price\", \"so_ref_id\", \"bi_so\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"18\", \"label\": \"Amount\", \"colName\": \"sor_amount\", \"sortType\": \"number\", \"status\": \"custom\", \"requiredCol\": [\"lot_quantity\", \"cross_por_quantity\"], \"requiredCustomCol\": [\"so_selling_price\"], \"type\": \"mutual\" },\r\n  { \"value\": \"19\", \"label\": \"Net Brokery\", \"colName\": \"so_net_brokery\", \"sortType\": \"number\", \"status\": \"custom\", \"requiredCol\": [\"totalBrokery\", \"sukri\"], \"type\": \"mutual\" },\r\n  { \"value\": \"20\", \"label\": \"PO Number\", \"colName\": \"cross_po_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"popn\", \"leftJoinData\": [\"po_number\", \"bi_po\"], \"type\": \"main\" },\r\n  { \"value\": \"21\", \"label\": \"Cross By\", \"colName\": \"cross_by\", \"sortType\": \"string\", \"type\": \"main\" },\r\n  { \"value\": \"22\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"string\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"23\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"24\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"25\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"26\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"27\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"28\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"29\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"30\", \"label\": \"Account Title\", \"colName\": \"ac_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsoat\", \"leftJoinWithIdData\": [\"ac_ref_id\", \"so_ref_id\", \"bi_so\", false, \"ac_name\", \"bi_coa\"], \"type\": \"mutual\" },\r\n  { \"value\": \"31\", \"label\": \"Item\", \"colName\": \"item_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsoin\", \"leftJoinWithIdData\": [\"item_ref_id\", \"so_ref_id\", \"bi_so\", false, \"item_name\", \"bi_list_item\"], \"type\": \"mutual\" },\r\n  { \"value\": \"32\", \"label\": \"Variety\", \"colName\": \"variety_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsovn\", \"leftJoinWithIdData\": [\"variety_ref_id\", \"so_ref_id\", \"bi_so\", false, \"variety_title\", \"bi_list_variety\"], \"type\": \"main\" },\r\n  { \"value\": \"33\", \"label\": \"Origin\", \"colName\": \"origin_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsoon\", \"leftJoinWithIdData\": [\"origin_ref_id\", \"so_ref_id\", \"bi_so\", false, \"origin\", \"bi_list_origin\"], \"type\": \"main\" },\r\n  { \"value\": \"34\", \"label\": \"Model\", \"colName\": \"model_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsomn\", \"leftJoinWithIdData\": [\"model_ref_id\", \"so_ref_id\", \"bi_so\", false, \"model_title\", \"bi_list_model\"], \"type\": \"mobile\" },\r\n  { \"value\": \"35\", \"label\": \"Brand\", \"colName\": \"brand_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsobrn\", \"leftJoinWithIdData\": [\"brand_ref_id\", \"so_ref_id\", \"bi_so\", false, \"brand\", \"bi_list_brand\"], \"type\": \"mobile\" },\r\n  { \"value\": \"36\", \"label\": \"Seller\", \"colName\": \"seller_as_company_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsocn\", \"leftJoinWithIdData\": [\"seller_as_company_ref_id\", \"so_ref_id\", \"bi_so\", false, \"company_name\", \"bi_companies\"], \"type\": \"mutual\" },\r\n  { \"value\": \"37\", \"label\": \"Buyer\", \"colName\": \"so_buyer_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsobyn\", \"leftJoinWithIdData\": [\"buyer_ref_id\", \"so_ref_id\", \"bi_so\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"38\", \"label\": \"SO Quantity\", \"colName\": \"so_quantity\", \"sortType\": \"number\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsoqt\", \"leftJoinWithIdData\": [\"quantity\", \"so_ref_id\", \"bi_so\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"39\", \"label\": \"Broker\", \"colName\": \"so_broker_ref_id\", \"sortType\": \"number\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsobn\", \"leftJoinWithIdData\": [\"broker_ref_id\", \"so_ref_id\", \"bi_so\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"40\", \"label\": \"Brokery type\", \"colName\": \"so_broker_type_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsobt\", \"leftJoinWithIdData\": [\"broker_type_ref_id\", \"so_ref_id\", \"bi_so\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"41\", \"label\": \"Brokery Ratio\", \"colName\": \"so_brokery_value\", \"sortType\": \"number\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsobv\", \"leftJoinWithIdData\": [\"brokery_value\", \"so_ref_id\", \"bi_so\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"42\", \"label\": \"On Account of\", \"colName\": \"so_on_acc_buyer_reduce_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsoon\", \"leftJoinWithIdData\": [\"on_acc_buyer_reduce_id\", \"so_ref_id\", \"bi_so\", true], \"type\": \"main\" },\r\n  { \"value\": \"43\", \"label\": \"On Account Type\", \"colName\": \"so_on_acc_buyer_reduce_type\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsoot\", \"leftJoinWithIdData\": [\"on_acc_buyer_reduce_type\", \"so_ref_id\", \"bi_so\", true], \"type\": \"main\" },\r\n  { \"value\": \"44\", \"label\": \"On Acc Percentage\", \"colName\": \"so_on_acc_buyer_reduce_percentage\", \"sortType\": \"number\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsoop\", \"leftJoinWithIdData\": [\"on_acc_buyer_reduce_percentage\", \"so_ref_id\", \"bi_so\", true], \"type\": \"main\" },\r\n  { \"value\": \"45\", \"label\": \"On Acc Quantity\", \"colName\": \"so_on_acc_buyer_reduce_qty\", \"sortType\": \"number\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsooq\", \"leftJoinWithIdData\": [\"on_acc_buyer_reduce_qty\", \"so_ref_id\", \"bi_so\", true], \"type\": \"main\" },\r\n  { \"value\": \"46\", \"label\": \"Bags\", \"colName\": \"so_bags\", \"sortType\": \"number\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsobg\", \"leftJoinWithIdData\": [\"bags\", \"so_ref_id\", \"bi_so\", true], \"type\": \"main\" },\r\n  { \"value\": \"47\", \"label\": \"Term\", \"colName\": \"term_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsotn\", \"leftJoinWithIdData\": [\"term_ref_id\", \"so_ref_id\", \"bi_so\", true, \"name\", \"bi_dropdown_list\"], \"type\": \"mutual\" },\r\n  { \"value\": \"48\", \"label\": \"Term Days\", \"colName\": \"so_term_days\", \"sortType\": \"number\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsotday\", \"leftJoinWithIdData\": [\"term_days\", \"so_ref_id\", \"bi_so\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"49\", \"label\": \"Term Date\", \"colName\": \"so_term_date\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsotdate\", \"leftJoinWithIdData\": [\"term_date\", \"so_ref_id\", \"bi_so\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"50\", \"label\": \"Packing\", \"colName\": \"packing_ref_id\", \"sortType\": \"number\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsopk\", \"leftJoinWithIdData\": [\"packing_ref_id\", \"so_ref_id\", \"bi_so\", false, \"packing_title\", \"bi_list_packing\"], \"type\": \"main\" },\r\n  { \"value\": \"51\", \"label\": \"SO Remarks\", \"colName\": \"so_remarks\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsorm\", \"leftJoinWithIdData\": [\"remarks\", \"so_ref_id\", \"bi_so\", true], \"type\": \"mutual\" },\r\n  { \"value\": \"52\", \"label\": \"Sukri Ratio\", \"colName\": \"so_sukriRatio\", \"sortType\": \"number\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsosr\", \"leftJoinWithIdData\": [\"sukriRatio\", \"so_ref_id\", \"bi_so\", true], \"type\": \"main\" },\r\n  { \"value\": \"53\", \"label\": \"SO Status\", \"colName\": \"so_status\", \"sortType\": \"string\", \"status\": \"leftJoinWithId\", \"leftJoinIdDataPrefix\": \"lditsost\", \"leftJoinWithIdData\": [\"status\", \"so_ref_id\", \"bi_so\", true], \"type\": \"mutual\" }]', '[{ \"key\": \"1\", \"value\": \"sor_date\", \"label\": \"Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"2\", \"value\": \"delivery_mode\", \"label\": \"Delivery Mode\", \"mode\": \"string\", \"operator\": \"1\", \"dropdownValue\": [{ \"label\": \"By PO\", \"value\": \"by_po\", \"key\": \"1\" }, { \"label\": \"By Godown\", \"value\": \"by_godown\", \"key\": \"2\" }], \"type\": \"mutual\" },\r\n  { \"key\": \"3\", \"value\": \"godown_ref_id\", \"label\": \"Godown\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_list_godown\", \"colName\": \"id AS value,godown_name AS label\", \"type\": \"main\" },\r\n  { \"key\": \"4\", \"value\": \"no_of_bags\", \"label\": \"Bags\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"5\", \"value\": \"truck_number\", \"label\": \"Truck Number\", \"mode\": \"stringType\", \"operator\": \"1\", \"type\": \"main\" },\r\n  { \"key\": \"6\", \"value\": \"loader_ref_id\", \"label\": \"Loader\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_list_loader\", \"colName\": \"id AS value,loader_name AS label\", \"type\": \"main\" },\r\n  { \"key\": \"7\", \"value\": \"transporter_ref_id\", \"label\": \"Transporter\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_list_transporter\", \"colName\": \"id AS value,transporter_name AS label\", \"type\": \"main\" },\r\n  { \"key\": \"8\", \"value\": \"totalBrokery\", \"label\": \"Brokery\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"9\", \"value\": \"totalBrokery%\", \"label\": \"Net Broker\", \"mode\": \"intLess\", \"lessCol\": \"sukri\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"10\", \"value\": \"sukri\", \"label\": \"Sukri\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"11\", \"value\": \"lot_ref_id\", \"label\": \"Lot Number\", \"mode\": \"json\", \"operator\": \"3\", \"tableName\": \"bi_lot_list AS lt\", \"colName\": \"lt.id AS value,CONCAT(lt.lot_number,\' (\',gd.godown_abbr,\')\') AS label\", \"leftJoin\": [\"bi_list_godown AS gd\", \"lt.godown_ref_id = gd.id\"], \"type\": \"main\" },\r\n  { \"key\": \"12\", \"value\": \"lot_quantity\", \"label\": \"Lot Quantity\", \"mode\": \"jsonInt\", \"operator\": \"3\", \"type\": \"main\" },\r\n  { \"key\": \"13\", \"value\": \"cross_por_quantity\", \"label\": \"Cross Quantity\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"14\", \"value\": \"cross_po_ref_id\", \"label\": \"PO Number\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_po\", \"colName\": \"id AS value,po_number AS label\", \"type\": \"main\" },\r\n  { \"key\": \"15\", \"value\": \"cross_by\", \"label\": \"Cross By\", \"mode\": \"string\", \"operator\": \"1\", \"dropdownValue\": [{ \"label\": \"PO\", \"value\": \"po\", \"key\": \"1\" }, { \"label\": \"SO\", \"value\": \"so\", \"key\": \"2\" }], \"type\": \"main\" },\r\n  { \"key\": \"16\", \"value\": \"so_date\", \"label\": \"SO Date\", \"mode\": \"date\", \"operator\": \"2\", \"leftJoinParent\": [\"bi_so\", \"lditsosn1\", \"so_ref_id\"], \"type\": \"main\" },\r\n  { \"key\": \"17\", \"value\": \"ac_ref_id\", \"label\": \"Account Title\", \"mode\": \"string\", \"operator\": \"1\", \"leftJoinParent\": [\"bi_coa\", \"lditpoat2\", \"id\", \"lditsosn1\"], \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'4\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"18\", \"value\": \"item_ref_id\", \"label\": \"Item\", \"mode\": \"string\", \"operator\": \"1\", \"leftJoinParent\": [\"bi_list_item\", \"lditsoin2\", \"id\", \"lditsosn1\"], \"tableName\": \"bi_list_item\", \"colName\": \"id AS value,item_name AS label\", \"type\": \"mutual\" },\r\n  { \"key\": \"19\", \"value\": \"variety_ref_id\", \"label\": \"Variety\", \"mode\": \"string\", \"operator\": \"1\", \"leftJoinParent\": [\"bi_list_variety\", \"lditsovn2\", \"id\", \"lditsosn1\"], \"tableName\": \"bi_list_variety AS vt\", \"colName\": \"vt.id AS value,CONCAT(vt.variety_title,\' (\',it.item_abbr,\')\') AS label\", \"leftJoin\": [\"bi_list_item AS it\", \"vt.item_ref_id = it.id\"], \"type\": \"main\" },\r\n  { \"key\": \"20\", \"value\": \"origin_ref_id\", \"label\": \"Origin\", \"mode\": \"string\", \"operator\": \"1\", \"leftJoinParent\": [\"bi_list_origin\", \"lditsoon2\", \"id\", \"lditsosn1\"], \"tableName\": \"bi_list_origin\", \"colName\": \"id AS value,origin AS label\", \"type\": \"main\" },\r\n  { \"key\": \"21\", \"value\": \"model_ref_id\", \"label\": \"Model\", \"mode\": \"string\", \"operator\": \"1\", \"leftJoinParent\": [\"bi_list_model\", \"lditsomn2\", \"id\", \"lditsosn1\"], \"tableName\": \"bi_list_model\", \"colName\": \"id AS value,model_title AS label\", \"type\": \"mobile\" },\r\n  { \"key\": \"22\", \"value\": \"brand_ref_id\", \"label\": \"Brand\", \"mode\": \"string\", \"operator\": \"1\", \"leftJoinParent\": [\"bi_list_brand\", \"lditsobrn2\", \"id\", \"lditsosn1\"], \"tableName\": \"bi_list_brand\", \"colName\": \"id AS value,brand AS label\", \"type\": \"mobile\" },\r\n  { \"key\": \"23\", \"value\": \"seller_as_company_ref_id\", \"label\": \"Company\", \"mode\": \"string\", \"operator\": \"1\", \"leftJoinParent\": [\"bi_companies\", \"lditsocn2\", \"id\", \"lditsosn1\"], \"tableName\": \"bi_companies\", \"colName\": \"id AS value,company_name AS label\", \"type\": \"mutual\" },\r\n  { \"key\": \"24\", \"value\": \"parent_filter_buyer_ref_id\", \"label\": \"Buyer\", \"mode\": \"string\", \"operator\": \"1\", \"leftJoinParent\": [\"bi_so\", \"lditsosn1\", \"so_ref_id\"], \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'2\' OR ac_category_ref_id_joint LIKE \'%2%\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"25\", \"value\": \"parent_filter_quantity\", \"label\": \"SO Quantity\", \"mode\": \"int\", \"operator\": \"2\", \"leftJoinParent\": [\"bi_so\", \"lditsosn1\", \"so_ref_id\"], \"type\": \"mutual\" },\r\n  { \"key\": \"26\", \"value\": \"parent_filter_broker_ref_id\", \"label\": \"Broker\", \"mode\": \"json\", \"operator\": \"3\", \"leftJoinParent\": [\"bi_so\", \"lditsosn1\", \"so_ref_id\"], \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'3\' OR ac_category_ref_id_joint LIKE \'%3%\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"27\", \"value\": \"parent_filter_broker_type_ref_id\", \"label\": \"Brokery Type\", \"mode\": \"json\", \"operator\": \"3\", \"leftJoinParent\": [\"bi_so\", \"lditsosn1\", \"so_ref_id\"], \"tableName\": \"bi_dropdown_list\", \"colName\": \"id AS value,name AS label\", \"whereCon\": \"list_name = \'brokery_rate\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"28\", \"value\": \"parent_filter_brokery_value\", \"label\": \"Brokery Value\", \"mode\": \"jsonInt\", \"operator\": \"3\", \"leftJoinParent\": [\"bi_so\", \"lditsosn1\", \"so_ref_id\"], \"type\": \"mutual\" },\r\n  { \"key\": \"29\", \"value\": \"parent_filter_on_acc_buyer_reduce_id\", \"label\": \"On Account Of\", \"mode\": \"json\", \"operator\": \"3\", \"leftJoinParent\": [\"bi_so\", \"lditsosn1\", \"so_ref_id\"], \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'2\' OR ac_category_ref_id_joint LIKE \'%2%\'\", \"type\": \"main\" },\r\n  { \"key\": \"30\", \"value\": \"parent_filter_on_acc_buyer_reduce_type\", \"label\": \"On Account Of Type\", \"mode\": \"json\", \"operator\": \"3\", \"leftJoinParent\": [\"bi_so\", \"lditsosn1\", \"so_ref_id\"], \"tableName\": \"bi_dropdown_list\", \"colName\": \"id AS value,name AS label\", \"whereCon\": \"list_name = \'on_account\'\", \"type\": \"main\" },\r\n  { \"key\": \"31\", \"value\": \"parent_filter_on_acc_buyer_reduce_percentage\", \"label\": \"On Account Of Percentage\", \"mode\": \"jsonInt\", \"operator\": \"3\", \"leftJoinParent\": [\"bi_so\", \"lditsosn1\", \"so_ref_id\"], \"type\": \"main\" },\r\n  { \"key\": \"32\", \"value\": \"parent_filter_on_acc_buyer_reduce_qty\", \"label\": \"On Account Of Quantity\", \"mode\": \"jsonInt\", \"operator\": \"3\", \"leftJoinParent\": [\"bi_so\", \"lditsosn1\", \"so_ref_id\"], \"type\": \"main\" },\r\n  { \"key\": \"33\", \"value\": \"parent_filter_selling_price\", \"label\": \"Selling Price\", \"mode\": \"int\", \"operator\": \"2\", \"leftJoinParent\": [\"bi_so\", \"lditsosn1\", \"so_ref_id\"], \"type\": \"mutual\" },\r\n  { \"key\": \"34\", \"value\": \"parent_filter_bags\", \"label\": \"SO Bags\", \"mode\": \"int\", \"operator\": \"2\", \"leftJoinParent\": [\"bi_so\", \"lditsosn1\", \"so_ref_id\"], \"type\": \"mutual\" },\r\n  { \"key\": \"35\", \"value\": \"term_ref_id\", \"label\": \"Term\", \"mode\": \"string\", \"operator\": \"1\", \"leftJoinParent\": [\"bi_dropdown_list\", \"lditsotn2\", \"id\", \"lditsosn1\"], \"tableName\": \"bi_dropdown_list\", \"colName\": \"id AS value,name AS label\", \"whereCon\": \"list_name = \'term\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"36\", \"value\": \"parent_filter_term_days\", \"label\": \"Term Days\", \"mode\": \"int\", \"operator\": \"2\", \"leftJoinParent\": [\"bi_so\", \"lditsosn1\", \"so_ref_id\"], \"type\": \"mutual\" },\r\n  { \"key\": \"37\", \"value\": \"parent_filter_term_date\", \"label\": \"Term Date\", \"mode\": \"date\", \"operator\": \"2\", \"leftJoinParent\": [\"bi_so\", \"lditsosn1\", \"so_ref_id\"], \"type\": \"mutual\" },\r\n  { \"key\": \"38\", \"value\": \"packing_ref_id\", \"label\": \"Packing\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_list_packing\", \"colName\": \"id AS value,packing_title AS label\", \"leftJoinParent\": [\"bi_list_packing\", \"lditsopk2\", \"id\", \"lditsosn1\"], \"type\": \"main\" },\r\n  { \"key\": \"39\", \"value\": \"parent_filter_sukriRatio\", \"label\": \"Sukri Ratio\", \"mode\": \"int\", \"operator\": \"2\", \"leftJoinParent\": [\"bi_so\", \"lditsosn1\", \"so_ref_id\"], \"type\": \"main\" },\r\n  { \"key\": \"40\", \"value\": \"inserted_date\", \"label\": \"Inserted Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"41\", \"value\": \"inserted_time\", \"label\": \"Inserted Time\", \"mode\": \"time\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"42\", \"value\": \"inserted_by\", \"label\": \"Inserted By\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_users\", \"colName\": \"id AS value,CONCAT(first_name,\' \',last_name) AS label\", \"whereCon\": \"role != \'1\'\", \"type\": \"main\" },\r\n  { \"key\": \"43\", \"value\": \"updated_date\", \"label\": \"Updated Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"44\", \"value\": \"updated_time\", \"label\": \"Updated Time\", \"mode\": \"time\", \"operator\": \"2\", \"type\": \"main\" },\r\n  { \"key\": \"45\", \"value\": \"updated_by\", \"label\": \"Updated By\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_users\", \"colName\": \"id AS value,CONCAT(first_name,\' \',last_name) AS label\", \"whereCon\": \"role != \'1\'\", \"type\": \"main\" }]'),
(5, 'Item List', 'bi_list_item', NULL, NULL, NULL, '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"Item Name\", \"colName\": \"item_name\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"Abbreviation\", \"colName\": \"item_abbr\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Description\", \"colName\": \"item_desc\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"6\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"7\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"8\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"9\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', NULL),
(6, 'Variety List', 'bi_list_variety', NULL, NULL, NULL, '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"Item\", \"colName\": \"item_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"liin\", \"leftJoinData\": [\"item_name\", \"bi_list_item\"], \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"Variety\", \"colName\": \"variety_title\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Abbreviation\", \"colName\": \"variety_abbr\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Description\", \"colName\": \"variety_desc\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"6\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"7\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"8\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"9\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"12\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', NULL),
(7, 'Origin List', 'bi_list_origin', NULL, NULL, NULL, '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"Origin\", \"colName\": \"origin\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"Abbreviation\", \"colName\": \"origin_abbr\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Description\", \"colName\": \"origin_desc\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"6\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"7\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"8\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"9\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', NULL),
(8, 'Packing List', 'bi_list_packing', NULL, NULL, NULL, '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"Packing\", \"colName\": \"packing_title\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"Abbreviation\", \"colName\": \"packing_abbr\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Description\", \"colName\": \"packing_desc\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"6\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"7\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"8\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"9\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', NULL),
(9, 'Seller List', 'bi_coa', NULL, NULL, 'ac_category_ref_id = \'1\'', '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"Seller Name\", \"colName\": \"ac_name\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"Abbreviation\", \"colName\": \"ac_abbr\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Phone Number\", \"colName\": \"phone_number\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Email Address\", \"colName\": \"email\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Business Address\", \"colName\": \"address\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"6\", \"label\": \"Join Categories\", \"colName\": \"ac_category_ref_id_joint\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"7\", \"label\": \"Sub Group (COA Hierarchy)\", \"colName\": \"sub_group_ref_id\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"8\", \"label\": \"Description\", \"colName\": \"description\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"9\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"12\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"13\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"14\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"15\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"16\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', NULL),
(10, 'Buyer List', 'bi_coa', NULL, NULL, 'ac_category_ref_id = \'2\'', '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"Buyer Name\", \"colName\": \"ac_name\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"Abbreviation\", \"colName\": \"ac_abbr\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Phone Number\", \"colName\": \"phone_number\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Email Address\", \"colName\": \"email\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Business Address\", \"colName\": \"address\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"6\", \"label\": \"Join Categories\", \"colName\": \"ac_category_ref_id_joint\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"7\", \"label\": \"Sub Group (COA Hierarchy)\", \"colName\": \"sub_group_ref_id\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"8\", \"label\": \"Description\", \"colName\": \"description\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"9\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"12\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"13\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"14\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"15\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"16\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', NULL),
(11, 'Broker List', 'bi_coa', NULL, NULL, 'ac_category_ref_id = \'3\'', '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"Broker Name\", \"colName\": \"ac_name\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"Abbreviation\", \"colName\": \"ac_abbr\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Phone Number\", \"colName\": \"phone_number\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Email Address\", \"colName\": \"email\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Business Address\", \"colName\": \"address\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"6\", \"label\": \"Join Categories\", \"colName\": \"ac_category_ref_id_joint\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"7\", \"label\": \"Sub Group (COA Hierarchy)\", \"colName\": \"sub_group_ref_id\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"8\", \"label\": \"Description\", \"colName\": \"description\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"9\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"12\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"13\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"14\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"15\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"16\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', NULL),
(12, 'Transporter List', 'bi_list_transporter', NULL, NULL, '', '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"Transporter Name\", \"colName\": \"transporter_name\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"Abbreviation\", \"colName\": \"transporter_abbr\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Description\", \"colName\": \"transporter_desc\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"6\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"7\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"8\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"9\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', NULL),
(13, 'Loader List', 'bi_list_loader', NULL, NULL, '', '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"Loader Name\", \"colName\": \"loader_name\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"Abbreviation\", \"colName\": \"loader_abbr\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Description\", \"colName\": \"loader_desc\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"6\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"7\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"8\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"9\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', NULL),
(14, 'Godown List', 'bi_list_godown', NULL, NULL, '', '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"Godown Name\", \"colName\": \"godown_name\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"Abbreviation\", \"colName\": \"godown_abbr\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Description\", \"colName\": \"godown_desc\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"6\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"7\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"8\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"9\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', NULL),
(15, 'Lot List', 'bi_lot_list', NULL, NULL, '', '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"Godown\", \"colName\": \"godown_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"glgn\", \"leftJoinData\": [\"godown_name\", \"bi_list_godown\"], \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"Lot Number\", \"colName\": \"lot_number\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Abbreviation\", \"colName\": \"lot_abbr\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Description\", \"colName\": \"lot_desc\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"6\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"7\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"8\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"9\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"12\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', NULL);
INSERT INTO `bi_report_column_preset_title` (`id`, `report_title`, `report_main_table`, `date_col_name`, `possible_status`, `where_condition`, `col_data`, `filter_data`) VALUES
(16, 'Company Bank List', 'bi_coa', NULL, NULL, 'ac_category_ref_id = \'5\'', '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"Company\", \"colName\": \"company_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"comcn\", \"leftJoinData\": [\"company_name\", \"bi_companies\"], \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"Bank\", \"colName\": \"ac_name\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Abbreviation\", \"colName\": \"ac_abbr\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Description\", \"colName\": \"description\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"6\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"7\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"8\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"9\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"12\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', NULL),
(17, 'General Bank List', 'bi_list_general_bank', NULL, NULL, '', '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"Bank\", \"colName\": \"bank_title\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"Abbreviation\", \"colName\": \"bank_abbr\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Description\", \"colName\": \"bank_desc\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"6\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"7\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"8\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"9\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', NULL),
(18, 'Employee List', 'bi_coa', NULL, NULL, 'ac_category_ref_id = \'6\'', '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"Company\", \"colName\": \"company_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"comcn\", \"leftJoinData\": [\"company_name\", \"bi_companies\"], \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"Employee Name\", \"colName\": \"ac_name\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Abbreviation\", \"colName\": \"ac_abbr\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Phone Number\", \"colName\": \"phone_number\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Email Address\", \"colName\": \"email\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"6\", \"label\": \"Street Address\", \"colName\": \"address\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"7\", \"label\": \"Sub Group (COA Hierarchy)\", \"colName\": \"sub_group_ref_id\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"8\", \"label\": \"Description\", \"colName\": \"description\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"9\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"12\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"13\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"14\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"15\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"16\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', NULL),
(19, 'Expense List', 'bi_coa', NULL, NULL, 'ac_category_ref_id = \'7\'', '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"Exp Category\", \"colName\": \"exp_cat_dropdown_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"dlec\", \"leftJoinData\": [\"name\", \"bi_dropdown_list\"], \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"Exp Name\", \"colName\": \"ac_name\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Abbreviation\", \"colName\": \"ac_abbr\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Description\", \"colName\": \"description\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"6\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"7\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"8\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"9\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"12\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', NULL),
(24, 'RE List', 'bi_voucher_re', NULL, NULL, '', '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"TR Code\", \"colName\": \"tr_code\", \"sortType\": \"string\", \"requiredCol\": [\"rep_code\"], \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"Date\", \"colName\": \"re_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Received From\", \"colName\": \"received_from_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"coarf\", \"leftJoinData\": [\"ac_name\", \"bi_coa\"], \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Received In\", \"colName\": \"received_in_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"coari\", \"leftJoinData\": [\"ac_name\", \"bi_coa\"], \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Amount\", \"colName\": \"amount\", \"sortType\": \"amount\", \"type\": \"mutual\" },\r\n  { \"value\": \"6\", \"label\": \"Received Against\", \"colName\": \"received_against\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"coara\", \"leftJoinData\": [\"ac_name\", \"bi_coa\"], \"type\": \"mutual\" },\r\n  { \"value\": \"7\", \"label\": \"SO Number\", \"colName\": \"received_against_so_im_number\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"8\", \"label\": \"Received Against Amount\", \"colName\": \"received_against_amount\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"9\", \"label\": \"Total Received Against Amount\", \"colName\": \"total_received_against_amount\", \"sortType\": \"amount\", \"status\": \"empty\", \"requiredCol\": [\"received_against_amount\"], \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"Pay Against\", \"colName\": \"pay_against\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"coapa\", \"leftJoinData\": [\"ac_name\", \"bi_coa\"], \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"PO Number\", \"colName\": \"pay_against_po_im_number\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"12\", \"label\": \"Pay Against Amount\", \"colName\": \"pay_against_amount\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"13\", \"label\": \"Total Pay Against Amount\", \"colName\": \"total_pay_against_amount\", \"sortType\": \"amount\", \"status\": \"empty\", \"requiredCol\": [\"pay_against_amount\"], \"type\": \"mutual\" },\r\n  { \"value\": \"14\", \"label\": \"Remarks\", \"colName\": \"remarks\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"15\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"16\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"17\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"18\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"19\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"20\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"21\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"22\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', '[{ \"key\": \"1\", \"value\": \"re_date\", \"label\": \"RE Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"2\", \"value\": \"amount\", \"label\": \"Amount\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"3\", \"value\": \"received_from_ref_id\", \"label\": \"Received From\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'1\' OR ac_category_ref_id = \'2\' OR ac_category_ref_id = \'3\' OR ac_category_ref_id = \'5\' OR ac_category_ref_id = \'6\' OR ac_category_ref_id = \'8\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"4\", \"value\": \"received_in_ref_id\", \"label\": \"Received In\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'5\' OR ac_category_ref_id = \'1\' OR ac_category_ref_id = \'2\' OR ac_category_ref_id = \'3\' OR ac_category_ref_id = \'6\' OR ac_category_ref_id = \'8\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"5\", \"value\": \"received_against\", \"label\": \"Received Against\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_dropdown_list\", \"colName\": \"id AS value,name AS label\", \"whereCon\": \"list_name = \'ch_pay_against_ref\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"6\", \"value\": \"received_against_so_im_number\", \"label\": \"Received Against SO/IM\", \"mode\": \"json\", \"operator\": \"3\", \"tableName\": \"bi_so\", \"colName\": \"id AS value,so_number AS label\", \"tableName2\": \"bi_im\", \"colName2\": \"id AS value,im_number AS label\", \"type\": \"mutual\" },\r\n  { \"key\": \"7\", \"value\": \"received_against_amount\", \"label\": \"Received Against Amount\", \"mode\": \"jsonInt\", \"operator\": \"3\", \"type\": \"mutual\" },\r\n  { \"key\": \"8\", \"value\": \"pay_against\", \"label\": \"Pay Against\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_dropdown_list\", \"colName\": \"id AS value,name AS label\", \"whereCon\": \"list_name = \'pay_ref_list\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"9\", \"value\": \"pay_against_po_im_number\", \"label\": \"Pay Against PO/IM\", \"mode\": \"json\", \"operator\": \"3\", \"tableName\": \"bi_po\", \"colName\": \"id AS value,po_number AS label\", \"tableName2\": \"bi_im\", \"colName2\": \"id AS value,im_number AS label\", \"type\": \"mutual\" },\r\n  { \"key\": \"10\", \"value\": \"pay_against_amount\", \"label\": \"Pay Against Amount\", \"mode\": \"jsonInt\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"11\", \"value\": \"inserted_date\", \"label\": \"Inserted Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"12\", \"value\": \"inserted_time\", \"label\": \"Inserted Time\", \"mode\": \"time\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"13\", \"value\": \"inserted_by\", \"label\": \"Inserted By\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_users\", \"colName\": \"id AS value,CONCAT(first_name,\' \',last_name) AS label\", \"whereCon\": \"role != \'1\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"14\", \"value\": \"updated_date\", \"label\": \"Updated Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"15\", \"value\": \"updated_time\", \"label\": \"Updated Time\", \"mode\": \"time\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"16\", \"value\": \"updated_by\", \"label\": \"Updated By\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_users\", \"colName\": \"id AS value,CONCAT(first_name,\' \',last_name) AS label\", \"whereCon\": \"role != \'1\'\", \"type\": \"mutual\" }]'),
(25, 'PY List', 'bi_voucher_py', NULL, NULL, '', '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"TR Code\", \"colName\": \"tr_code\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"Date\", \"colName\": \"py_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Paid To\", \"colName\": \"paid_to_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"coapt\", \"leftJoinData\": [\"ac_name\", \"bi_coa\"], \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Paid From\", \"colName\": \"paid_from_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"coapf\", \"leftJoinData\": [\"ac_name\", \"bi_coa\"], \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Amount\", \"colName\": \"amount\", \"sortType\": \"amount\", \"type\": \"mutual\" },\r\n  { \"value\": \"6\", \"label\": \"Ref By\", \"colName\": \"refBy_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"dlrb\", \"leftJoinData\": [\"name\", \"bi_dropdown_list\"], \"type\": \"mutual\" },\r\n  { \"value\": \"7\", \"label\": \"PO Number\", \"colName\": \"ref_number_po\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"popn\", \"leftJoinData\": [\"po_number\", \"bi_po\"], \"type\": \"mutual\" },\r\n  { \"value\": \"8\", \"label\": \"IM Number\", \"colName\": \"ref_number_im\", \"sortType\": \"string\", \"type\": \"main\" },\r\n  { \"value\": \"9\", \"label\": \"Remarks\", \"colName\": \"remarks\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"12\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"13\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"14\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"15\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"16\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"17\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', '[{ \"key\": \"1\", \"value\": \"py_date\", \"label\": \"PY Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"2\", \"value\": \"amount\", \"label\": \"Amount\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"3\", \"value\": \"paid_to_ref_id\", \"label\": \"Paid To\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'1\' OR ac_category_ref_id = \'2\' OR ac_category_ref_id = \'3\' OR ac_category_ref_id = \'4\' OR ac_category_ref_id = \'6\' OR ac_category_ref_id = \'7\' OR ac_category_ref_id = \'8\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"4\", \"value\": \"paid_from_ref_id\", \"label\": \"Paid From\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'5\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"5\", \"value\": \"refBy_ref_id\", \"label\": \"Paid Against\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_dropdown_list\", \"colName\": \"id AS value,name AS label\", \"whereCon\": \"list_name = \'py_ref_list\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"6\", \"value\": \"ref_number_po\", \"label\": \"Paid Against PO\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_po\", \"colName\": \"id AS value,po_number AS label\", \"type\": \"mutual\" },\r\n  { \"key\": \"7\", \"value\": \"ref_number_im\", \"label\": \"Paid Against IM\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_im\", \"colName\": \"id AS value,im_number AS label\", \"type\": \"mutual\" },\r\n  { \"key\": \"8\", \"value\": \"inserted_date\", \"label\": \"Inserted Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"9\", \"value\": \"inserted_time\", \"label\": \"Inserted Time\", \"mode\": \"time\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"10\", \"value\": \"inserted_by\", \"label\": \"Inserted By\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_users\", \"colName\": \"id AS value,CONCAT(first_name,\' \',last_name) AS label\", \"whereCon\": \"role != \'1\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"11\", \"value\": \"updated_date\", \"label\": \"Updated Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"12\", \"value\": \"updated_time\", \"label\": \"Updated Time\", \"mode\": \"time\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"13\", \"value\": \"updated_by\", \"label\": \"Updated By\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_users\", \"colName\": \"id AS value,CONCAT(first_name,\' \',last_name) AS label\", \"whereCon\": \"role != \'1\'\", \"type\": \"mutual\" }]'),
(26, 'CH List', 'bi_chequebook', NULL, NULL, '', '[{ \"value\": \"0\", \"label\": \"Sr\", \"colName\": \"key\", \"sortType\": \"number\", \"type\": \"mutual\" },\r\n  { \"value\": \"1\", \"label\": \"TR Code\", \"colName\": \"tr_code\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"2\", \"label\": \"Date\", \"colName\": \"tr_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"3\", \"label\": \"Cheque From\", \"colName\": \"cheque_from_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"coacf\", \"leftJoinData\": [\"ac_name\", \"bi_coa\"], \"type\": \"mutual\" },\r\n  { \"value\": \"4\", \"label\": \"Cheque To\", \"colName\": \"cheque_to_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"coact\", \"leftJoinData\": [\"ac_name\", \"bi_coa\"], \"type\": \"mutual\" },\r\n  { \"value\": \"5\", \"label\": \"Amount\", \"colName\": \"amount\", \"sortType\": \"amount\", \"type\": \"mutual\" },\r\n  { \"value\": \"6\", \"label\": \"Cheque Date\", \"colName\": \"cheque_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"7\", \"label\": \"Cheque Number\", \"colName\": \"cheque_number\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"8\", \"label\": \"Cheque Bank\", \"colName\": \"cheque_bank_ref_id\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"coacb\", \"leftJoinData\": [\"bank_title\", \"bi_list_general_bank\"], \"type\": \"mutual\" },\r\n  { \"value\": \"9\", \"label\": \"Received Against\", \"colName\": \"received_against\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"coara\", \"leftJoinData\": [\"ac_name\", \"bi_coa\"], \"type\": \"mutual\" },\r\n  { \"value\": \"10\", \"label\": \"SO Number\", \"colName\": \"received_against_so_im_number\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"11\", \"label\": \"Received Against Amount\", \"colName\": \"received_against_amount\", \"sortType\": \"amount\", \"type\": \"mutual\" },\r\n  { \"value\": \"12\", \"label\": \"Total Received Against Amount\", \"colName\": \"total_received_against_amount\", \"sortType\": \"amount\", \"status\": \"empty\", \"requiredCol\": [\"received_against_amount\"], \"type\": \"mutual\" },\r\n  { \"value\": \"12\", \"label\": \"Received Against Cheque Date\", \"colName\": \"received_against_cheque_date\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"13\", \"label\": \"Received Against Cheque Number\", \"colName\": \"received_against_cheque_number\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"14\", \"label\": \"Received Against Cheque Bank\", \"colName\": \"received_against_cheque_bank_ref_id\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"15\", \"label\": \"Pay Against\", \"colName\": \"pay_against\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"coapa\", \"leftJoinData\": [\"ac_name\", \"bi_coa\"], \"type\": \"mutual\" },\r\n  { \"value\": \"16\", \"label\": \"PO Number\", \"colName\": \"pay_against_po_im_number\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"17\", \"label\": \"Pay Against Amount\", \"colName\": \"pay_against_amount\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"18\", \"label\": \"Total Pay Against Amount\", \"colName\": \"total_pay_against_amount\", \"sortType\": \"amount\", \"status\": \"empty\", \"requiredCol\": [\"pay_against_amount\"], \"type\": \"mutual\" },\r\n  { \"value\": \"19\", \"label\": \"Posted Date\", \"colName\": \"posted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"20\", \"label\": \"Returned Date\", \"colName\": \"return_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"21\", \"label\": \"Remarks\", \"colName\": \"remarks\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"22\", \"label\": \"Inserted Date & Time\", \"colName\": \"inserted_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"inserted_date\", \"inserted_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"23\", \"label\": \"Inserted Date\", \"colName\": \"inserted_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"24\", \"label\": \"Inserted Time\", \"colName\": \"inserted_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"25\", \"label\": \"Inserted By\", \"colName\": \"inserted_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utib\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" },\r\n  { \"value\": \"26\", \"label\": \"Updated Date & Time\", \"colName\": \"updated_date_time\", \"sortType\": \"date\", \"status\": \"empty\", \"requiredCol\": [\"updated_date\", \"updated_time\"], \"type\": \"mutual\" },\r\n  { \"value\": \"27\", \"label\": \"Updated Date\", \"colName\": \"updated_date\", \"sortType\": \"date\", \"type\": \"mutual\" },\r\n  { \"value\": \"28\", \"label\": \"Updated Time\", \"colName\": \"updated_time\", \"sortType\": \"string\", \"type\": \"mutual\" },\r\n  { \"value\": \"29\", \"label\": \"Updated By\", \"colName\": \"updated_by\", \"sortType\": \"string\", \"status\": \"leftJoin\", \"leftJoinPrefix\": \"utub\", \"leftJoinData\": [\"first_name,last_name\", \"bi_users\"], \"type\": \"mutual\" }]', '[{ \"key\": \"1\", \"value\": \"tr_date\", \"label\": \"TR Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"2\", \"value\": \"cheque_date\", \"label\": \"Cheque Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"3\", \"value\": \"amount\", \"label\": \"Amount\", \"mode\": \"int\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"4\", \"value\": \"cheque_number\", \"label\": \"Cheque Number\", \"mode\": \"string\", \"operator\": \"1\", \"type\": \"mutual\" },\r\n  { \"key\": \"5\", \"value\": \"cheque_bank_ref_id\", \"label\": \"Cheque Bank\", \"mode\": \"string\", \"operator\": \"1\", \"type\": \"mutual\" },\r\n  { \"key\": \"6\", \"value\": \"cheque_from_ref_id\", \"label\": \"Cheque From\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'1\' OR ac_category_ref_id = \'2\' OR ac_category_ref_id = \'3\' OR ac_category_ref_id = \'5\' OR ac_category_ref_id = \'6\' OR ac_category_ref_id = \'8\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"7\", \"value\": \"cheque_to_ref_id\", \"label\": \"Cheque To\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_coa\", \"colName\": \"id AS value,ac_name AS label\", \"whereCon\": \"ac_category_ref_id = \'5\' OR ac_category_ref_id = \'1\' OR ac_category_ref_id = \'2\' OR ac_category_ref_id = \'3\' OR ac_category_ref_id = \'6\' OR ac_category_ref_id = \'8\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"8\", \"value\": \"received_against\", \"label\": \"Received Against\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_dropdown_list\", \"colName\": \"id AS value,name AS label\", \"whereCon\": \"list_name = \'ch_pay_against_ref\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"9\", \"value\": \"received_against_so_im_number\", \"label\": \"Received Against SO/IM\", \"mode\": \"json\", \"operator\": \"3\", \"tableName\": \"bi_so\", \"colName\": \"id AS value,so_number AS label\", \"tableName2\": \"bi_im\", \"colName2\": \"id AS value,im_number AS label\", \"type\": \"mutual\" },\r\n  { \"key\": \"10\", \"value\": \"received_against_cheque_date\", \"label\": \"Received Against Cheque Date\", \"mode\": \"json\", \"operator\": \"3\", \"type\": \"mutual\" },\r\n  { \"key\": \"11\", \"value\": \"received_against_amount\", \"label\": \"Received Against Amount\", \"mode\": \"jsonInt\", \"operator\": \"3\", \"type\": \"mutual\" },\r\n  { \"key\": \"12\", \"value\": \"received_against_cheque_number\", \"label\": \"Received Against Cheque Number\", \"mode\": \"json\", \"operator\": \"3\", \"type\": \"mutual\" },\r\n  { \"key\": \"13\", \"value\": \"received_against_cheque_bank_ref_id\", \"label\": \"Received Against Cheque Bank\", \"mode\": \"json\", \"operator\": \"3\", \"type\": \"mutual\" },\r\n  { \"key\": \"14\", \"value\": \"pay_against\", \"label\": \"Pay Against\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_dropdown_list\", \"colName\": \"id AS value,name AS label\", \"whereCon\": \"list_name = \'pay_ref_list\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"15\", \"value\": \"pay_against_po_im_number\", \"label\": \"Pay Against PO/IM\", \"mode\": \"json\", \"operator\": \"3\", \"tableName\": \"bi_po\", \"colName\": \"id AS value,po_number AS label\", \"tableName2\": \"bi_im\", \"colName2\": \"id AS value,im_number AS label\", \"type\": \"mutual\" },\r\n  { \"key\": \"16\", \"value\": \"pay_against_amount\", \"label\": \"Pay Against Amount\", \"mode\": \"jsonInt\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"17\", \"value\": \"posted_date\", \"label\": \"Posted Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"18\", \"value\": \"return_date\", \"label\": \"Returned Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"19\", \"value\": \"inserted_date\", \"label\": \"Inserted Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"20\", \"value\": \"inserted_time\", \"label\": \"Inserted Time\", \"mode\": \"time\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"21\", \"value\": \"inserted_by\", \"label\": \"Inserted By\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_users\", \"colName\": \"id AS value,CONCAT(first_name,\' \',last_name) AS label\", \"whereCon\": \"role != \'1\'\", \"type\": \"mutual\" },\r\n  { \"key\": \"22\", \"value\": \"updated_date\", \"label\": \"Updated Date\", \"mode\": \"date\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"23\", \"value\": \"updated_time\", \"label\": \"Updated Time\", \"mode\": \"time\", \"operator\": \"2\", \"type\": \"mutual\" },\r\n  { \"key\": \"24\", \"value\": \"updated_by\", \"label\": \"Updated By\", \"mode\": \"string\", \"operator\": \"1\", \"tableName\": \"bi_users\", \"colName\": \"id AS value,CONCAT(first_name,\' \',last_name) AS label\", \"whereCon\": \"role != \'1\'\", \"type\": \"mutual\" }]');

-- --------------------------------------------------------

--
-- Table structure for table `bi_settings`
--

CREATE TABLE `bi_settings` (
  `id` int(11) NOT NULL,
  `user_ref_id` text DEFAULT NULL,
  `user_json_data` text DEFAULT NULL,
  `default_json_data` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_settings`
--

INSERT INTO `bi_settings` (`id`, `user_ref_id`, `user_json_data`, `default_json_data`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, NULL, '{\r\n  \"selectedTransactionYear\": \"\",\r\n  \"addCOA\": {\r\n    \"contractPrefix\": [\"C#\", \"C #\", \"c#\", \"c #\", \"C # \", \"lc\", \"LC\"],\r\n    \"showItemFieldOnContPre\": true,\r\n    \"showItemFieldOnChange\": true,\r\n    \"treeviewCategoryAsParentGroup\": false,\r\n    \"treeviewCategoryAsSuffix\": true\r\n  },\r\n  \"formSetting\": {\r\n    \"po\": {\r\n      \"resetDateOnSubmit\": false,\r\n      \"separateDelivery\": true,\r\n      \"step\": true,\r\n      \"allowClickOnSteps\": true,\r\n      \"setpAsSections\": true,\r\n      \"stepOrSectionTitle\": {\r\n        \"title1\": \"Item Details\",\r\n        \"desc1\": \"This is description\",\r\n        \"title2\": \"Buyer on account-2\",\r\n        \"desc2\": \"This is description-2\",\r\n        \"title3\": \"Purchase Details-3\",\r\n        \"desc3\": \"This is description-3\",\r\n        \"title4\": \"Delivery Method-4\",\r\n        \"desc4\": \"This is description-4\"\r\n      }\r\n    },\r\n    \"so\": {\r\n      \"resetDateOnSubmit\": false,\r\n      \"separateDelivery\": true,\r\n      \"step\": true,\r\n      \"allowClickOnSteps\": true,\r\n      \"setpAsSections\": true,\r\n      \"stepOrSectionTitle\": {\r\n        \"title1\": \"Item Details\",\r\n        \"desc1\": \"This is description-1\",\r\n        \"title2\": \"Buyer on account-2\",\r\n        \"desc2\": \"This is description-2\",\r\n        \"title3\": \"Purchase Details-3\",\r\n        \"desc3\": \"This is description-3\",\r\n        \"title4\": \"Delivery Method-4\",\r\n        \"desc4\": \"This is description-4\"\r\n      }\r\n    },\r\n    \"py\": { \"resetDateOnSubmit\": false },\r\n    \"re\": { \"resetDateOnSubmit\": false },\r\n    \"ex\": { \"resetDateOnSubmit\": false },\r\n    \"ch\": { \"resetDateOnSubmit\": false },\r\n    \"gj\": { \"resetDateOnSubmit\": false }\r\n  }\r\n}\r\n', '{\"general\":{\"floatDigit\":{\"floatDecimalPoint\":\"2\",\"floatDecimalFixed\":false}},\"coa\":{\"showDefaultAc\":true,\"showSubGroupFieldInListCreation\":true},\"form\":{\"general\":{\"onAccountSystem\":true,\"lotAndGodownSystem\":true,\"allowMultiItemInSinglePO\":true,\"allowMultiCompaniesAsBuyer\":true},\"po\":{\"miltiBroker\":true,\"miltiOnAccountOf\":true,\"allowSukri\":true,\"sukriType\":\"1\",\"sukriPercentage\":\"10\",\"sukriFixed\":\"0\",\"buyerAsCompanyLabel\":\"Company\",\"buyerAsCompanySubLabel\":\"Buyer\",\"gjNarration\":{\"purchase\":\"Purchase AC - Purchased from {{seller}} {{item}}, %[{{no_of_bags}} Bags]%, WT-{{receivedQty}}, @{{rate}}, Term {{term_days}}-Days\",\"seller\":\"Seller AC - Purchased from {{seller}} {{item}}, %[{{no_of_bags}} Bags]%, WT-{{receivedQty}}, @{{rate}}, Term {{term_days}}-Days \",\"cash\":\"Purchased on cash\",\"broker\":\"Broker AC - Purchased from {{seller}}, {{item}}, %[{{no_of_bags}} Bags]%, WT-{{receivedQty}}, @{{rate}}, Term {{term_days}}-Days \",\"sukri\":\"Sukri AC - Purchased from {{seller}} {{item}}, %[{{no_of_bags}} Bags]%, WT-{{receivedQty}}, @{{rate}}, Term {{term_days}}-Days \"},\"allowPartialBrokery\":true},\"so\":{\"miltiBroker\":true,\"miltiOnAccountOf\":true,\"allowSukri\":true,\"sukriType\":\"1\",\"sukriPercentage\":\"10\",\"sukriFixed\":\"0\",\"sellerAsCompanyLabel\":\"Company\",\"sellerAsCompanySubLabel\":\"Seller\",\"gjNarration\":{\"purchase\":\"Purchase AC - Sold to {{buyer}}, {{item}}, {{no_of_bags}} Bags, {{packing}}, WT-{{paidQty}}, @{{rate}}, Terms {{term_days}}-Days\",\"buyer\":\"Buyer AC - Sold to {{buyer}}, {{item}}, {{no_of_bags}} Bags, {{packing}}, WT-{{paidQty}}, @{{rate}}, Terms {{term_days}}-Days\",\"broker\":\"Broker AC - Sold to {{buyer}}, {{item}}, {{no_of_bags}} Bags, {{packing}}, WT-{{paidQty}}, @{{rate}}, Terms {{term_days}}-Days\",\"sukri\":\"Sukri AC - Sold to {{buyer}}, {{item}}, {{no_of_bags}} Bags, {{packing}}, WT-{{paidQty}}, @{{rate}}, Terms {{term_days}}-Days\"},\"allowPartialBrokery\":true},\"py\":{\"allowMultiRemarksOnPOIMSelect\":false,\"singleRemarksRequired\":true,\"gjNarration\":{\"debit\":\"Paid by {{paid_from}}, Ref {{ref_number}}  {{remarks}}\",\"credit_cash\":\"Paid to {{paid_to}}, %[ Ref {{ref_number}}, {{item}} ]% {{remarks}}\",\"credit_bank\":\"Paid to {{paid_to}}, Ref {{ref_number}}, {{item}}, {{remarks}}\",\"debit_cash\":\"Paid by {{paid_from}}, %[ Ref {{ref_number}}, {{item}} ]% {{remarks}}\",\"debit_bank\":\"Paid by {{paid_from}}, Ref {{ref_number}}, {{item}}, {{remarks}}\"},\"allowPaymentByRef\":true,\"allowPaymentByRefOnTerm\":true,\"allowPOAmount\":true,\"allowPOAmountOnReceivingOrSoda\":\"1\"},\"re\":{\"gjNarration\":{\"debit_cash\":\"Rec from {{received_from}}, %[ {{ref_number_so_im}},{{so_item}} ]% , {{remarks}} \",\"credit_cash\":\"Rec {{received_in}}, %[ {{ref_number_so_im}}, {{so_item}} ]% , {{remarks}}\",\"debit_bank\":\"Rec from {{received_from}}, %[ {{ref_number_so_im}},{{so_item}} ]% , {{remarks}} \",\"credit_bank\":\"Rec in {{received_in}},  %[ {{ref_number_so_im}}, {{so_item}} ]% , {{remarks}} \",\"debit_book\":\"Paid to {{received_from}},  %[ {{ref_number_po_im}}, {{po_item}} ]% , {{remarks}} \",\"credit_book\":\"Rec in {{received_in}},  %[ {{ref_number_so_im}}, {{so_item}} ]% , {{remarks}} \"},\"allowReceiptByRef\":true,\"allowReceiptByRefOnTerm\":true,\"allowSOAmount\":true,\"allowSOAmountOnDeliveryOrSoda\":\"1\"},\"ex\":{\"gjNarration\":{\"debit\":\"Paid by {{paid_from}}, Ref {{ref_number}}  {{remarks}}\",\"credit_cash\":\"Paid to {{paid_to}}, %[ Ref {{ref_number}}, {{item}} ]% {{remarks}}\",\"credit_bank\":\"Paid to {{paid_to}}, Ref {{ref_number}}, {{item}}, {{remarks}}\",\"debit_cash\":\"Paid by {{paid_from}}, %[ Ref {{ref_number}}, {{item}} ]% {{remarks}}\",\"debit_bank\":\"Paid by {{paid_from}}, Ref {{ref_number}}, {{item}}, {{remarks}}\"},\"allowMultipleAccount\":true,\"remarksRequired\":true,\"allowExpenseByPORef\":true,\"allowExpenseByLotRef\":true,\"allowExpenseByGroup\":true},\"ch\":{\"gjNarration\":{\"debit_bank\":\"Rec chq from {{received_from}}, %[ {{ref_number_so_im}}, {{so_item}} ]% , {{remarks}}\",\"credit_bank\":\"Rec chq in {{received_in}}, %[ {{ref_number_so_im}}, {{so_item}} ]% , {{remarks}}\",\"debit_book\":\"Paid chq to %[ {{ref_number_po_im}}, {{po_item}} ]% , {{remarks}}\",\"credit_book\":\"Rec chq from %[ {{ref_number_so_im}}, {{so_item}} ]% , {{remarks}}\"},\"allowCheckNumber\":true,\"allowCheckBank\":true,\"allowMultiChequeOnSO\":true},\"gj\":{\"gjNarration\":{\"debit\":\"Trs to {{credit}}, Ref {{description}} \",\"credit\":\"Trs from {{debit}}, Ref {{description}}\"}}},\"reporting\":{\"debitCreditOrInOut\":\"1\",\"negativeValues\":{\"negativeWithMinus\":false,\"negativeToBracket\":true,\"negativeToPositive\":false},\"trailBalance\":{\"showAccountType\":\"true\",\"showDebitCreditLabelCol\":\"true\",\"amountCol\":{\"debitCreditCol\":true,\"debitCreditAndBalanceCol\":false,\"balanceCol\":false,\"negativeWithMinus\":false,\"negativeToBracket\":false,\"negativeToPositive\":false}}}}', NULL, NULL, '2022-06-30', '11:30:54 PM', '1'),
(2, '1', '{\"selectedTransactionYear\":\"\",\"addCOA\":{\"contractPrefix\":[\"C#\",\"C #\",\"c#\",\"c #\",\"C # \",\"lc\",\"LC\"],\"showItemFieldOnContPre\":true,\"showItemFieldOnChange\":true,\"treeviewCategoryAsParentGroup\":false,\"treeviewCategoryAsSuffix\":true},\"formSetting\":{\"po\":{\"resetDateOnSubmit\":false,\"separateDelivery\":true,\"step\":true,\"allowClickOnSteps\":true,\"setpAsSections\":true,\"stepOrSectionTitle\":{\"title1\":\"Item Details\",\"desc1\":\"This is description\",\"title2\":\"Buyer on account-2\",\"desc2\":\"This is description-2\",\"title3\":\"Purchase Details-3\",\"desc3\":\"This is description-3\",\"title4\":\"Delivery Method-4\",\"desc4\":\"This is description-4\"}},\"so\":{\"resetDateOnSubmit\":false,\"separateDelivery\":true,\"step\":true,\"allowClickOnSteps\":true,\"setpAsSections\":true,\"stepOrSectionTitle\":{\"title1\":\"Item Details\",\"desc1\":\"This is description-1\",\"title2\":\"Buyer on account-2\",\"desc2\":\"This is description-2\",\"title3\":\"Purchase Details-3\",\"desc3\":\"This is description-3\",\"title4\":\"Delivery Method-4\",\"desc4\":\"This is description-4\"}},\"py\":{\"resetDateOnSubmit\":false},\"re\":{\"resetDateOnSubmit\":false},\"ex\":{\"resetDateOnSubmit\":false},\"ch\":{\"resetDateOnSubmit\":false},\"gj\":{\"resetDateOnSubmit\":false}}}', '', NULL, NULL, '2022-06-10', '06:11:33 PM', NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bi_so`
--

CREATE TABLE `bi_so` (
  `id` int(11) NOT NULL,
  `so_number` text DEFAULT NULL,
  `so_date` text DEFAULT NULL,
  `ac_ref_id` text DEFAULT NULL,
  `item_ref_id` text DEFAULT NULL,
  `variety_ref_id` text DEFAULT NULL,
  `origin_ref_id` text DEFAULT NULL,
  `model_ref_id` text DEFAULT NULL,
  `brand_ref_id` text DEFAULT NULL,
  `seller_as_company_ref_id` text DEFAULT NULL,
  `branch_ref_id` text DEFAULT NULL,
  `buyer_ref_id` text DEFAULT NULL,
  `quantity` text DEFAULT NULL,
  `allowPartialBrokery` text DEFAULT NULL,
  `brokery_details_json` text DEFAULT NULL,
  `broker_ref_id` text DEFAULT NULL,
  `broker_type_ref_id` text DEFAULT NULL,
  `brokery_value` text DEFAULT NULL,
  `on_acc_buyer_reduce_json` text DEFAULT NULL,
  `on_acc_buyer_reduce_id` text DEFAULT NULL,
  `on_acc_buyer_reduce_type` text DEFAULT NULL,
  `on_acc_buyer_reduce_percentage` text DEFAULT NULL,
  `on_acc_buyer_reduce_qty` text DEFAULT NULL,
  `selling_price` text DEFAULT NULL,
  `bags` text DEFAULT NULL,
  `term_ref_id` text DEFAULT NULL,
  `term_days` text DEFAULT NULL,
  `term_date` text DEFAULT NULL,
  `packing_ref_id` text DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `delivery_details_json` text DEFAULT NULL,
  `delivery_date` text DEFAULT NULL,
  `delivery_from` text DEFAULT NULL,
  `delivery_quantity` text DEFAULT NULL,
  `delivery_date_nested` text DEFAULT NULL,
  `delivery_from_nested` text DEFAULT NULL,
  `delivery_quantity_nested` text DEFAULT NULL,
  `allowSukri` text DEFAULT NULL,
  `sukriType` text DEFAULT NULL,
  `sukriRatio` text DEFAULT NULL,
  `sukriFixed` text DEFAULT NULL,
  `status` text DEFAULT NULL,
  `oldStatus` text DEFAULT NULL,
  `quantity_close` text DEFAULT NULL,
  `payment_close` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bi_so`
--

INSERT INTO `bi_so` (`id`, `so_number`, `so_date`, `ac_ref_id`, `item_ref_id`, `variety_ref_id`, `origin_ref_id`, `model_ref_id`, `brand_ref_id`, `seller_as_company_ref_id`, `branch_ref_id`, `buyer_ref_id`, `quantity`, `allowPartialBrokery`, `brokery_details_json`, `broker_ref_id`, `broker_type_ref_id`, `brokery_value`, `on_acc_buyer_reduce_json`, `on_acc_buyer_reduce_id`, `on_acc_buyer_reduce_type`, `on_acc_buyer_reduce_percentage`, `on_acc_buyer_reduce_qty`, `selling_price`, `bags`, `term_ref_id`, `term_days`, `term_date`, `packing_ref_id`, `remarks`, `delivery_details_json`, `delivery_date`, `delivery_from`, `delivery_quantity`, `delivery_date_nested`, `delivery_from_nested`, `delivery_quantity_nested`, `allowSukri`, `sukriType`, `sukriRatio`, `sukriFixed`, `status`, `oldStatus`, `quantity_close`, `payment_close`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, 'SO-0378-2022', '20-05-2022', '474', '2', '1', '1', NULL, NULL, '2', '', '34', '54000', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', '[{\"id\":\"193\",\"quantity\":54000,\"reduceQty\":54000,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '54000', '255', '0', '7', '3', '', '3', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'partial', NULL, NULL, NULL, '2022-05-20', '10:25:57 AM', '4', '2022-05-24', '11:01:44 AM', '4'),
(2, 'SO-0002-2022', '29-04-2022', '475', '1', '5', '13', NULL, NULL, '2', '', '481', '131620', NULL, '{\"broker_ref_id\":{\"1\":\"482\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":10000}}', '482', '4', '10000', '[{\"id\":\"193\",\"quantity\":244620,\"reduceQty\":131620,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '131620', '96', '0', '5', NULL, '29-04-2022', '3', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', NULL, NULL, NULL, '2022-05-20', '11:27:18 AM', '4', NULL, NULL, NULL),
(3, 'SO-0387-2022', '09-05-2022', '478', '1', '5', '13', NULL, NULL, '2', '', '483', '32080', NULL, '{\"broker_ref_id\":{\"1\":\"35\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":2500}}', '35', '4', '2500', '[{\"id\":\"193\",\"quantity\":64080,\"reduceQty\":32080,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '32080', '100', '640', '6', '25', '15-06-2022', '2', '3/4-6-22 Payment', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', NULL, NULL, NULL, '2022-05-21', '10:18:19 AM', '4', '2022-05-24', '11:33:01 AM', '4'),
(4, 'SO-0004-2022', '21-05-2022', '479', '1', '5', '13', NULL, NULL, '2', '', '393', '32770', NULL, '{\"broker_ref_id\":{\"1\":\"159\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":2500}}', '159', '4', '2500', '[{\"id\":\"193\",\"quantity\":32770,\"reduceQty\":32770,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '32770', '102', '670', '7', '40', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', NULL, NULL, NULL, '2022-05-21', '10:47:50 AM', '4', NULL, NULL, NULL),
(5, 'SO-0005-2022', '21-05-2022', '485', '6', '13', '18', NULL, NULL, '2', '', '344', '5000', NULL, '{\"broker_ref_id\":{\"1\":\"172\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":32500}}', '172', '4', '32500', '[{\"id\":\"193\",\"quantity\":5000,\"reduceQty\":5000,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '5000', '158.5', '100', '7', '10-12', '', '2', '6340/40', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', NULL, NULL, NULL, '2022-05-21', '10:54:55 AM', '4', NULL, NULL, NULL),
(6, 'SO-0006-2022', '21-05-2022', '461', '7', '22', '19', NULL, NULL, '2', '', '403', '397.5', NULL, '{\"broker_ref_id\":{\"1\":\"172\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":7950}}', '172', '4', '7950', '[{\"id\":\"193\",\"quantity\":1375.5,\"reduceQty\":397.5,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '397.5', '275', '275', '7', '12-15', '', '4', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', NULL, NULL, NULL, '2022-05-21', '11:16:26 AM', '4', NULL, NULL, NULL),
(7, 'SO-0007-2022', '16-05-2022', '461', '7', '22', '19', NULL, NULL, '2', '', '417', '200', NULL, '{\"broker_ref_id\":{\"1\":\"172\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":4500}}', '172', '4', '4500', '[{\"id\":\"193\",\"quantity\":1935.5,\"reduceQty\":200,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '200', '430', '5', '5', NULL, '21-05-2022', '5', '17200/40', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', NULL, NULL, NULL, '2022-05-21', '11:34:24 AM', '4', NULL, NULL, NULL),
(8, 'SO-0008-2022', '16-05-2022', '487', '6', '13', '5', NULL, NULL, '2', '', '489', '32170', NULL, '{\"broker_ref_id\":{\"1\":\"135\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":2500}}', '135', '4', '2500', '[{\"id\":\"193\",\"quantity\":32170,\"reduceQty\":32170,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '32170', '145.5', '720', '7', '15-20', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', NULL, NULL, NULL, '2022-05-21', '11:52:09 AM', '4', NULL, NULL, NULL),
(10, 'SO-0379-2022', '27-04-2022', '484', '2', '2', '1', NULL, NULL, '2', '', '404', '26880', NULL, '{\"broker_ref_id\":{\"1\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"3\"},\"brokery\":{\"1\":0.5}}', '2', '3', '0.5', '[{\"id\":\"193\",\"quantity\":135050,\"reduceQty\":26880,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '26880', '257', '0', '5', NULL, '27-04-2022', '3', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'partial', NULL, NULL, NULL, '2022-05-24', '11:06:01 AM', '4', NULL, NULL, NULL),
(11, 'SO-0381-2022', '30-04-2022', '475', '1', '5', '13', NULL, NULL, '2', '', '101', '81000', NULL, '{\"broker_ref_id\":{\"1\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":2000}}', '2', '4', '2000', '[{\"id\":\"193\",\"quantity\":145000,\"reduceQty\":81000,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '81000', '96.5', '0', '8', NULL, '30-04-2022', '2', 'Payment After Delivery', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'pending', NULL, NULL, NULL, '2022-05-24', '11:08:32 AM', '4', NULL, NULL, NULL),
(12, 'SO-0383-2022', '07-05-2022', '476', '1', '5', '13', NULL, NULL, '2', '', '100', '54000', NULL, '{\"broker_ref_id\":{\"1\":\"467\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":1500}}', '467', '4', '1500', '[{\"id\":\"193\",\"quantity\":54000,\"reduceQty\":54000,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '54000', '99.75', '1000', '6', '30', '06-06-2022', '2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'pending', NULL, NULL, NULL, '2022-05-24', '11:11:46 AM', '4', NULL, NULL, NULL),
(13, 'SO-0385-2022', '09-05-2022', '461', '7', '22', '19', NULL, NULL, '2', '', '216', '390.6', NULL, '{\"broker_ref_id\":{\"1\":\"172\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":8765}}', '172', '4', '8765', '[{\"id\":\"193\",\"quantity\":1935.5,\"reduceQty\":390.6,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '390.6', '425', '8', '7', '20-25', '', '4', '17000/40', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', NULL, NULL, NULL, '2022-05-24', '11:31:18 AM', '4', NULL, NULL, NULL),
(14, 'SO-0384-2022', '07-05-2022', '477', '2', '1', '4', NULL, NULL, '2', '', '34', '24000', NULL, '{\"broker_ref_id\":{\"1\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"3\"},\"brokery\":{\"1\":0.5}}', '2', '3', '0.5', '[{\"id\":\"193\",\"quantity\":24000,\"reduceQty\":24000,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '24000', '252', '0', '6', '8', '15-05-2022', '1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'partial', NULL, NULL, NULL, '2022-05-26', '10:26:17 AM', '4', NULL, NULL, NULL),
(15, 'SO-0386-2022', '09-05-2022', '475', '1', '5', '13', NULL, NULL, '2', '', '159', '32350', NULL, '{\"broker_ref_id\":{\"1\":\"482\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":2500}}', '482', '4', '2500', '[{\"id\":\"193\",\"quantity\":145350,\"reduceQty\":32350,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '32350', '97.5', '660', '5', NULL, '26-05-2022', '2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', NULL, NULL, NULL, '2022-05-26', '10:36:29 AM', '4', NULL, NULL, NULL),
(16, 'SO-0394-2022', '16-05-2022', '475', '1', '5', '13', NULL, NULL, '2', '', '159', '32000', NULL, '{\"broker_ref_id\":{\"1\":\"482\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":2500}}', '482', '4', '2500', '[{\"id\":\"193\",\"quantity\":113000,\"reduceQty\":32000,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '32000', '107.5', '640', '5', NULL, '27-05-2022', '2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'pending', NULL, NULL, NULL, '2022-05-27', '11:08:37 AM', '4', NULL, NULL, NULL),
(17, 'SO-0395-2022', '16-05-2022', '494', '6', '14', '5', NULL, NULL, '2', '', '499', '31075', NULL, '{\"broker_ref_id\":{\"1\":\"135\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":2500}}', '135', '4', '2500', '[{\"id\":\"193\",\"quantity\":31075,\"reduceQty\":31075,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '31075', '146', '615', '7', '20', '', '2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', NULL, NULL, NULL, '2022-05-27', '11:11:38 AM', '4', NULL, NULL, NULL),
(18, 'SO-0397-2022', '17-05-2022', '493', '6', '14', '13', NULL, NULL, '2', '', '481', '72000', NULL, '{\"broker_ref_id\":{\"1\":\"465\"},\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '465', '37', '0', '[{\"id\":\"193\",\"quantity\":72000,\"reduceQty\":72000,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '72000', '112', '1440', '6', '40', '25-06-2022', '3', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', NULL, NULL, NULL, '2022-05-27', '11:14:31 AM', '4', '2022-05-27', '11:17:26 AM', '4'),
(19, 'SO-0391-2022', '13-05-2022', '446', '11', '16', '9', NULL, NULL, '1', '', '384', '8150', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', '[{\"id\":\"193\",\"quantity\":23920,\"reduceQty\":8150,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '8150', '118', '270', '5', NULL, '27-05-2022', '5', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', NULL, NULL, NULL, '2022-05-27', '11:46:17 AM', '4', NULL, NULL, NULL),
(20, 'SO-0398-2022', '19-05-2022', '441', '11', '17', '11', NULL, NULL, '2', '', '500', '11890', NULL, '{\"broker_ref_id\":{\"1\":\"428\"},\"brokery_type_ref_id\":{\"1\":\"3\"},\"brokery\":{\"1\":0.5}}', '428', '3', '0.5', '[{\"id\":\"193\",\"quantity\":20880,\"reduceQty\":11890,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '11890', '153', '480', '8', NULL, '27-05-2022', '1', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', NULL, NULL, NULL, '2022-05-27', '12:04:52 PM', '4', NULL, NULL, NULL),
(21, 'SO-0399-2022', '28-05-2022', '495', '1', '6', '13', NULL, NULL, '2', '', '414', '72000', NULL, '{\"broker_ref_id\":{\"1\":\"465\"},\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '465', '37', '0', '[{\"id\":\"193\",\"quantity\":72000,\"reduceQty\":72000,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '72000', '110.5', '1440', '6', '45', '12-07-2022', '2', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'pending', NULL, NULL, NULL, '2022-05-28', '10:12:55 AM', '4', NULL, NULL, NULL),
(22, 'SO-0400-2022', '17-05-2022', '446', '11', '16', '9', NULL, NULL, '1', '', '501', '1500', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', '[{\"id\":\"193\",\"quantity\":23920,\"reduceQty\":1500,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '1500', '120', '50', '5', NULL, '28-05-2022', '5', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'pending', NULL, NULL, NULL, '2022-05-28', '10:17:10 AM', '4', NULL, NULL, NULL),
(23, 'SO-0401-2022', '17-05-2022', '496', '6', '15', '5', NULL, NULL, '2', '', '489', '24660', NULL, '{\"broker_ref_id\":{\"1\":\"35\"},\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '35', '37', '0', '[{\"id\":\"193\",\"quantity\":24660,\"reduceQty\":24660,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '24660', '144', '473', '7', '15', '', '5', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', NULL, NULL, NULL, '2022-05-28', '10:21:12 AM', '4', NULL, NULL, NULL),
(24, 'SO-0396-2022', '17-05-2022', '432', '8', '21', '17', NULL, NULL, '1', '', '207', '70.3', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', '[{\"id\":\"193\",\"quantity\":190,\"reduceQty\":70.6,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '70.6', '312.5', '10', '7', '10', '', '3', '', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', NULL, NULL, NULL, '2022-05-28', '11:09:47 AM', '4', '2022-05-28', '11:11:03 AM', '4'),
(25, 'SO-0402-2022', '23-05-2022', '432', '8', '21', '17', NULL, NULL, '1', '', '377', '106.5', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', '[{\"id\":\"193\",\"quantity\":190,\"reduceQty\":106.5,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '106.5', '1', '15', '5', NULL, '28-05-2022', '3', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'pending', NULL, NULL, NULL, '2022-05-28', '11:15:59 AM', '4', NULL, NULL, NULL),
(26, 'SO-0403-2022', '24-05-2022', '376', '8', '23', '17', NULL, NULL, '1', '', '377', '2650', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', '[{\"id\":\"193\",\"quantity\":2650,\"reduceQty\":2650,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '2650', '187.5', '250', '7', '10-12', '', '3', '7500/40', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', NULL, NULL, NULL, '2022-05-28', '11:17:22 AM', '4', NULL, NULL, NULL),
(27, 'SO-0404-2022', '25-05-2022', '498', '1', '5', '13', NULL, NULL, '1', '', '391', '24600', NULL, '{\"broker_ref_id\":{\"1\":\"35\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":2000}}', '35', '4', '2000', '[{\"id\":\"193\",\"quantity\":123000,\"reduceQty\":24600,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '24600', '108', '480', '6', '40', '04-07-2022', '3', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'pending', NULL, NULL, NULL, '2022-05-28', '11:19:01 AM', '4', NULL, NULL, NULL),
(28, 'SO-0405-2022', '25-05-2022', '498', '1', '5', '13', NULL, NULL, '1', '', '391', '24600', NULL, '{\"broker_ref_id\":{\"1\":\"482\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":2000}}', '482', '4', '2000', '[{\"id\":\"193\",\"quantity\":123000,\"reduceQty\":24600,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '24600', '108', '480', '6', '40', '04-07-2022', '3', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'pending', NULL, NULL, NULL, '2022-05-28', '11:19:57 AM', '4', NULL, NULL, NULL),
(29, 'SO-0406-2022', '25-05-2022', '498', '1', '5', '13', NULL, NULL, '1', '', '483', '24600', NULL, '{\"broker_ref_id\":{\"1\":\"482\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":2000}}', '482', '4', '2000', '[{\"id\":\"193\",\"quantity\":123000,\"reduceQty\":24600,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '24600', '108', '480', '6', '40', '04-07-2022', '3', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'pending', NULL, NULL, NULL, '2022-05-28', '11:21:19 AM', '4', NULL, NULL, NULL),
(30, 'SO-0407-2022', '25-05-2022', '498', '1', '5', '13', NULL, NULL, '1', '', '391', '24600', NULL, '{\"broker_ref_id\":{\"1\":\"482\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":2000}}', '482', '4', '2000', '[{\"id\":\"193\",\"quantity\":123000,\"reduceQty\":24600,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '24600', '108', '480', '6', '40', '04-07-2022', '3', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'pending', NULL, NULL, NULL, '2022-05-28', '11:22:04 AM', '4', NULL, NULL, NULL),
(31, 'SO-0408-2022', '25-05-2022', '498', '1', '5', '13', NULL, NULL, '1', '', '314', '24600', NULL, '{\"broker_ref_id\":{\"1\":\"35\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":24600}}', '35', '4', '24600', '[{\"id\":\"193\",\"quantity\":123000,\"reduceQty\":24600,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '24600', '108', '480', '6', '40', '04-07-2022', '3', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'pending', NULL, NULL, NULL, '2022-05-28', '11:23:17 AM', '4', NULL, NULL, NULL),
(32, 'SO-0409-2022', '25-05-2022', '446', '11', '16', '9', NULL, NULL, '1', '', '501', '1180', NULL, '{\"brokery_type_ref_id\":{\"1\":\"37\"},\"brokery\":{\"1\":\"0\"}}', '', '37', '0', '[{\"id\":\"193\",\"quantity\":23920,\"reduceQty\":1180,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '1180', '120', '40', '5', NULL, '25-05-2022', '5', NULL, NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', NULL, NULL, NULL, '2022-05-28', '11:24:04 AM', '4', NULL, NULL, NULL),
(33, 'SO-0410-2022', '03-06-2022', '498', '1', '5', '13', NULL, NULL, '1', '', '6', '12000', NULL, '{\"broker_ref_id\":{\"1\":\"38\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":4500}}', '38', '4', '4500', '[{\"id\":\"193\",\"quantity\":123000,\"reduceQty\":12000,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '12000', '45', '159', '5', NULL, '03-06-2022', '5', 'asdfasdfasdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', NULL, NULL, NULL, '2022-06-03', '05:33:25 PM', '1', NULL, NULL, NULL),
(34, 'SO-0411-2022', '03-06-2022', '498', '1', '5', '13', NULL, NULL, '1', '', '6', '12000', NULL, '{\"broker_ref_id\":{\"1\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":4500}}', '2', '4', '4500', '[{\"id\":\"193\",\"quantity\":123000,\"reduceQty\":12000,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '12000', '45', '159', '5', NULL, '03-06-2022', '5', 'sdadf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', NULL, NULL, NULL, '2022-06-03', '05:33:54 PM', '1', NULL, NULL, NULL),
(35, 'SO-0412-2022', '04-06-2022', '484', '2', '2', '1', NULL, NULL, '2', '', '6', '12000', NULL, '{\"broker_ref_id\":{\"1\":\"35\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":4500}}', '35', '4', '4500', '[{\"id\":\"193\",\"quantity\":135050,\"reduceQty\":12000,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '12000', '45', '78', '6', '3', '07-06-2022', '2', 'sdfasf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', NULL, '10', NULL, 'delivered', 'partial', NULL, NULL, '2022-06-04', '02:28:08 PM', '1', '2022-06-04', '03:39:40 PM', '1'),
(36, 'SO-0413-2022', '30-06-2022', '498', '1', '5', '13', NULL, NULL, '1', '', '6', '12000', 'true', '{\"broker_ref_id\":{\"1\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":5000}}', '2', '4', '5000', '[{\"id\":\"193\",\"quantity\":123000,\"reduceQty\":12000,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '12000', '12', '100', '5', NULL, '30-06-2022', '5', 'asdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', '1', '10', '0', 'partial', NULL, NULL, NULL, '2022-06-30', '05:16:10 PM', '1', NULL, NULL, NULL),
(37, 'SO-0414-2022', '30-06-2022', '498', '1', '5', '13', NULL, NULL, '1', '', '6', '2000', 'true', '{\"broker_ref_id\":{\"1\":\"38\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":5000}}', '38', '4', '5000', '[{\"id\":\"193\",\"quantity\":123000,\"reduceQty\":2000,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '2000', '10', '100', '5', '', '30-06-2022', '5', 'asdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', '1', '10', '0', 'delivered', NULL, NULL, NULL, '2022-06-30', '11:30:24 PM', '1', '2022-06-30', '11:31:11 PM', '1'),
(38, 'SO-0415-2022', '30-06-2022', '498', '1', '5', '13', NULL, NULL, '1', '', '6', '2000', 'true', '{\"broker_ref_id\":{\"1\":\"38\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":5000}}', '38', '4', '5000', '[{\"id\":\"193\",\"quantity\":123000,\"reduceQty\":2000,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '2000', '10', '100', '5', NULL, '30-06-2022', '5', 'asdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', '1', '10', '0', 'partial', NULL, NULL, NULL, '2022-06-30', '11:31:58 PM', '1', NULL, NULL, NULL),
(39, 'SO-0416-2022', '01-07-2022', '498', '1', '5', '13', NULL, NULL, '1', '', '6', '2000', 'true', '{\"broker_ref_id\":{\"1\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":5000}}', '2', '4', '5000', '[{\"id\":\"193\",\"quantity\":123000,\"reduceQty\":2000,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '2000', '10', '100', '5', NULL, '01-07-2022', '5', 'asdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', '1', '10', '0', 'delivered', NULL, NULL, NULL, '2022-07-01', '12:19:12 AM', '1', NULL, NULL, NULL),
(40, 'SO-0417-2022', '01-07-2022', '498', '1', '5', '13', NULL, NULL, '1', '', '6', '2000', 'true', '{\"broker_ref_id\":{\"1\":\"2\"},\"brokery_type_ref_id\":{\"1\":\"4\"},\"brokery\":{\"1\":5000}}', '2', '4', '5000', '[{\"id\":\"193\",\"quantity\":123000,\"reduceQty\":2000,\"reduceByPercentage\":100,\"reduceType\":\"9\"}]', '193', '9', '100', '2000', '10', '100', '5', NULL, '01-07-2022', '5', 'asdf', NULL, NULL, NULL, NULL, NULL, NULL, NULL, 'true', '1', '10', '0', 'delivered', 'partial', NULL, NULL, '2022-07-01', '12:23:08 AM', '1', '2022-07-01', '01:15:00 AM', '1');

-- --------------------------------------------------------

--
-- Table structure for table `bi_sor`
--

CREATE TABLE `bi_sor` (
  `id` int(11) NOT NULL,
  `gj_ref_id` text DEFAULT NULL,
  `gj_entry_all_debit_ref_ids` text DEFAULT NULL,
  `gj_entry_all_credit_ref_ids` text DEFAULT NULL,
  `gj_entry_desc_ref_id` text DEFAULT NULL,
  `so_ref_id` text DEFAULT NULL,
  `sor_date` text DEFAULT NULL,
  `delivery_mode` text DEFAULT NULL,
  `godown_ref_id` text DEFAULT NULL,
  `no_of_bags` text DEFAULT NULL,
  `truck_number` text DEFAULT NULL,
  `loader_ref_id` text DEFAULT NULL,
  `transporter_ref_id` text DEFAULT NULL,
  `eachBrokery` text DEFAULT NULL,
  `totalBrokery` text DEFAULT NULL,
  `isSukriEdit` text DEFAULT NULL,
  `sukri` text DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `lot_details_json` text DEFAULT NULL,
  `lot_ref_id` text DEFAULT NULL,
  `lot_quantity` text DEFAULT NULL,
  `cross_por_quantity` text DEFAULT NULL,
  `cross_po_ref_id` text DEFAULT NULL,
  `cross_por_ref_id` text DEFAULT NULL,
  `cross_by` text DEFAULT NULL,
  `status` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bi_sor`
--

INSERT INTO `bi_sor` (`id`, `gj_ref_id`, `gj_entry_all_debit_ref_ids`, `gj_entry_all_credit_ref_ids`, `gj_entry_desc_ref_id`, `so_ref_id`, `sor_date`, `delivery_mode`, `godown_ref_id`, `no_of_bags`, `truck_number`, `loader_ref_id`, `transporter_ref_id`, `eachBrokery`, `totalBrokery`, `isSukriEdit`, `sukri`, `remarks`, `lot_details_json`, `lot_ref_id`, `lot_quantity`, `cross_por_quantity`, `cross_po_ref_id`, `cross_por_ref_id`, `cross_by`, `status`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, '3', '7', '8', '7', '1', '09-05-2022', 'by_po', NULL, NULL, 'TKH-866', '2', '2', '', '', '', '', '', NULL, NULL, NULL, '26820', '2', '2', 'po', NULL, '2022-05-20', '10:41:55 AM', '4', NULL, NULL, NULL),
(2, '5', '13', '14', '13', '1', '09-05-2022', 'by_po', NULL, NULL, 'LS-7500', '2', '2', '', '', '', '', '', NULL, NULL, NULL, '26845', '2', '3', 'po', NULL, '2022-05-20', '10:42:55 AM', '4', NULL, NULL, NULL),
(3, '11', '27', '28,29,30', '27', '3', '16-05-2022', 'by_po', NULL, '300', 'JU-9595', '1', '1', '1137.5', '1137.5', '', '113.75', '', NULL, NULL, NULL, '14560', '7', '4', 'po', NULL, '2022-05-21', '10:20:54 AM', '4', NULL, NULL, NULL),
(4, '16', '39', '40,41,42', '39', '3', '17-05-2022', 'by_po', NULL, '220', 'JT-4136', '1', '1', '807.03125', '807.03125', '', '80.703125', '', NULL, NULL, NULL, '10330', '7', '5', 'po', NULL, '2022-05-21', '10:22:28 AM', '4', NULL, NULL, NULL),
(5, '50', '109', '110,111,112', '109', '4', '12-05-2022', 'by_po', NULL, '670', 'TKV-550', '1', '1', '2500', '2500', '', '250', '', NULL, NULL, NULL, '32770', '8', '7', 'po', NULL, '2022-05-21', '10:49:18 AM', '4', NULL, NULL, NULL),
(6, '64', '139', '140,141,142', '139', '5', '12-05-2022', 'by_po', NULL, '100', 'YU-25', '1', '2', '32500', '32500', '', '3250', '', NULL, NULL, NULL, '5000', '11', '8', 'po', NULL, '2022-05-21', '10:56:08 AM', '4', NULL, NULL, NULL),
(7, '94', '201', '202,203,204', '201', '6', '12-05-2022', 'by_po', NULL, '10', 'LU-520', '1', '1', '7950', '7950', '', '795', '', '[]', '', '', '397.5', '13', '10', 'so', NULL, '2022-05-21', '11:17:20 AM', '4', NULL, NULL, NULL),
(8, '117', '249', '250,251,252', '249', '7', '16-05-2022', 'by_po', NULL, '5', 'LU-51', '1', '1', '4500', '4500', '', '450', '', '[]', '', '', '200', '15', '12', 'so', NULL, '2022-05-21', '11:35:58 AM', '4', NULL, NULL, NULL),
(9, '133', '285', '286,287,288', '285', '8', '18-05-2022', 'by_po', NULL, '720', 'SBB-645', '1', '1', '2500', '2500', '', '250', '', NULL, NULL, NULL, '32170', '16', '13', 'po', NULL, '2022-05-21', '11:53:13 AM', '4', NULL, NULL, NULL),
(10, '150', '325', '326,327,328', '325', '2', '08-05-2022', 'by_po', NULL, '', 'GLT-7732', '1', '1', '1973.8641543838', '1973.8641543838', '', '197.38641543838', '', NULL, NULL, NULL, '25980', '4', '14', 'po', NULL, '2022-05-21', '05:33:46 PM', '5', NULL, NULL, NULL),
(12, '173', '395', '396,397,398', '395', '2', '08-05-2022', 'by_po', NULL, '', 'TKZ-477', '1', '1', '2064.2759459049', '2064.2759459049', '', '206.42759459049', '', NULL, NULL, NULL, '27170', '4', '16', 'po', NULL, '2022-05-23', '10:42:22 AM', '4', NULL, NULL, NULL),
(13, '175', '403', '404,405,406', '403', '2', '08-05-2022', 'by_po', NULL, '', 'GLT-8421', '1', '1', '1943.4736362255', '1943.4736362255', '', '194.34736362255', '', NULL, NULL, NULL, '25580', '4', '17', 'po', NULL, '2022-05-23', '10:43:03 AM', '4', NULL, NULL, NULL),
(14, '178', '413', '414,415,416', '413', '2', '08-05-2022', 'by_po', NULL, '', 'TKF-065', '1', '1', '2037.6842425163', '2037.6842425163', '', '203.76842425163', '', NULL, NULL, NULL, '26820', '4', '18', 'po', NULL, '2022-05-23', '10:46:25 AM', '4', NULL, NULL, NULL),
(15, '180', '423', '424,425,426', '423', '2', '08-05-2022', 'by_po', NULL, '', 'TKT-456', '1', '1', '1980.7020209695', '1980.7020209695', '', '198.07020209695', '', NULL, NULL, NULL, '26070', '4', '19', 'po', NULL, '2022-05-23', '10:47:36 AM', '4', NULL, NULL, NULL),
(16, '296', '673', '674,675,676', '673', '3', '17-05-2022', 'by_po', NULL, '147', 'JT-4136', '1', '1', '560.31795511222', '560.31795511222', '', '56.031795511222', '', NULL, NULL, NULL, '7190', '7', '20', 'po', NULL, '2022-05-26', '10:39:17 AM', '4', NULL, NULL, NULL),
(17, '298', '679', '680,681,682', '679', '15', '12-05-2022', 'by_po', NULL, '660', 'EX-2253', '1', '1', '2500', '2500', '', '250', '', NULL, NULL, NULL, '32350', '9', '21', 'po', NULL, '2022-05-26', '10:45:30 AM', '4', NULL, NULL, NULL),
(18, '299', '683', '684,685,686', '683', '10', '10-05-2022', 'by_godown', '13', '', 'JT-5131', '1', '1', '34283.8', '34283.8', '', '3428', '', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":26680}}', '2', '26680', NULL, NULL, NULL, NULL, NULL, '2022-05-26', '11:12:10 AM', '4', NULL, NULL, NULL),
(19, '300', '687', '688,689,690', '687', '13', '09-05-2022', 'by_godown', '12', '8', '-', '1', '1', '8765', '8765', 'true', '877', '', '{\"lot_ref_id\":{\"1\":\"3\"},\"quantity\":{\"1\":390.6}}', '3', '390.6', NULL, NULL, NULL, NULL, NULL, '2022-05-26', '11:13:53 AM', '4', NULL, NULL, NULL),
(20, '304', '697', '698,699,700', '697', '14', '12-05-2022', 'by_godown', '13', '960', 'NAB-004', '1', '1', '30145.5', '30145.5', 'true', '3015', '', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":23925}}', '2', '23925', NULL, NULL, NULL, NULL, NULL, '2022-05-27', '10:49:45 AM', '4', NULL, NULL, NULL),
(21, '306', '703', '704', '703', '18', '18-05-2022', 'by_po', NULL, '1440', '00', '1', '1', '', '', '', '', '', NULL, NULL, NULL, '72000', '20', '22', 'po', NULL, '2022-05-27', '11:18:28 AM', '4', NULL, NULL, NULL),
(22, '307', '705', '706,707,708', '705', '17', '20-05-2022', 'by_po', NULL, '615', 'SBB-645', '1', '1', '2500', '2500', '', '250', '', '[]', '', '', '31075', '19', '23', 'so', NULL, '2022-05-27', '11:20:20 AM', '4', NULL, NULL, NULL),
(23, '311', '717', '718', '717', '19', '13-05-2022', 'by_godown', '2', '270', 'E-3634', '1', '1', '', '', '', '', '', '{\"lot_ref_id\":{\"1\":\"4\"},\"quantity\":{\"1\":8150}}', '4', '8150', NULL, NULL, NULL, NULL, NULL, '2022-05-27', '11:47:13 AM', '4', NULL, NULL, NULL),
(24, '328', '757', '758', '757', '24', '17-05-2022', 'by_godown', '12', '10', '000', '1', '1', '', '', '', '', '', '{\"lot_ref_id\":{\"1\":\"6\"},\"quantity\":{\"1\":70.3}}', '6', '70.3', NULL, NULL, NULL, NULL, NULL, '2022-05-28', '11:11:51 AM', '4', NULL, NULL, NULL),
(25, '334', '773', '774', '773', '23', '21-05-2022', 'by_po', NULL, '473', 'E-7781', '1', '1', '', '', '', '', '', NULL, NULL, NULL, '24660', '22', '27', 'po', NULL, '2022-05-28', '11:25:52 AM', '4', NULL, NULL, NULL),
(26, '338', '781', '782', '781', '26', '24-05-2022', 'by_po', NULL, '250', '00', '1', '1', '', '', '', '', '', NULL, NULL, NULL, '2650', '23', '28', 'po', NULL, '2022-05-28', '11:26:37 AM', '4', NULL, NULL, NULL),
(27, '339', '783', '784,785,786', '783', '20', '21-05-2022', 'by_godown', '2', '480', 'FDC-8025', '1', '1', '9095.85', '9095.85', 'true', '910', '', '{\"lot_ref_id\":{\"1\":\"5\"},\"quantity\":{\"1\":11890}}', '5', '11890', NULL, NULL, NULL, NULL, NULL, '2022-05-28', '12:05:25 PM', '4', NULL, NULL, NULL),
(28, '340', '787', '788', '787', '32', '25-05-2022', 'by_godown', '2', '40', 'KP-3926', '1', '1', '', '', '', '', '', '{\"lot_ref_id\":{\"1\":\"4\"},\"quantity\":{\"1\":1180}}', '4', '1180', NULL, NULL, NULL, NULL, NULL, '2022-05-28', '12:06:40 PM', '4', NULL, NULL, NULL),
(29, '347', '826', '827,828,829', '826', '33', '03-06-2022', 'by_godown', '13', '50', '123', '4', '3', '4500', '4500', '', '450', '', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":12000}}', '2', '12000', '', '', '', NULL, NULL, '2022-06-03', '05:46:03 PM', '1', '2022-06-03', '05:49:12 PM', '1'),
(30, '348', '846', '847,848,849', '846', '34', '03-06-2022', 'by_godown', '13', '50', '123', '4', '3', '4500', '4500', '', '450', '', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":12000}}', '2', '12000', '', '', '', NULL, NULL, '2022-06-03', '05:46:31 PM', '1', '2022-06-03', '07:02:08 PM', '1'),
(31, '349', '850', '851,852,853', '850', '35', '04-06-2022', 'by_godown', '13', '450', 'TR-456', '2', '2', '4312.500000000001', '4312.500000000001', '', '431', 'as fasdf asdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":11500}}', '2', '11500', NULL, NULL, NULL, NULL, NULL, '2022-06-04', '02:28:41 PM', '1', NULL, NULL, NULL),
(34, '380', '1013', '1014,1015,1016', '1013', '36', '30-06-2022', 'by_godown', '13', '100', 'TR-123', '4', '3', '4583.333333333333', '4583.333333333333', '', '458.33', 'asdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":11000}}', '2', '11000', '', '', '', NULL, NULL, '2022-06-30', '08:59:58 PM', '1', '2022-06-30', '09:24:41 PM', '1'),
(35, '385', '1041', '1042,1043,1044', '1041', '37', '30-06-2022', 'by_godown', '13', '100', 'TR-123', '4', '3', '5000', '5000', '', '500', 'asdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":2000}}', '2', '2000', NULL, NULL, NULL, NULL, NULL, '2022-06-30', '11:32:30 PM', '1', NULL, NULL, NULL),
(36, '386', '1045', '1046,1047,1048', '1045', '38', '30-06-2022', 'by_godown', '13', '100', 'TR-123', '4', '3', '2500', '2500', '', '250', 'asdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":1000}}', '2', '1000', NULL, NULL, NULL, NULL, NULL, '2022-06-30', '11:38:08 PM', '1', NULL, NULL, NULL),
(37, '387', '1049', '1050,1051,1052', '1049', '39', '01-07-2022', 'by_godown', '13', '100', 'TR-123', '4', '3', '5000', '5000', '', '500', 'asdf', '{\"quantity\":{\"1\":2000},\"lot_ref_id\":{\"1\":\"2\"}}', '2', '2000', NULL, NULL, NULL, NULL, NULL, '2022-07-01', '12:24:17 AM', '1', NULL, NULL, NULL),
(38, '388', '1053', '1054,1055,1056', '1053', '40', '01-07-2022', 'by_godown', '13', '100', 'TR-123', '4', '3', '2500', '2500', '', '250', 'asdf', '{\"lot_ref_id\":{\"1\":\"2\"},\"quantity\":{\"1\":1000}}', '2', '1000', NULL, NULL, NULL, NULL, NULL, '2022-07-01', '12:25:02 AM', '1', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bi_users`
--

CREATE TABLE `bi_users` (
  `id` int(11) NOT NULL,
  `first_name` text DEFAULT NULL,
  `last_name` text DEFAULT NULL,
  `username` text DEFAULT NULL,
  `password` text DEFAULT NULL,
  `contact_number` text DEFAULT NULL,
  `email` text DEFAULT NULL,
  `address` text DEFAULT NULL,
  `company_ref_ids` text DEFAULT NULL,
  `branch_ref_ids` text DEFAULT NULL,
  `profileImage` text DEFAULT NULL,
  `role` text DEFAULT NULL,
  `status` text DEFAULT NULL,
  `approve_status` text DEFAULT NULL,
  `current_login` text DEFAULT NULL,
  `last_login` text DEFAULT NULL,
  `second_last_login` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_users`
--

INSERT INTO `bi_users` (`id`, `first_name`, `last_name`, `username`, `password`, `contact_number`, `email`, `address`, `company_ref_ids`, `branch_ref_ids`, `profileImage`, `role`, `status`, `approve_status`, `current_login`, `last_login`, `second_last_login`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, 'Kashif', 'Fazal', 'kashiffazal', 'kma123$kma123$', '03152048416', 'kashiffazal99@gmail.com', 'Karachi, Pakistan', '1,2,3,4,5', NULL, '1_61452profileImage.png', '1', '1', 'true', '2022-07-05, 02:31:20 PM', '2022-07-03, 04:01:27 PM', '2022-06-30, 03:34:06 PM', NULL, NULL, NULL, '2022-03-06', '02:13:52 AM', '1'),
(2, 'Saleem', 'Sattar', 'saleem', 'saleemzee456$', '+92 321 8242634', 'zeeshanenterprises2007@gmail.com', NULL, '1,2,3,4,5', NULL, '2_2847fprofileImage.png', '2', '1', 'true', '2022-05-20, 11:39:13 AM', '', '', '2022-03-06', '01:45:02 AM', '1', '2022-03-06', '02:09:51 AM', '1'),
(3, 'Zaid', '', 'zaid', 'zaid456$', '+92 346 1844260', 'zaidqazi99@gmail.com', NULL, '1,2,3,5,4', NULL, '3_a3322profileImage.png', '5', '3', 'true', '2022-04-08, 12:14:28 PM', '2022-04-06, 04:27:09 PM', '2022-03-25, 11:54:05 AM', '2022-03-06', '02:01:38 AM', '1', '2022-05-20', '11:41:26 AM', '2'),
(4, 'Arif', '', 'Arif', '12345678', '0322-2404536', 'arif.mohammad2424@gmail.com', NULL, '2,1', NULL, NULL, '3', '1', 'true', '2022-05-28, 10:54:50 AM', '2022-05-28, 10:54:23 AM', '2022-05-28, 10:07:51 AM', '2022-03-17', '11:30:11 AM', '3', '2022-05-26', '12:08:22 PM', '1'),
(5, 'Muhammad Hammad', 'Jaan', 'Hammad', 'hammad jan 2000', '03102414528', 'm.hammaddeveloper@gmail.com', NULL, '2', NULL, '5_93ce6profileImage.png', '4', '1', 'true', '2022-05-28, 10:07:35 AM', '2022-05-27, 11:23:56 AM', '2022-05-27, 10:13:27 AM', '2022-04-06', '04:31:09 PM', '3', '2022-05-21', '10:10:29 AM', '5'),
(6, 'Muhammad', 'Waqas', 'waqasnagori', '12345678', '03242347949', 'muhammadwaqasnagori@gmail.com', NULL, '2', NULL, NULL, '4', '3', 'true', '2022-04-10, 02:29:40 AM', '2022-04-08, 02:33:22 PM', '2022-04-08, 12:43:16 PM', '2022-04-06', '04:32:46 PM', '3', '2022-05-20', '11:42:17 AM', '2');

-- --------------------------------------------------------

--
-- Table structure for table `bi_users_permission`
--

CREATE TABLE `bi_users_permission` (
  `id` int(11) NOT NULL,
  `permission` text DEFAULT NULL,
  `description` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_users_permission`
--

INSERT INTO `bi_users_permission` (`id`, `permission`, `description`) VALUES
(1, 'IMP - Form', 'Main access for SMTP including link on navigation (Default is view)'),
(2, 'IMP - Log', 'Add new SMTP credentials'),
(3, 'PO - Form', 'Edit SMTP'),
(4, 'PO - Rec Form', 'Delete SMTP'),
(5, 'PO - Log', 'Main access for user management including link on navigation.'),
(6, 'SO - Form', 'Allow to create users.'),
(7, 'SO - Rec Form', 'Can view all users created by him/her.'),
(8, 'SO - Log', 'Edit users created by him/her.'),
(9, 'GJ - Form', 'Create user role.'),
(10, 'GJ - Log', 'Edit user role created by him/her.'),
(11, 'Voucher - Payment - Form', 'Delete roles created by him/her.'),
(12, 'Voucher - Payment - Log', 'Main access for list & Subscribers link on navigation, including list view.'),
(13, 'Voucher - Receipt - Form', 'Allow to create lists.'),
(14, 'Voucher - Receipt - Log', 'Delete List created by him/her.'),
(15, 'Cheque Book - Form', 'Allow to view subscribers of list.'),
(16, 'Cheque Book - Log', 'Main access for campaign link on navigation.'),
(17, 'Create Account List', 'Allow to create campaign.'),
(18, 'Chart Of Account', 'Allow to delete campaign.'),
(19, 'Inventory Adjustment', 'Allow to copy campaign.'),
(20, 'Edit Profile', 'Allow to view sent campaign.'),
(21, 'Reset Password', 'Allow to view draft campaign.'),
(22, 'Import Database', 'Allow to send draft campaign.'),
(23, 'Export Database', 'Allow to view campaign reports.'),
(24, 'Users - Create', 'Allow to create users.'),
(25, 'Users - Log', 'Can view all users created by him/her.'),
(26, 'Users - Edit', 'Edit users created by him/her.'),
(27, 'Users - Create Role', 'Create user role.'),
(28, 'Users - Edit Role', 'Edit user role created by him/her.'),
(29, 'Users - Delete Role', 'Delete roles created by him/her.');

-- --------------------------------------------------------

--
-- Table structure for table `bi_users_role`
--

CREATE TABLE `bi_users_role` (
  `id` int(11) NOT NULL,
  `role` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `permission_ref_ids` text DEFAULT NULL,
  `hideForOthers` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_users_role`
--

INSERT INTO `bi_users_role` (`id`, `role`, `description`, `permission_ref_ids`, `hideForOthers`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, 'Developer', 'Application developer', 'all', '', '2019-07-21', '04:34:15 PM', '1', '2020-03-07', '05:17:41 PM', '1'),
(2, 'Super Admin', 'Application super admin', 'all', '', '2019-07-21', '04:29:48 PM', '1', '2020-03-07', '05:17:32 PM', '1'),
(3, 'Admin', 'Application admin', '16,17,18,19,20,21,22,23,24,25,26,27,28,29,1,3', '', '2019-07-30', '05:26:26 PM', '1', '2020-03-07', '05:01:50 PM', '1'),
(4, 'Data Entry', 'Data Entry', '12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,2', '', '2019-07-21', '04:30:38 PM', '1', '2020-03-07', '05:04:31 PM', '1'),
(5, 'New User Demo', 'This is demo user', '5,2,7,13', '', '2020-03-07', '05:00:53 PM', '1', '2020-03-07', '05:09:49 PM', '1');

-- --------------------------------------------------------

--
-- Table structure for table `bi_users_status`
--

CREATE TABLE `bi_users_status` (
  `id` int(11) NOT NULL,
  `status` text DEFAULT NULL,
  `description` text DEFAULT NULL,
  `errorTitle` text NOT NULL,
  `errorMsg` text NOT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text NOT NULL,
  `updated_time` text NOT NULL,
  `updated_by` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

--
-- Dumping data for table `bi_users_status`
--

INSERT INTO `bi_users_status` (`id`, `status`, `description`, `errorTitle`, `errorMsg`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, 'Active', 'Active user', '', '', '20-07-2019', '01:13:45 PM', '1', '', '', ''),
(2, 'In Active', 'In active user', 'Inactive', 'Your account is not active.', '20-07-2019', '01:13:45 PM', '1', '', '', ''),
(3, 'Block', 'block user', 'Blocked', 'Your account is blocked.', '20-07-2019', '01:13:45 PM', '1', '', '', ''),
(4, 'Unverified Email', 'Unverified Email', 'Unverified Email', 'Your email is not verified.', '20-07-2019', '01:13:45 PM', '1', '', '', '');

-- --------------------------------------------------------

--
-- Table structure for table `bi_voucher_ex`
--

CREATE TABLE `bi_voucher_ex` (
  `id` int(11) NOT NULL,
  `gj_ref_id` text DEFAULT NULL,
  `gj_entry_all_debit_ref_ids` text DEFAULT NULL,
  `gj_entry_all_credit_ref_ids` text DEFAULT NULL,
  `gj_entry_desc_ref_id` text DEFAULT NULL,
  `tr_code` text DEFAULT NULL,
  `ex_date` text DEFAULT NULL,
  `refBy_ref_id` text DEFAULT NULL,
  `ref_number_po` text DEFAULT NULL,
  `ref_number_im` text DEFAULT NULL,
  `ref_number_lot` text DEFAULT NULL,
  `ex_group_ref_id` text DEFAULT NULL,
  `paid_to_json` text DEFAULT NULL,
  `paid_to_ref_id` text DEFAULT NULL,
  `paid_to_amount` text DEFAULT NULL,
  `paid_from_ref_id` text DEFAULT NULL,
  `amount` text DEFAULT NULL,
  `company_ref_id` text DEFAULT NULL,
  `branch_ref_id` text DEFAULT NULL,
  `is_default_company` text DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `status` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=MyISAM DEFAULT CHARSET=latin1;

-- --------------------------------------------------------

--
-- Table structure for table `bi_voucher_py`
--

CREATE TABLE `bi_voucher_py` (
  `id` int(11) NOT NULL,
  `gj_ref_id` text DEFAULT NULL,
  `gj_entry_all_debit_ref_ids` text DEFAULT NULL,
  `gj_entry_all_credit_ref_ids` text DEFAULT NULL,
  `gj_entry_desc_ref_id` text DEFAULT NULL,
  `tr_code` text DEFAULT NULL,
  `py_date` text DEFAULT NULL,
  `paid_to_ref_id` text DEFAULT NULL,
  `refBy_ref_id` text DEFAULT NULL,
  `ref_number_po` text DEFAULT NULL,
  `ref_number_im` text DEFAULT NULL,
  `paid_from_ref_id` text DEFAULT NULL,
  `amount` text DEFAULT NULL,
  `company_ref_id` text DEFAULT NULL,
  `branch_ref_id` text DEFAULT NULL,
  `is_default_company` text DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `multi_remarks_json` text DEFAULT NULL,
  `multi_remarks_ref_id` text DEFAULT NULL,
  `multi_remarks_amount` text DEFAULT NULL,
  `status` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bi_voucher_py`
--

INSERT INTO `bi_voucher_py` (`id`, `gj_ref_id`, `gj_entry_all_debit_ref_ids`, `gj_entry_all_credit_ref_ids`, `gj_entry_desc_ref_id`, `tr_code`, `py_date`, `paid_to_ref_id`, `refBy_ref_id`, `ref_number_po`, `ref_number_im`, `paid_from_ref_id`, `amount`, `company_ref_id`, `branch_ref_id`, `is_default_company`, `remarks`, `multi_remarks_json`, `multi_remarks_ref_id`, `multi_remarks_amount`, `status`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, '153', '355', '356', '356', 'PY-0001-2022', '06-05-2022', '76', '', '', '', '1', '50000', '1', '1', 'true', 'Aram Bagh Madarsa Z/A', NULL, NULL, NULL, NULL, '2022-05-23', '10:16:32 AM', '5', '2022-05-23', '10:18:02 AM', '5'),
(2, '154', '353', '354', '354', 'PY-0002-2022', '06-05-2022', '76', '', '', '', '1', '90000', '1', '1', 'true', 'MSM Jamat Z/A', NULL, NULL, NULL, NULL, '2022-05-23', '10:17:27 AM', '5', '2022-05-23', '10:17:55 AM', '5'),
(3, '155', '357', '358', '358', 'PY-0003-2022', '06-05-2022', '75', '', NULL, NULL, '1', '250000', '1', '1', 'true', 'Home Monthly', NULL, NULL, NULL, NULL, '2022-05-23', '10:18:40 AM', '5', NULL, NULL, NULL),
(4, '156', '359', '360', '360', 'PY-0004-2022', '06-05-2022', '76', '', NULL, NULL, '1', '30000', '1', '1', 'true', 'Ilyas Chacha 10000, Amina 10000, Rahil 10000', NULL, NULL, NULL, NULL, '2022-05-23', '10:19:35 AM', '5', NULL, NULL, NULL),
(5, '157', '361', '362', '362', 'PY-0005-2022', '06-05-2022', '134', '', NULL, NULL, '1', '25000', '1', '1', 'true', 'Dep Nazir / Meezan', NULL, NULL, NULL, NULL, '2022-05-23', '10:22:13 AM', '5', NULL, NULL, NULL),
(6, '158', '363', '364', '364', 'PY-0006-2022', '06-05-2022', '86', '', NULL, NULL, '1', '150000', '1', '1', 'true', 'Monthly', NULL, NULL, NULL, NULL, '2022-05-23', '10:23:09 AM', '5', NULL, NULL, NULL),
(7, '159', '365', '366', '366', 'PY-0007-2022', '06-05-2022', '64', '', NULL, NULL, '1', '12200', '1', '1', 'true', 'Sweeper 6200, Manifest 1000, Amin Sattar 5000', NULL, NULL, NULL, NULL, '2022-05-23', '10:24:11 AM', '5', NULL, NULL, NULL),
(8, '160', '367', '368', '368', 'PY-0008-2022', '06-05-2022', '234', '', NULL, NULL, '1', '15000', '1', '1', 'true', 'Masjid bangali Para', NULL, NULL, NULL, NULL, '2022-05-23', '10:25:11 AM', '5', NULL, NULL, NULL),
(9, '161', '369', '370', '370', 'PY-0009-2022', '06-05-2022', '64', '', NULL, NULL, '1', '5000', '1', '1', 'true', 'Masjid Aram Bagh', NULL, NULL, NULL, NULL, '2022-05-23', '10:25:40 AM', '5', NULL, NULL, NULL),
(10, '162', '371', '372', '372', 'PY-0010-2022', '06-05-2022', '65', '', NULL, NULL, '1', '5000', '1', '1', 'true', 'Masjid Jinnah', NULL, NULL, NULL, NULL, '2022-05-23', '10:26:24 AM', '5', NULL, NULL, NULL),
(11, '163', '373', '374', '374', 'PY-0011-2022', '06-05-2022', '76', '', NULL, NULL, '1', '363000', '1', '1', 'true', 'Home 350000, Ration 3000, Dawood Z/A 10000', NULL, NULL, NULL, NULL, '2022-05-23', '10:27:51 AM', '5', NULL, NULL, NULL),
(12, '164', '375', '376', '376', 'PY-0012-2022', '06-05-2022', '64', '', NULL, NULL, '1', '76000', '1', '1', 'true', 'Polani Travel', NULL, NULL, NULL, NULL, '2022-05-23', '10:28:31 AM', '5', NULL, NULL, NULL),
(13, '165', '377', '378', '378', 'PY-0013-2022', '06-05-2022', '97', '', NULL, NULL, '1', '68000', '1', '1', 'true', 'Monthly', NULL, NULL, NULL, NULL, '2022-05-23', '10:31:17 AM', '5', NULL, NULL, NULL),
(14, '166', '379', '380', '380', 'PY-0014-2022', '06-05-2022', '172', '', NULL, NULL, '1', '50000', '1', '1', 'true', 'Monthly', NULL, NULL, NULL, NULL, '2022-05-23', '10:31:43 AM', '5', NULL, NULL, NULL),
(15, '167', '381', '382', '382', 'PY-0015-2022', '06-05-2022', '79', '', NULL, NULL, '41', '33000', '1', '1', 'true', 'Salary Paid April - 22', NULL, NULL, NULL, NULL, '2022-05-23', '10:32:21 AM', '5', NULL, NULL, NULL),
(16, '168', '383', '384', '384', 'PY-0016-2022', '06-05-2022', '89', '', NULL, NULL, '1', '3000', '1', '1', 'true', 'Paid cash', NULL, NULL, NULL, NULL, '2022-05-23', '10:33:02 AM', '5', NULL, NULL, NULL),
(17, '169', '385', '386', '386', 'PY-0017-2022', '06-05-2022', '88', '', NULL, NULL, '59', '27500', '1', '1', 'true', 'Salary Paid April - 22 ', NULL, NULL, NULL, NULL, '2022-05-23', '10:33:49 AM', '5', NULL, NULL, NULL),
(18, '170', '387', '388', '388', 'PY-0018-2022', '06-05-2022', '89', '', NULL, NULL, '59', '24500', '1', '1', 'true', 'Salary April - 2022', NULL, NULL, NULL, NULL, '2022-05-23', '10:34:31 AM', '5', NULL, NULL, NULL),
(19, '171', '389', '390', '390', 'PY-0019-2022', '06-05-2022', '233', '', NULL, NULL, '59', '28000', '1', '1', 'true', 'Anfal Salary 25000 Petrol 3000', NULL, NULL, NULL, NULL, '2022-05-23', '10:35:27 AM', '5', NULL, NULL, NULL),
(20, '176', '417', '418', '418', 'PY-0020-2022', '06-05-2022', '491', '', '', '', '41', '1172336', '1', '1', 'true', 'COC ETO 924418, SAPT 98238 Cosco 149680', NULL, NULL, NULL, NULL, '2022-05-23', '10:45:59 AM', '5', '2022-05-23', '10:47:12 AM', '5'),
(21, '181', '427', '428', '428', 'PY-0021-2022', '06-05-2022', '491', '', NULL, NULL, '41', '175000', '1', '1', 'true', 'Cosco', NULL, NULL, NULL, NULL, '2022-05-23', '10:47:42 AM', '5', NULL, NULL, NULL),
(22, '182', '429', '430', '430', 'PY-0022-2022', '06-05-2022', '492', '', NULL, NULL, '41', '1152584', '1', '1', 'true', 'COC ETO 904666, SAPT 98238, Cosco 149860', NULL, NULL, NULL, NULL, '2022-05-23', '10:50:35 AM', '5', NULL, NULL, NULL),
(23, '183', '431', '432', '432', 'PY-0023-2022', '06-05-2022', '492', '', NULL, NULL, '41', '175000', '1', '1', 'true', 'Cosco', NULL, NULL, NULL, NULL, '2022-05-23', '10:51:01 AM', '5', NULL, NULL, NULL),
(24, '184', '433', '434', '434', 'PY-0024-2022', '06-05-2022', '455', '', NULL, NULL, '41', '211480', '1', '1', 'true', 'QICT', NULL, NULL, NULL, NULL, '2022-05-23', '10:52:09 AM', '5', NULL, NULL, NULL),
(25, '185', '435', '436', '436', 'PY-0025-2022', '06-05-2022', '455', '', NULL, NULL, '41', '261800', '1', '1', 'true', 'Maersk Pakistan', NULL, NULL, NULL, NULL, '2022-05-23', '10:52:58 AM', '5', NULL, NULL, NULL),
(26, '186', '437', '438', '438', 'PY-0026-2022', '06-05-2022', '87', '', NULL, NULL, '41', '35000', '1', '1', 'true', 'Salary Paid April - 22', NULL, NULL, NULL, NULL, '2022-05-23', '10:53:39 AM', '5', NULL, NULL, NULL),
(27, '187', '439', '440', '440', 'PY-0027-2022', '07-05-2022', '127', '', NULL, NULL, '1', '567', '1', '1', 'true', 'Kesc Bill Flat # 702', NULL, NULL, NULL, NULL, '2022-05-23', '10:54:16 AM', '5', NULL, NULL, NULL),
(28, '188', '447', '448', '448', 'PY-0028-2022', '09-05-2022', '484', '', '', '', '41', '1148558', '1', '1', 'true', 'COC ETO 900640, SApt 98238, Cosco 149680', NULL, NULL, NULL, NULL, '2022-05-23', '10:55:25 AM', '5', '2022-05-23', '10:56:56 AM', '5'),
(29, '189', '449', '450', '450', 'PY-0029-2022', '09-05-2022', '484', '', '', '', '41', '175000', '1', '1', 'true', 'Cosco', NULL, NULL, NULL, NULL, '2022-05-23', '10:55:53 AM', '5', '2022-05-23', '10:57:25 AM', '5'),
(30, '190', '451', '452', '452', 'PY-0030-2022', '09-05-2022', '120', '', '', '', '1', '50000', '1', '1', 'true', 'Against Cheque', NULL, NULL, NULL, NULL, '2022-05-23', '10:56:20 AM', '5', '2022-05-23', '10:57:34 AM', '5'),
(31, '191', '453', '454', '454', 'PY-0031-2022', '09-05-2022', '167', '', NULL, NULL, '1', '10000', '1', '1', 'true', 'A/C NT', NULL, NULL, NULL, NULL, '2022-05-23', '10:58:07 AM', '5', NULL, NULL, NULL),
(32, '192', '455', '456', '456', 'PY-0032-2022', '09-05-2022', '64', '', NULL, NULL, '1', '1134000', '1', '1', 'true', 'Dollar Purchase 6000 @ 189 Dubai Tour', NULL, NULL, NULL, NULL, '2022-05-23', '10:59:04 AM', '5', NULL, NULL, NULL),
(33, '193', '457', '458', '458', 'PY-0033-2022', '09-05-2022', '491', '', NULL, NULL, '1', '5500', '1', '1', 'true', 'Sealink', NULL, NULL, NULL, NULL, '2022-05-23', '10:59:32 AM', '5', NULL, NULL, NULL),
(34, '194', '459', '460', '460', 'PY-0034-2022', '09-05-2022', '492', '', NULL, NULL, '1', '5500', '1', '1', 'true', 'Sealink', NULL, NULL, NULL, NULL, '2022-05-23', '11:00:00 AM', '5', NULL, NULL, NULL),
(35, '195', '461', '462', '462', 'PY-0035-2022', '09-05-2022', '455', '', NULL, NULL, '1', '3000', '1', '1', 'true', 'Sealink', NULL, NULL, NULL, NULL, '2022-05-23', '11:01:26 AM', '5', NULL, NULL, NULL),
(36, '196', '463', '464', '464', 'PY-0036-2022', '09-05-2022', '76', '', NULL, NULL, '1', '45050', '1', '1', 'true', 'A/C Plot 35 Meter cable 4 Core 10MN', NULL, NULL, NULL, NULL, '2022-05-23', '11:03:23 AM', '5', NULL, NULL, NULL),
(37, '197', '465', '466', '466', 'PY-0037-2022', '10-05-2022', '458', '', NULL, NULL, '41', '1196663', '1', '1', 'true', 'COC ETO 948745, Sapt 98238, Cosco 149680', NULL, NULL, NULL, NULL, '2022-05-23', '11:04:43 AM', '5', NULL, NULL, NULL),
(38, '198', '467', '468', '468', 'PY-0038-2022', '10-05-2022', '458', '', NULL, NULL, '41', '175000', '1', '1', 'true', 'Cosco Shipping', NULL, NULL, NULL, NULL, '2022-05-23', '11:05:16 AM', '5', NULL, NULL, NULL),
(39, '199', '469', '470', '470', 'PY-0039-2022', '10-05-2022', '92', '', NULL, NULL, '41', '22000', '1', '1', 'true', 'Salary Paid April - 22 ', NULL, NULL, NULL, NULL, '2022-05-23', '11:05:53 AM', '5', NULL, NULL, NULL),
(40, '200', '471', '472', '472', 'PY-0040-2022', '10-05-2022', '246', '', NULL, NULL, '1', '7000', '1', '1', 'true', 'Monthly ', NULL, NULL, NULL, NULL, '2022-05-23', '11:06:37 AM', '5', NULL, NULL, NULL),
(41, '201', '473', '474', '474', 'PY-0041-2022', '10-05-2022', '484', '', NULL, NULL, '1', '9000', '1', '1', 'true', 'Sealink', NULL, NULL, NULL, NULL, '2022-05-23', '11:06:56 AM', '5', NULL, NULL, NULL),
(42, '202', '475', '476', '476', 'PY-0042-2022', '10-05-2022', '354', '', NULL, NULL, '1', '2300000', '1', '1', 'true', 'Paid Cash', NULL, NULL, NULL, NULL, '2022-05-23', '11:07:39 AM', '5', NULL, NULL, NULL),
(43, '203', '477', '478', '478', 'PY-0043-2022', '11-05-2022', '76', '', NULL, NULL, '1', '100000', '1', '1', 'true', 'Zeeshan Hajj Application / Meezan', NULL, NULL, NULL, NULL, '2022-05-23', '11:08:56 AM', '5', NULL, NULL, NULL),
(44, '204', '479', '480', '480', 'PY-0044-2022', '11-05-2022', '98', '', NULL, NULL, '1', '46000', '1', '1', 'true', 'Hina Haroon 31000 , Shahnaz Bano 15000', NULL, NULL, NULL, NULL, '2022-05-23', '11:09:37 AM', '5', NULL, NULL, NULL),
(45, '205', '481', '482', '482', 'PY-0045-2022', '11-05-2022', '491', '', NULL, NULL, '1', '8000', '1', '1', 'true', 'Sealink', NULL, NULL, NULL, NULL, '2022-05-23', '11:09:59 AM', '5', NULL, NULL, NULL),
(46, '206', '483', '484', '484', 'PY-0046-2022', '11-05-2022', '458', '', NULL, NULL, '1', '25000', '1', '1', 'true', 'sealink', NULL, NULL, NULL, NULL, '2022-05-23', '11:10:24 AM', '5', NULL, NULL, NULL),
(47, '207', '485', '486', '486', 'PY-0047-2022', '11-05-2022', '64', '', NULL, NULL, '55', '300000', '1', '1', 'true', 'Bank Al Falah Credit Card ', NULL, NULL, NULL, NULL, '2022-05-23', '11:11:01 AM', '5', NULL, NULL, NULL),
(48, '208', '487', '488', '488', 'PY-0048-2022', '12-05-2022', '98', '', NULL, NULL, '1', '59000', '1', '1', 'true', 'Amin Ranchorline', NULL, NULL, NULL, NULL, '2022-05-23', '11:11:29 AM', '5', NULL, NULL, NULL),
(49, '209', '489', '490', '490', 'PY-0049-2022', '13-05-2022', '98', '', NULL, NULL, '1', '50000', '1', '1', 'true', 'Paid Cash', NULL, NULL, NULL, NULL, '2022-05-23', '11:12:03 AM', '5', NULL, NULL, NULL),
(50, '210', '491', '492', '492', 'PY-0050-2022', '13-05-2022', '354', '', NULL, NULL, '1', '2200000', '1', '1', 'true', 'Paid Cash ', NULL, NULL, NULL, NULL, '2022-05-23', '11:12:47 AM', '5', NULL, NULL, NULL),
(51, '211', '493', '494', '494', 'PY-0051-2022', '13-05-2022', '78', '', NULL, NULL, '1', '6100', '1', '1', 'true', '7th M/C Installement 110', NULL, NULL, NULL, NULL, '2022-05-23', '11:13:29 AM', '5', NULL, NULL, NULL),
(52, '212', '495', '496', '496', 'PY-0052-2022', '13-05-2022', '172', '', NULL, NULL, '61', '5900', '1', '1', 'true', '21Th M/C Installement 110', NULL, NULL, NULL, NULL, '2022-05-23', '11:14:20 AM', '5', NULL, NULL, NULL),
(53, '213', '497', '498', '498', 'PY-0053-2022', '14-05-2022', '374', '', NULL, NULL, '1', '12550', '1', '1', 'true', 'Paid Cash', NULL, NULL, NULL, NULL, '2022-05-23', '11:14:55 AM', '5', NULL, NULL, NULL),
(54, '214', '499', '500', '500', 'PY-0054-2022', '14-05-2022', '324', '', NULL, NULL, '1', '9433', '1', '1', 'true', 'Paid Cash', NULL, NULL, NULL, NULL, '2022-05-23', '11:15:24 AM', '5', NULL, NULL, NULL),
(55, '215', '501', '502', '502', 'PY-0055-2022', '16-05-2022', '64', '', NULL, NULL, '41', '9700', '1', '1', 'true', 'Standard Chartered Credit Card ', NULL, NULL, NULL, NULL, '2022-05-23', '11:16:22 AM', '5', NULL, NULL, NULL),
(56, '216', '503', '504', '504', 'PY-0056-2022', '16-05-2022', '64', '', NULL, NULL, '41', '4100', '1', '1', 'true', 'Hbl Credit Card ', NULL, NULL, NULL, NULL, '2022-05-23', '11:17:01 AM', '5', NULL, NULL, NULL),
(57, '217', '505', '506', '506', 'PY-0057-2022', '17-05-2022', '98', '', NULL, NULL, '1', '50000', '1', '1', 'true', 'Hina Haroon', NULL, NULL, NULL, NULL, '2022-05-23', '11:17:31 AM', '5', NULL, NULL, NULL),
(58, '218', '507', '508', '508', 'PY-0058-2022', '18-05-2022', '90', '', NULL, NULL, '1', '2310', '1', '1', 'true', 'Paid Cash', NULL, NULL, NULL, NULL, '2022-05-23', '11:17:58 AM', '5', NULL, NULL, NULL),
(59, '219', '511', '512', '512', 'PY-0059-2022', '19-05-2022', '454', '', '', '', '1', '86720', '1', '1', 'true', '2710K Packing + PP Bags Lot # ', NULL, NULL, NULL, NULL, '2022-05-23', '11:18:42 AM', '5', '2022-05-23', '11:19:06 AM', '5'),
(60, '220', '513', '514', '514', 'PY-0060-2022', '19-05-2022', '414', '', NULL, NULL, '1', '91950', '1', '1', 'true', 'Paid Cash', NULL, NULL, NULL, NULL, '2022-05-23', '11:20:06 AM', '5', NULL, NULL, NULL),
(61, '221', '515', '516', '516', 'PY-0061-2022', '19-05-2022', '64', '', NULL, NULL, '59', '25000', '1', '1', 'true', 'Bank Alfalah Credit Card ', NULL, NULL, NULL, NULL, '2022-05-23', '11:20:45 AM', '5', NULL, NULL, NULL),
(62, '222', '517', '518', '518', 'PY-0062-2022', '19-05-2022', '64', '', NULL, NULL, '41', '406000', '1', '1', 'true', 'Bank Alfalah Credit Card ', NULL, NULL, NULL, NULL, '2022-05-23', '11:21:31 AM', '5', NULL, NULL, NULL),
(63, '223', '519', '520', '520', 'PY-0063-2022', '19-05-2022', '264', '', NULL, NULL, '1', '8160', '1', '1', 'true', 'Cash Paid', NULL, NULL, NULL, NULL, '2022-05-23', '11:22:00 AM', '5', NULL, NULL, NULL),
(64, '224', '521', '522', '522', 'PY-0064-2022', '19-05-2022', '64', '', NULL, NULL, '1', '6310', '1', '1', 'true', 'Zeeshan Mobile 3000, Water 210 Sp Moblie 2000, Power Pluck 1100', NULL, NULL, NULL, NULL, '2022-05-23', '11:23:04 AM', '5', NULL, NULL, NULL),
(65, '225', '523', '524', '524', 'PY-0065-2022', '19-05-2022', '64', '', NULL, NULL, '1', '2570', '1', '1', 'true', 'FIR Car 1000, Taufiq Cell 120, Staionary 750, Washroom 700', NULL, NULL, NULL, NULL, '2022-05-23', '11:24:06 AM', '5', NULL, NULL, NULL),
(66, '226', '525', '526', '526', 'PY-0066-2022', '20-05-2022', '2', '', NULL, NULL, '1', '360', '1', '1', 'true', 'Leapords ', NULL, NULL, NULL, NULL, '2022-05-23', '11:24:32 AM', '5', NULL, NULL, NULL),
(67, '227', '527', '528', '528', 'PY-0067-2022', '20-05-2022', '212', '', NULL, NULL, '1', '42941', '1', '1', 'true', 'Brokery Paid ', NULL, NULL, NULL, NULL, '2022-05-23', '11:25:15 AM', '5', NULL, NULL, NULL),
(68, '228', '529', '530', '530', 'PY-0068-2022', '20-05-2022', '486', '', NULL, NULL, '1', '20000', '1', '1', 'true', 'Paid Cash', NULL, NULL, NULL, NULL, '2022-05-23', '11:25:52 AM', '5', NULL, NULL, NULL),
(69, '243', '561', '562', '562', 'PY-0069-2022', '21-05-2022', '353', '', NULL, NULL, '1', '9549', '1', '1', 'true', 'Paid Cash', NULL, NULL, NULL, NULL, '2022-05-24', '10:33:34 AM', '5', NULL, NULL, NULL),
(70, '244', '563', '564', '564', 'PY-0070-2022', '21-05-2022', '92', '', NULL, NULL, '1', '35000', '1', '1', 'true', 'Paid Cash', NULL, NULL, NULL, NULL, '2022-05-24', '10:34:02 AM', '5', NULL, NULL, NULL),
(71, '245', '565', '566', '566', 'PY-0071-2022', '23-05-2022', '87', '', NULL, NULL, '1', '5000', '1', '1', 'true', 'Paid Cash', NULL, NULL, NULL, NULL, '2022-05-24', '10:34:24 AM', '5', NULL, NULL, NULL),
(72, '246', '567', '568', '568', 'PY-0072-2022', '23-05-2022', '78', '', NULL, NULL, '1', '360000', '1', '1', 'true', 'Against Cheques', NULL, NULL, NULL, NULL, '2022-05-24', '10:34:59 AM', '5', NULL, NULL, NULL),
(73, '260', '601', '602', '602', 'PY-0073-2022', '23-05-2022', '76', '', NULL, NULL, '1', '10000', '1', '1', 'true', 'Z/A Saleem Moulana , Samso masi', NULL, NULL, NULL, NULL, '2022-05-25', '10:33:03 AM', '5', NULL, NULL, NULL),
(74, '261', '603', '604', '604', 'PY-0074-2022', '24-05-2022', '497', '', NULL, NULL, '41', '2560555', '1', '1', 'true', 'COC ETO 603555, RAP Tr 12000, Alhamd 194500', NULL, NULL, NULL, NULL, '2022-05-25', '10:37:39 AM', '5', NULL, NULL, NULL),
(75, '262', '605', '606', '606', 'PY-0075-2022', '24-05-2022', '497', '', NULL, NULL, '41', '377662', '1', '1', 'true', 'Maersk', NULL, NULL, NULL, NULL, '2022-05-25', '10:38:08 AM', '5', NULL, NULL, NULL),
(76, '263', '607', '608', '608', 'PY-0076-2022', '24-05-2022', '497', '', NULL, NULL, '41', '8006995', '1', '1', 'true', 'Maersk 1500000+6506995', NULL, NULL, NULL, NULL, '2022-05-25', '10:38:53 AM', '5', NULL, NULL, NULL),
(77, '264', '609', '610', '610', 'PY-0077-2022', '24-05-2022', '497', '', NULL, NULL, '1', '59500', '1', '1', 'true', 'Stamp Duty', NULL, NULL, NULL, NULL, '2022-05-25', '10:41:41 AM', '5', NULL, NULL, NULL),
(78, '265', '611', '612', '612', 'PY-0078-2022', '24-05-2022', '432', '', NULL, NULL, '1', '3000', '1', '1', 'true', 'Godown Rent ', NULL, NULL, NULL, NULL, '2022-05-25', '10:42:16 AM', '5', NULL, NULL, NULL),
(79, '266', '613', '614', '614', 'PY-0079-2022', '24-05-2022', '64', '', NULL, NULL, '1', '11880', '1', '1', 'true', 'Internet Device 5000, CD Antivirus 3000, Staitionory 3880', NULL, NULL, NULL, NULL, '2022-05-25', '10:43:33 AM', '5', NULL, NULL, NULL),
(80, '292', '665', '666', '666', 'PY-0080-2022', '25-05-2022', '98', '', NULL, NULL, '1', '50000', '1', '1', 'true', 'Hina Haroon', NULL, NULL, NULL, NULL, '2022-05-26', '10:26:45 AM', '5', NULL, NULL, NULL),
(81, '293', '667', '668', '668', 'PY-0081-2022', '25-05-2022', '497', '', NULL, NULL, '1', '205880', '1', '1', 'true', 'Maersk (Paid to Sealink)', NULL, NULL, NULL, NULL, '2022-05-26', '10:29:00 AM', '5', NULL, NULL, NULL),
(82, '294', '669', '670', '670', 'PY-0082-2022', '25-05-2022', '391', '', NULL, NULL, '1', '23000', '1', '1', 'true', 'Paid Cash', NULL, NULL, NULL, NULL, '2022-05-26', '10:29:40 AM', '5', NULL, NULL, NULL),
(83, '323', '745', '746', '746', 'PY-0083-2022', '25-05-2022', '502', '', '', '', '59', '1241119', '1', '1', 'true', 'COC ETO 436924, PICT 655795, Green Pak 148400', NULL, NULL, NULL, NULL, '2022-05-28', '10:28:07 AM', '5', '2022-05-28', '10:30:51 AM', '5'),
(84, '324', '743', '744', '744', 'PY-0084-2022', '25-05-2022', '502', '', NULL, NULL, '59', '2493200', '1', '1', 'true', 'Green Pak 200000, Green Pak 2293200', NULL, NULL, NULL, NULL, '2022-05-28', '10:30:18 AM', '5', NULL, NULL, NULL),
(85, '377', '991', '992', '992', 'PY-0085-2022', '30-06-2022', '34', '11', '39', NULL, '43', '12000', '1', '0', '', ' fasdf', NULL, NULL, NULL, NULL, '2022-06-30', '05:41:36 PM', '1', NULL, NULL, NULL);

-- --------------------------------------------------------

--
-- Table structure for table `bi_voucher_re`
--

CREATE TABLE `bi_voucher_re` (
  `id` int(11) NOT NULL,
  `gj_ref_id` text DEFAULT NULL,
  `gj_entry_all_debit_ref_ids` text DEFAULT NULL,
  `gj_entry_all_credit_ref_ids` text DEFAULT NULL,
  `gj_entry_desc_ref_id` text DEFAULT NULL,
  `tr_code` text DEFAULT NULL,
  `rep_code` text DEFAULT NULL,
  `re_date` text DEFAULT NULL,
  `amount` text DEFAULT NULL,
  `received_from_ref_id` text DEFAULT NULL,
  `received_in_ref_id` text DEFAULT NULL,
  `received_against` text DEFAULT NULL,
  `received_against_json` text DEFAULT NULL,
  `received_against_so_im_number` text DEFAULT NULL,
  `received_against_amount` text DEFAULT NULL,
  `pay_against` text DEFAULT NULL,
  `pay_against_json` text DEFAULT NULL,
  `pay_against_po_im_number` text DEFAULT NULL,
  `pay_against_amount` text DEFAULT NULL,
  `company_ref_id` text DEFAULT NULL,
  `branch_ref_id` text DEFAULT NULL,
  `so_company_ref_id` text DEFAULT NULL,
  `so_branch_ref_id` text DEFAULT NULL,
  `po_company_ref_id` text DEFAULT NULL,
  `po_branch_ref_id` text DEFAULT NULL,
  `is_default_company` text DEFAULT NULL,
  `remarks` text DEFAULT NULL,
  `status` text DEFAULT NULL,
  `inserted_date` text DEFAULT NULL,
  `inserted_time` text DEFAULT NULL,
  `inserted_by` text DEFAULT NULL,
  `updated_date` text DEFAULT NULL,
  `updated_time` text DEFAULT NULL,
  `updated_by` text DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

--
-- Dumping data for table `bi_voucher_re`
--

INSERT INTO `bi_voucher_re` (`id`, `gj_ref_id`, `gj_entry_all_debit_ref_ids`, `gj_entry_all_credit_ref_ids`, `gj_entry_desc_ref_id`, `tr_code`, `rep_code`, `re_date`, `amount`, `received_from_ref_id`, `received_in_ref_id`, `received_against`, `received_against_json`, `received_against_so_im_number`, `received_against_amount`, `pay_against`, `pay_against_json`, `pay_against_po_im_number`, `pay_against_amount`, `company_ref_id`, `branch_ref_id`, `so_company_ref_id`, `so_branch_ref_id`, `po_company_ref_id`, `po_branch_ref_id`, `is_default_company`, `remarks`, `status`, `inserted_date`, `inserted_time`, `inserted_by`, `updated_date`, `updated_time`, `updated_by`) VALUES
(1, '6', '19', '20', '20', 'RE-0001-2022', '', '06-05-2022', '27000000', '361', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '900000*30', NULL, '2022-05-21', '10:12:41 AM', '5', '2022-05-21', '10:14:56 AM', '5'),
(2, '7', '17', '18', '18', 'RE-0002-2022', '', '06-05-2022', '1600000', '361', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '800000*2', NULL, '2022-05-21', '10:13:56 AM', '5', NULL, NULL, NULL),
(3, '8', '21', '22', '22', 'RE-0003-2022', '', '06-05-2022', '1300000', '361', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '700000+600000', NULL, '2022-05-21', '10:15:48 AM', '5', NULL, NULL, NULL),
(4, '9', '23', '24', '24', 'RE-0004-2022', '', '06-05-2022', '3000000', '425', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '1000000*3', NULL, '2022-05-21', '10:16:55 AM', '5', NULL, NULL, NULL),
(5, '12', '31', '32', '32', 'RE-0005-2022', '', '06-05-2022', '100000', '216', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:21:30 AM', '5', NULL, NULL, NULL),
(6, '13', '33', '34', '34', 'RE-0006-2022', '', '06-05-2022', '2050000', '108', '46', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:21:55 AM', '5', NULL, NULL, NULL),
(7, '14', '35', '36', '36', 'RE-0007-2022', '', '06-05-2022', '355000', '108', '45', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:22:16 AM', '5', NULL, NULL, NULL),
(8, '17', '43', '44', '44', 'RE-0008-2022', '', '07-05-2022', '316691', '38', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '64800+251891', NULL, '2022-05-21', '10:23:04 AM', '5', NULL, NULL, NULL),
(9, '18', '45', '46', '46', 'RE-0009-2022', '', '07-05-2022', '55000', '38', '385', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:23:42 AM', '5', NULL, NULL, NULL),
(10, '19', '47', '48', '48', 'RE-0010-2022', '', '07-05-2022', '3799340', '102', '385', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '1659340+2140000', NULL, '2022-05-21', '10:24:26 AM', '5', NULL, NULL, NULL),
(11, '20', '49', '50', '50', 'RE-0011-2022', '', '07-05-2022', '70875', '417', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:24:50 AM', '5', NULL, NULL, NULL),
(12, '21', '51', '52', '52', 'RE-0012-2022', '', '09-05-2022', '27170000', '102', '385', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '1000000+1000000+4100000+3070000', NULL, '2022-05-21', '10:25:47 AM', '5', NULL, NULL, NULL),
(13, '22', '53', '54', '54', 'RE-0013-2022', '', '09-05-2022', '278000', '38', '385', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '150000*128000', NULL, '2022-05-21', '10:26:19 AM', '5', NULL, NULL, NULL),
(14, '23', '55', '56', '56', 'RE-0014-2022', '', '09-05-2022', '1406720', '353', '385', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:27:33 AM', '5', NULL, NULL, NULL),
(15, '24', '57', '58', '58', 'RE-0015-2022', '', '09-05-2022', '100000', '357', '385', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:28:07 AM', '5', NULL, NULL, NULL),
(16, '25', '597', '598', '598', 'RE-0016-2022', '', '09-05-2022', '209939', '38', '385', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '177939+32000', NULL, '2022-05-21', '10:28:29 AM', '5', '2022-05-25', '10:28:42 AM', '5'),
(17, '26', '61', '62', '62', 'RE-0017-2022', '', '09-05-2022', '1500000', '425', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:29:07 AM', '5', NULL, NULL, NULL),
(18, '27', '63', '64', '64', 'RE-0018-2022', '', '09-05-2022', '1100000', '108', '46', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:29:34 AM', '5', NULL, NULL, NULL),
(19, '28', '65', '66', '66', 'RE-0019-2022', '', '09-05-2022', '900000', '108', '45', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:29:54 AM', '5', NULL, NULL, NULL),
(20, '29', '67', '68', '68', 'RE-0020-2022', '', '09-05-2022', '3369702', '404', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '995000+950000+618600+806102', NULL, '2022-05-21', '10:30:48 AM', '5', NULL, NULL, NULL),
(21, '30', '69', '70', '70', 'RE-0021-2022', '', '09-05-2022', '300000', '404', '43', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:31:10 AM', '5', NULL, NULL, NULL),
(22, '31', '71', '72', '72', 'RE-0022-2022', '', '09-05-2022', '710900', '401', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:31:33 AM', '5', NULL, NULL, NULL),
(23, '32', '73', '74', '74', 'RE-0023-2022', '', '09-05-2022', '200000', '216', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:31:57 AM', '5', NULL, NULL, NULL),
(24, '33', '75', '76', '76', 'RE-0024-2022', '', '09-05-2022', '104000', '207', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:32:22 AM', '5', NULL, NULL, NULL),
(25, '34', '77', '78', '78', 'RE-0025-2022', '', '09-05-2022', '300000', '402', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:32:39 AM', '5', NULL, NULL, NULL),
(26, '35', '79', '80', '80', 'RE-0026-2022', '', '09-05-2022', '100000', '392', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:32:59 AM', '5', NULL, NULL, NULL),
(27, '36', '81', '82', '82', 'RE-0027-2022', '', '09-05-2022', '3328', '414', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:33:15 AM', '5', NULL, NULL, NULL),
(28, '37', '83', '84', '84', 'RE-0028-2022', '', '09-05-2022', '74913', '403', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:36:35 AM', '5', NULL, NULL, NULL),
(29, '38', '85', '86', '86', 'RE-0029-2022', '', '09-05-2022', '50000', '355', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:36:53 AM', '5', NULL, NULL, NULL),
(30, '39', '87', '88', '88', 'RE-0030-2022', '', '09-05-2022', '6000', '356', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:37:24 AM', '5', NULL, NULL, NULL),
(31, '40', '89', '90', '90', 'RE-0031-2022', '', '09-05-2022', '2000', '356', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:38:32 AM', '5', NULL, NULL, NULL),
(32, '41', '91', '92', '92', 'RE-0032-2022', '', '09-05-2022', '17500', '127', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Jan-22 3500, Feb-22 14000, Flat # 703', NULL, '2022-05-21', '10:39:48 AM', '5', NULL, NULL, NULL),
(33, '42', '93', '94', '94', 'RE-0033-2022', '', '10-05-2022', '4000000', '101', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '2000000+2000000', NULL, '2022-05-21', '10:40:31 AM', '5', NULL, NULL, NULL),
(34, '44', '97', '98', '98', 'RE-0034-2022', '', '10-05-2022', '700000', '387', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:45:45 AM', '5', NULL, NULL, NULL),
(35, '45', '99', '100', '100', 'RE-0035-2022', '', '10-05-2022', '2134000', '387', '40', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '734000+800000+600000', NULL, '2022-05-21', '10:46:49 AM', '5', NULL, NULL, NULL),
(36, '46', '101', '102', '102', 'RE-0036-2022', '', '10-05-2022', '340000', '124', '40', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:47:25 AM', '5', NULL, NULL, NULL),
(37, '47', '103', '104', '104', 'RE-0037-2022', '', '10-05-2022', '86100', '38', '40', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:48:20 AM', '5', NULL, NULL, NULL),
(38, '48', '105', '106', '106', 'RE-0038-2022', '', '10-05-2022', '100000', '38', '45', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:48:46 AM', '5', NULL, NULL, NULL),
(39, '51', '113', '114', '114', 'RE-0039-2022', '', '10-05-2022', '640000', '278', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '190000+450000 Rec Tasnum Jodia', NULL, '2022-05-21', '10:49:45 AM', '5', NULL, NULL, NULL),
(40, '52', '115', '116', '116', 'RE-0040-2022', '', '10-05-2022', '354000', '78', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:50:16 AM', '5', NULL, NULL, NULL),
(41, '53', '117', '118', '118', 'RE-0041-2022', '', '10-05-2022', '250000', '340', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:50:40 AM', '5', NULL, NULL, NULL),
(42, '54', '119', '120', '120', 'RE-0042-2022', '', '10-05-2022', '182400', '450', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:51:17 AM', '5', NULL, NULL, NULL),
(43, '55', '121', '122', '122', 'RE-0043-2022', '', '10-05-2022', '1000000', '425', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:51:43 AM', '5', NULL, NULL, NULL),
(44, '56', '123', '124', '124', 'RE-0044-2022', '', '10-05-2022', '500000', '353', '43', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:52:11 AM', '5', NULL, NULL, NULL),
(45, '57', '125', '126', '126', 'RE-0045-2022', '', '11-05-2022', '700000', '391', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:52:39 AM', '5', NULL, NULL, NULL),
(46, '58', '127', '128', '128', 'RE-0046-2022', '', '11-05-2022', '1800000', '391', '43', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '950000*2', NULL, '2022-05-21', '10:53:17 AM', '5', NULL, NULL, NULL),
(47, '59', '129', '130', '130', 'RE-0047-2022', '', '11-05-2022', '76900', '392', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:53:46 AM', '5', NULL, NULL, NULL),
(48, '60', '131', '132', '132', 'RE-0048-2022', '', '11-05-2022', '123900', '357', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:54:23 AM', '5', NULL, NULL, NULL),
(49, '61', '133', '134', '134', 'RE-0049-2022', '', '11-05-2022', '225000', '428', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'A/C Hm Paracha', NULL, '2022-05-21', '10:54:57 AM', '5', NULL, NULL, NULL),
(50, '62', '135', '136', '136', 'RE-0050-2022', '', '11-05-2022', '500000', '41', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Cash Draw', NULL, '2022-05-21', '10:55:38 AM', '5', NULL, NULL, NULL),
(51, '65', '143', '144', '144', 'RE-0051-2022', '', '11-05-2022', '500000', '59', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Cash Draw', NULL, '2022-05-21', '10:56:11 AM', '5', NULL, NULL, NULL),
(52, '66', '145', '146', '146', 'RE-0052-2022', '', '11-05-2022', '517000', '278', '58', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '299500+217000', NULL, '2022-05-21', '10:57:02 AM', '5', NULL, NULL, NULL),
(53, '67', '147', '148', '148', 'RE-0053-2022', '', '11-05-2022', '1000000', '404', '40', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:57:44 AM', '5', NULL, NULL, NULL),
(54, '68', '149', '150', '150', 'RE-0054-2022', '', '11-05-2022', '500000', '404', '385', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '10:58:16 AM', '5', NULL, NULL, NULL),
(55, '69', '599', '600', '600', 'RE-0055-2022', '', '11-05-2022', '1450000', '404', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '990000+21000+250000', NULL, '2022-05-21', '10:59:04 AM', '5', '2022-05-25', '10:31:17 AM', '5'),
(56, '70', '153', '154', '154', 'RE-0056-2022', 'REP-0056-2022', '11-05-2022', '500000', '404', '428', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Hawala', NULL, '2022-05-21', '10:59:40 AM', '5', NULL, NULL, NULL),
(57, '71', '155', '156', '156', 'RE-0057-2022', '', '12-05-2022', '2060400', '101', '55', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:02:52 AM', '5', NULL, NULL, NULL),
(58, '72', '347', '348', '348', 'RE-0058-2022', '', '12-05-2022', '2500000', '34', '41', '', '{\"so_im_number\":{\"1\":\"1\"},\"amount_re\":{\"1\":2500000}}', '1', '2500000', '', NULL, NULL, NULL, '1', '1', '2', '0', NULL, NULL, 'true', '', NULL, '2022-05-21', '11:05:14 AM', '5', '2022-05-23', '10:12:47 AM', '5'),
(59, '73', '345', '346', '346', 'RE-0059-2022', '', '10-05-2022', '1380000', '34', '40', '', '{\"so_im_number\":{\"1\":\"1\"},\"amount_re\":{\"1\":1380000}}', '1', '1380000', '', NULL, NULL, NULL, '1', '1', '2', '0', NULL, NULL, 'true', '', NULL, '2022-05-21', '11:06:07 AM', '5', '2022-05-23', '10:12:23 AM', '5'),
(60, '74', '343', '344', '344', 'RE-0060-2022', '', '10-05-2022', '88975', '34', '41', '', '{\"so_im_number\":{\"1\":\"1\"},\"amount_re\":{\"1\":88975}}', '1', '88975', '', NULL, NULL, NULL, '1', '1', '2', '0', NULL, NULL, 'true', '', NULL, '2022-05-21', '11:06:34 AM', '5', '2022-05-23', '10:12:04 AM', '5'),
(61, '75', '341', '342', '342', 'RE-0061-2022', '', '12-05-2022', '2000000', '34', '43', '', '{\"so_im_number\":{\"1\":\"1\"},\"amount_re\":{\"1\":2000000}}', '1', '2000000', '', NULL, NULL, NULL, '1', '1', '2', '0', NULL, NULL, 'true', '', NULL, '2022-05-21', '11:07:45 AM', '5', '2022-05-23', '10:11:50 AM', '5'),
(62, '76', '165', '166', '166', 'RE-0062-2022', '', '12-05-2022', '50000', '120', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:08:14 AM', '5', NULL, NULL, NULL),
(63, '77', '167', '168', '168', 'RE-0063-2022', '', '12-05-2022', '1500000', '425', '43', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '800000+700000', NULL, '2022-05-21', '11:08:56 AM', '5', NULL, NULL, NULL),
(64, '78', '169', '170', '170', 'RE-0064-2022', '', '12-05-2022', '207770', '402', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:09:18 AM', '5', NULL, NULL, NULL),
(65, '79', '171', '172', '172', 'RE-0065-2022', '', '12-05-2022', '359500', '38', '40', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:09:39 AM', '5', NULL, NULL, NULL),
(66, '80', '173', '174', '174', 'RE-0066-2022', '', '12-05-2022', '1500000', '387', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:10:04 AM', '5', NULL, NULL, NULL),
(67, '81', '175', '176', '176', 'RE-0067-2022', '', '12-05-2022', '270000', '34', '43', '38', '{\"so_im_number\":{\"1\":\"1\"},\"amount_re\":{\"1\":270000}}', '1', '270000', '', NULL, NULL, NULL, NULL, NULL, '2', '0', NULL, NULL, '', '', NULL, '2022-05-21', '11:10:47 AM', '5', NULL, NULL, NULL),
(68, '82', '177', '178', '178', 'RE-0068-2022', '', '12-05-2022', '20000', '76', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Rent poona Wala 802 May-22', NULL, '2022-05-21', '11:11:34 AM', '5', NULL, NULL, NULL),
(69, '83', '179', '180', '180', 'RE-0069-2022', '', '12-05-2022', '10900', '340', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:11:51 AM', '5', NULL, NULL, NULL),
(70, '84', '181', '182', '182', 'RE-0070-2022', '', '13-05-2022', '106446', '98', '61', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Remmittance $ 565', NULL, '2022-05-21', '11:12:24 AM', '5', NULL, NULL, NULL),
(71, '85', '183', '184', '184', 'RE-0071-2022', '', '13-05-2022', '500000', '397', '58', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:12:55 AM', '5', NULL, NULL, NULL),
(72, '87', '187', '188', '188', 'RE-0072-2022', '', '13-05-2022', '1000000', '397', '59', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:14:01 AM', '5', NULL, NULL, NULL),
(73, '88', '339', '340', '340', 'RE-0073-2022', '', '13-05-2022', '500000', '34', '41', '', '{\"so_im_number\":{\"1\":\"1\"},\"amount_re\":{\"1\":500000}}', '1', '500000', '', NULL, NULL, NULL, '1', '1', '2', '0', NULL, NULL, 'true', '', NULL, '2022-05-21', '11:14:31 AM', '5', '2022-05-23', '10:11:24 AM', '5'),
(74, '89', '191', '192', '192', 'RE-0074-2022', '', '13-05-2022', '10000', '356', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:14:56 AM', '5', NULL, NULL, NULL),
(75, '90', '193', '194', '194', 'RE-0075-2022', '', '13-05-2022', '3900', '181', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:15:19 AM', '5', NULL, NULL, NULL),
(76, '91', '195', '196', '196', 'RE-0076-2022', '', '13-05-2022', '207870', '402', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:15:44 AM', '5', NULL, NULL, NULL),
(77, '92', '197', '198', '198', 'RE-0077-2022', '', '13-05-2022', '1000000', '101', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:16:10 AM', '5', NULL, NULL, NULL),
(78, '93', '199', '200', '200', 'RE-0078-2022', 'REP-0078-2022', '13-05-2022', '257344', '399', '353', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Hawala', NULL, '2022-05-21', '11:16:45 AM', '5', NULL, NULL, NULL),
(79, '96', '207', '208', '208', 'RE-0079-2022', '', '13-05-2022', '100000', '38', '43', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Dated 06-05-22', NULL, '2022-05-21', '11:17:24 AM', '5', NULL, NULL, NULL),
(80, '97', '209', '210', '210', 'RE-0080-2022', '', '13-05-2022', '170000', '486', '385', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:21:06 AM', '5', NULL, NULL, NULL),
(81, '98', '211', '212', '212', 'RE-0081-2022', '', '13-05-2022', '100000', '278', '58', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:21:32 AM', '5', NULL, NULL, NULL),
(82, '99', '213', '214', '214', 'RE-0082-2022', '', '13-05-2022', '50000', '381', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:22:02 AM', '5', NULL, NULL, NULL),
(83, '100', '215', '216', '216', 'RE-0083-2022', '', '16-05-2022', '2000000', '141', '385', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '1800000+200000', NULL, '2022-05-21', '11:22:49 AM', '5', NULL, NULL, NULL),
(84, '101', '217', '218', '218', 'RE-0084-2022', 'REP-0084-2022', '16-05-2022', '701380', '391', '242', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Mushtaq Essani / HBL', NULL, '2022-05-21', '11:23:32 AM', '5', NULL, NULL, NULL),
(85, '102', '219', '220', '220', 'RE-0085-2022', '', '16-05-2022', '1250000', '387', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '1000000+250000', NULL, '2022-05-21', '11:24:25 AM', '5', NULL, NULL, NULL),
(86, '103', '337', '338', '338', 'RE-0086-2022', '', '16-05-2022', '1850000', '34', '40', '', '{\"so_im_number\":{\"1\":\"1\"},\"amount_re\":{\"1\":1850000}}', '1', '1850000', '', NULL, NULL, NULL, '1', '1', '2', '0', NULL, NULL, 'true', '7500000+600000+50000', NULL, '2022-05-21', '11:25:33 AM', '5', '2022-05-23', '10:11:04 AM', '5'),
(87, '104', '335', '336', '336', 'RE-0087-2022', '', '16-05-2022', '1500000', '34', '41', '', '{\"so_im_number\":{\"1\":\"1\"},\"amount_re\":{\"1\":1500000}}', '1', '1500000', '', NULL, NULL, NULL, '1', '1', '2', '0', NULL, NULL, 'true', '1300000+200000', NULL, '2022-05-21', '11:26:26 AM', '5', '2022-05-23', '10:10:48 AM', '5'),
(88, '105', '319', '320', '320', 'RE-0088-2022', '', '16-05-2022', '408450', '34', '41', '', '{\"so_im_number\":{\"1\":\"1\"},\"amount_re\":{\"1\":408450}}', '1', '408450', '', NULL, NULL, NULL, '1', '1', '2', '0', NULL, NULL, 'true', '', NULL, '2022-05-21', '11:27:58 AM', '5', '2022-05-21', '05:02:09 PM', '5'),
(89, '106', '227', '228', '228', 'RE-0089-2022', '', '16-05-2022', '990000', '108', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:28:28 AM', '5', NULL, NULL, NULL),
(90, '107', '229', '230', '230', 'RE-0090-2022', '', '16-05-2022', '990000', '108', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:29:03 AM', '5', NULL, NULL, NULL),
(91, '108', '231', '232', '232', 'RE-0091-2022', 'REP-0091-2022', '16-05-2022', '1122915', '407', '272', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Hawala', NULL, '2022-05-21', '11:29:38 AM', '5', NULL, NULL, NULL),
(92, '110', '235', '236', '236', 'RE-0092-2022', 'REP-0092-2022', '16-05-2022', '2500000', '34', '38', '38', '{\"so_im_number\":{\"1\":\"1\"},\"amount_re\":{\"1\":2500000}}', '1', '2500000', '', NULL, NULL, NULL, NULL, NULL, '2', '0', NULL, NULL, '', 'Bombi Agro /ABL', NULL, '2022-05-21', '11:30:28 AM', '5', NULL, NULL, NULL),
(93, '111', '237', '238', '238', 'RE-0093-2022', 'REP-0093-2022', '16-05-2022', '2500000', '34', '38', '38', '{\"so_im_number\":{\"1\":\"1\"},\"amount_re\":{\"1\":2500000}}', '1', '2500000', '', NULL, NULL, NULL, NULL, NULL, '2', '0', NULL, NULL, '', 'Bombi Agro/ABL', NULL, '2022-05-21', '11:31:26 AM', '5', NULL, NULL, NULL),
(94, '112', '239', '240', '240', 'RE-0094-2022', '', '16-05-2022', '70310', '344', '1', '38', '{\"so_im_number\":{\"1\":\"5\"},\"amount_re\":{\"1\":70310}}', '5', '70310', '', NULL, NULL, NULL, NULL, NULL, '2', '0', NULL, NULL, '', '', NULL, '2022-05-21', '11:32:19 AM', '5', NULL, NULL, NULL),
(95, '113', '241', '242', '242', 'RE-0095-2022', '', '16-05-2022', '86000', '417', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:32:49 AM', '5', NULL, NULL, NULL),
(96, '114', '243', '244', '244', 'RE-0096-2022', '', '16-05-2022', '50150', '251', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:33:11 AM', '5', NULL, NULL, NULL),
(97, '115', '245', '246', '246', 'RE-0097-2022', '', '16-05-2022', '2300000', '34', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '1800000+500000', NULL, '2022-05-21', '11:33:54 AM', '5', NULL, NULL, NULL),
(98, '116', '247', '248', '248', 'RE-0098-2022', 'REP-0098-2022', '17-05-2022', '1980000', '204', '252', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Pulse Global /Alfalah 990000*2', NULL, '2022-05-21', '11:35:15 AM', '5', NULL, NULL, NULL),
(99, '119', '569', '570', '570', 'RE-0099-2022', 'REP-0099-2022', '17-05-2022', '1740000', '391', '252', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Pulse Global / MCB 100000+740000', NULL, '2022-05-21', '11:36:27 AM', '5', '2022-05-24', '10:47:50 AM', '5'),
(100, '120', '257', '258', '258', 'RE-0100-2022', '', '17-05-2022', '1000000', '34', '40', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:38:17 AM', '5', NULL, NULL, NULL),
(101, '121', '259', '260', '260', 'RE-0101-2022', '', '17-05-2022', '100000', '423', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Rec Sheikh Fareed', NULL, '2022-05-21', '11:39:07 AM', '5', NULL, NULL, NULL),
(102, '122', '261', '262', '262', 'RE-0102-2022', '', '17-05-2022', '279897', '441', '59', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Po Refund', NULL, '2022-05-21', '11:43:05 AM', '5', NULL, NULL, NULL),
(103, '123', '263', '264', '264', 'RE-0103-2022', '', '17-05-2022', '364400', '387', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:43:31 AM', '5', NULL, NULL, NULL),
(104, '124', '265', '266', '266', 'RE-0104-2022', '', '17-05-2022', '400000', '361', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:43:51 AM', '5', NULL, NULL, NULL),
(105, '125', '267', '268', '268', 'RE-0105-2022', '', '18-05-2022', '100000', '216', '385', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:44:21 AM', '5', NULL, NULL, NULL),
(106, '126', '269', '270', '270', 'RE-0106-2022', 'REP-0106-2022', '18-05-2022', '1000000', '108', '414', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'M Imran Qasim / UBL', NULL, '2022-05-21', '11:44:57 AM', '5', NULL, NULL, NULL),
(107, '127', '271', '272', '272', 'RE-0107-2022', 'REP-0107-2022', '18-05-2022', '1000000', '108', '414', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'M Imran Qasim / Alhabib', NULL, '2022-05-21', '11:46:17 AM', '5', NULL, NULL, NULL),
(108, '128', '273', '274', '274', 'RE-0108-2022', 'REP-0108-2022', '18-05-2022', '1500000', '108', '488', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Hawala', NULL, '2022-05-21', '11:49:59 AM', '5', NULL, NULL, NULL),
(109, '129', '275', '276', '276', 'RE-0109-2022', '', '18-05-2022', '9042', '221', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Rec Imran', NULL, '2022-05-21', '11:50:40 AM', '5', NULL, NULL, NULL),
(110, '130', '277', '278', '278', 'RE-0110-2022', '', '18-05-2022', '103191', '98', '61', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Remmittance $500', NULL, '2022-05-21', '11:52:09 AM', '5', NULL, NULL, NULL),
(111, '131', '279', '280', '280', 'RE-0111-2022', 'REP-0111-2022', '19-05-2022', '1926388', '144', '414', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'kaas Tr 85600+990000+570788+280000', NULL, '2022-05-21', '11:53:09 AM', '5', NULL, NULL, NULL),
(112, '134', '289', '290', '290', 'RE-0112-2022', 'REP-0112-2022', '19-05-2022', '220000', '144', '414', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Kaas Tr / ABL', NULL, '2022-05-21', '11:53:56 AM', '5', NULL, NULL, NULL),
(113, '135', '291', '292', '292', 'RE-0113-2022', '', '19-05-2022', '500000', '387', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:54:25 AM', '5', NULL, NULL, NULL),
(114, '136', '293', '294', '294', 'RE-0114-2022', 'REP-0114-2022', '19-05-2022', '2298300', '39', '389', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Hawala', NULL, '2022-05-21', '11:54:50 AM', '5', NULL, NULL, NULL),
(115, '137', '295', '296', '296', 'RE-0115-2022', 'REP-0115-2022', '19-05-2022', '1000000', '108', '414', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'M Imran Qasim / Alhabib', NULL, '2022-05-21', '11:55:18 AM', '5', NULL, NULL, NULL),
(116, '138', '297', '298', '298', 'RE-0116-2022', 'REP-0116-2022', '19-05-2022', '400000', '141', '414', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'M Imran Qasim / Al habib', NULL, '2022-05-21', '11:56:05 AM', '5', NULL, NULL, NULL),
(117, '139', '299', '300', '300', 'RE-0117-2022', '', '19-05-2022', '125000', '404', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '11:56:28 AM', '5', NULL, NULL, NULL),
(118, '140', '301', '302', '302', 'RE-0118-2022', 'REP-0118-2022', '19-05-2022', '1289470', '384', '490', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Hawala', NULL, '2022-05-21', '12:00:04 PM', '5', NULL, NULL, NULL),
(119, '141', '303', '304', '304', 'RE-0119-2022', '', '19-05-2022', '339470', '490', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'A/C Basit Kohat', NULL, '2022-05-21', '12:00:29 PM', '5', NULL, NULL, NULL),
(120, '142', '305', '306', '306', 'RE-0120-2022', '', '19-05-2022', '24050', '423', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '12:01:07 PM', '5', NULL, NULL, NULL),
(121, '143', '307', '308', '308', 'RE-0121-2022', '', '19-05-2022', '91950', '141', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '12:01:27 PM', '5', NULL, NULL, NULL),
(122, '144', '309', '310', '310', 'RE-0122-2022', '', '19-05-2022', '411280', '425', '43', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-21', '12:01:49 PM', '5', NULL, NULL, NULL),
(123, '145', '311', '312', '312', 'RE-0123-2022', 'REP-0123-2022', '19-05-2022', '950000', '490', '414', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'M Imran Qasim / Meezan', NULL, '2022-05-21', '12:02:22 PM', '5', NULL, NULL, NULL),
(124, '146', '313', '314', '314', 'RE-0124-2022', 'REP-0124-2022', '20-05-2022', '990000', '204', '414', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Hamza Enterprise / Alfalah', NULL, '2022-05-21', '12:03:21 PM', '5', NULL, NULL, NULL),
(125, '147', '315', '316', '316', 'RE-0125-2022', 'REP-0125-2022', '20-05-2022', '294000', '141', '414', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'M Imran Qasim / Alhabib', NULL, '2022-05-21', '12:03:53 PM', '5', NULL, NULL, NULL),
(126, '148', '531', '532', '532', 'RE-0126-2022', 'REP-0126-2022', '21-05-2022', '2000000', '387', '364', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Hawala', NULL, '2022-05-21', '05:00:21 PM', '5', '2022-05-24', '10:15:17 AM', '5'),
(127, '229', '533', '534', '534', 'RE-0127-2022', '', '21-05-2022', '5500', '491', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Rec Sealink', NULL, '2022-05-24', '10:24:08 AM', '5', NULL, NULL, NULL),
(128, '230', '535', '536', '536', 'RE-0128-2022', '', '21-05-2022', '125000', '428', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Rec Imran', NULL, '2022-05-24', '10:25:06 AM', '5', NULL, NULL, NULL),
(129, '231', '537', '538', '538', 'RE-0129-2022', '', '23-05-2022', '7500000', '490', '59', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'A/C Nafees tr 5700000+1000000+800000', NULL, '2022-05-24', '10:26:02 AM', '5', NULL, NULL, NULL),
(130, '232', '539', '540', '540', 'RE-0130-2022', '', '23-05-2022', '1128500', '490', '59', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'A/C Nafees Traders 128500+1000000', NULL, '2022-05-24', '10:27:04 AM', '5', NULL, NULL, NULL),
(131, '233', '541', '542', '542', 'RE-0131-2022', '', '23-05-2022', '3000000', '490', '60', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'A/C Nafees Traders 1000000*3', NULL, '2022-05-24', '10:27:49 AM', '5', NULL, NULL, NULL),
(132, '234', '543', '544', '544', 'RE-0132-2022', '', '23-05-2022', '600000', '38', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '400000+200000', NULL, '2022-05-24', '10:28:28 AM', '5', NULL, NULL, NULL),
(133, '235', '545', '546', '546', 'RE-0133-2022', '', '23-05-2022', '1500000', '38', '43', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-24', '10:28:51 AM', '5', NULL, NULL, NULL),
(134, '236', '547', '548', '548', 'RE-0134-2022', '', '23-05-2022', '288415', '38', '385', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-24', '10:29:20 AM', '5', NULL, NULL, NULL),
(135, '237', '549', '550', '550', 'RE-0135-2022', 'REP-0135-2022', '23-05-2022', '500000', '407', '242', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Khurram Enterprise/ Meezan', NULL, '2022-05-24', '10:30:03 AM', '5', NULL, NULL, NULL),
(136, '238', '551', '552', '552', 'RE-0136-2022', '', '23-05-2022', '1500000', '102', '40', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-24', '10:30:23 AM', '5', NULL, NULL, NULL),
(137, '239', '553', '554', '554', 'RE-0137-2022', '', '23-05-2022', '1980000', '108', '46', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '990000*2', NULL, '2022-05-24', '10:30:52 AM', '5', NULL, NULL, NULL),
(138, '240', '555', '556', '556', 'RE-0138-2022', '', '23-05-2022', '100000', '216', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-24', '10:31:11 AM', '5', NULL, NULL, NULL),
(139, '241', '557', '558', '558', 'RE-0139-2022', '', '23-05-2022', '50000', '381', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-24', '10:31:34 AM', '5', NULL, NULL, NULL),
(140, '242', '559', '560', '560', 'RE-0140-2022', '', '23-05-2022', '30000', '355', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-24', '10:32:07 AM', '5', NULL, NULL, NULL),
(141, '247', '571', '572', '572', 'RE-0141-2022', '', '23-05-2022', '760000', '387', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-25', '10:16:53 AM', '5', NULL, NULL, NULL),
(142, '248', '573', '574', '574', 'RE-0142-2022', 'REP-0142-2022', '23-05-2022', '990000', '204', '414', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Kaas Tr / Soneri', NULL, '2022-05-25', '10:17:57 AM', '5', NULL, NULL, NULL),
(143, '249', '575', '576', '576', 'RE-0143-2022', '', '23-05-2022', '136600', '38', '385', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-25', '10:18:34 AM', '5', NULL, NULL, NULL),
(144, '250', '577', '578', '578', 'RE-0144-2022', '', '24-05-2022', '2270000', '490', '60', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'A/C Nafees Traders 1000000 400000 150000 720000', NULL, '2022-05-25', '10:21:16 AM', '5', NULL, NULL, NULL),
(145, '251', '579', '580', '580', 'RE-0145-2022', '', '24-05-2022', '1333900', '490', '60', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'A/C Nafees Tr 1000000 + 333900', NULL, '2022-05-25', '10:22:25 AM', '5', NULL, NULL, NULL),
(146, '252', '581', '582', '582', 'RE-0146-2022', '', '24-05-2022', '1900000', '490', '59', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'A/C Nafees Tr 1000000+900000', NULL, '2022-05-25', '10:23:10 AM', '5', NULL, NULL, NULL),
(147, '253', '583', '584', '584', 'RE-0147-2022', '', '24-05-2022', '980000', '490', '57', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'A/C Nafees Tr', NULL, '2022-05-25', '10:23:51 AM', '5', NULL, NULL, NULL),
(148, '254', '585', '586', '586', 'RE-0148-2022', '', '24-05-2022', '400000', '38', '43', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-25', '10:24:16 AM', '5', NULL, NULL, NULL),
(149, '255', '587', '588', '588', 'RE-0149-2022', '', '24-05-2022', '366000', '38', '40', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '166000+200000', NULL, '2022-05-25', '10:24:50 AM', '5', NULL, NULL, NULL),
(150, '256', '589', '590', '590', 'RE-0150-2022', '', '24-05-2022', '1800', '181', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-25', '10:25:17 AM', '5', NULL, NULL, NULL),
(151, '257', '591', '592', '592', 'RE-0151-2022', '', '24-05-2022', '4000', '377', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'A/C Anwer Aligarh', NULL, '2022-05-25', '10:25:49 AM', '5', NULL, NULL, NULL),
(152, '258', '593', '594', '594', 'RE-0152-2022', '', '24-05-2022', '30000', '356', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-25', '10:26:10 AM', '5', NULL, NULL, NULL),
(153, '259', '595', '596', '596', 'RE-0153-2022', '', '24-05-2022', '10700', '391', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-25', '10:26:31 AM', '5', NULL, NULL, NULL),
(154, '285', '651', '652', '652', 'RE-0154-2022', 'REP-0154-2022', '25-05-2022', '1000000', '159', '414', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Kaas Tr / Alhabib', NULL, '2022-05-26', '10:19:57 AM', '5', NULL, NULL, NULL),
(155, '286', '653', '654', '654', 'RE-0155-2022', 'REP-0155-2022', '25-05-2022', '500000', '159', '414', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Kaas Tr / Meezan', NULL, '2022-05-26', '10:21:34 AM', '5', NULL, NULL, NULL),
(156, '287', '655', '656', '656', 'RE-0156-2022', 'REP-0156-2022', '25-05-2022', '1100000', '159', '242', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Khurram Enterpise / Meezan', NULL, '2022-05-26', '10:22:50 AM', '5', NULL, NULL, NULL),
(157, '288', '657', '658', '658', 'RE-0157-2022', 'REP-0157-2022', '25-05-2022', '1500000', '391', '364', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', 'Hawala', NULL, '2022-05-26', '10:23:29 AM', '5', NULL, NULL, NULL),
(158, '289', '659', '660', '660', 'RE-0158-2022', '', '25-05-2022', '300000', '38', '385', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-26', '10:24:08 AM', '5', NULL, NULL, NULL),
(159, '290', '661', '662', '662', 'RE-0159-2022', '', '25-05-2022', '384000', '38', '45', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-26', '10:24:33 AM', '5', NULL, NULL, NULL),
(160, '291', '663', '664', '664', 'RE-0160-2022', '', '25-05-2022', '122230', '387', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-26', '10:25:18 AM', '5', NULL, NULL, NULL),
(161, '314', '723', '724', '724', 'RE-0161-2022', '', '25-05-2022', '100000', '38', '45', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-28', '10:14:33 AM', '5', NULL, NULL, NULL),
(162, '315', '725', '726', '726', 'RE-0162-2022', '', '25-05-2022', '500000', '108', '46', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-28', '10:15:01 AM', '5', NULL, NULL, NULL),
(163, '316', '727', '728', '728', 'RE-0163-2022', '', '25-05-2022', '1000000', '108', '385', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-28', '10:15:21 AM', '5', NULL, NULL, NULL),
(164, '317', '729', '730', '730', 'RE-0164-2022', '', '26-05-2022', '444640', '204', '59', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-28', '10:16:11 AM', '5', NULL, NULL, NULL),
(165, '318', '731', '732', '732', 'RE-0165-2022', '', '26-05-2022', '4000000', '124', '59', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-28', '10:16:38 AM', '5', NULL, NULL, NULL),
(166, '319', '733', '734', '734', 'RE-0166-2022', '', '27-05-2022', '100000', '38', '41', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-28', '10:17:07 AM', '5', NULL, NULL, NULL),
(167, '320', '735', '736', '736', 'RE-0167-2022', 'REP-0167-2022', '27-05-2022', '258922', '377', '321', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '21K Peanut Dana C/O Salam Jodia', NULL, '2022-05-28', '10:18:19 AM', '5', NULL, NULL, NULL),
(168, '321', '737', '738', '738', 'RE-0168-2022', '', '27-05-2022', '30000', '207', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-28', '10:19:16 AM', '5', NULL, NULL, NULL),
(169, '322', '739', '740', '740', 'RE-0169-2022', '', '27-05-2022', '5000', '356', '1', '', NULL, NULL, NULL, '', NULL, NULL, NULL, '1', '1', NULL, NULL, NULL, NULL, 'true', '', NULL, '2022-05-28', '10:19:30 AM', '5', NULL, NULL, NULL),
(170, '378', '993', '994', '994', 'RE-0170-2022', 'REP-0170-2022', '30-06-2022', '6000', '6', '34', '38', '{\"so_im_number\":{\"1\":\"33\",\"2\":\"35\"},\"amount_re\":{\"1\":4000,\"2\":2000}}', '33,35', '4000,2000', '11', '{\"po_im_number\":{\"1\":\"42\",\"2\":\"40\"},\"amount_py\":{\"1\":3000,\"2\":3000}}', '42,40', '3000,3000', NULL, NULL, '1,2', '0,0', '1,1', '0,0', '', 'sdfasf', NULL, '2022-06-30', '05:47:35 PM', '1', NULL, NULL, NULL);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `bi_app_config`
--
ALTER TABLE `bi_app_config`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_chequebook`
--
ALTER TABLE `bi_chequebook`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_coa`
--
ALTER TABLE `bi_coa`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_coa_account_category`
--
ALTER TABLE `bi_coa_account_category`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_coa_account_type`
--
ALTER TABLE `bi_coa_account_type`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_coa_ac_report_group`
--
ALTER TABLE `bi_coa_ac_report_group`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_coa_group`
--
ALTER TABLE `bi_coa_group`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_coa_sub_group`
--
ALTER TABLE `bi_coa_sub_group`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_companies`
--
ALTER TABLE `bi_companies`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_companies_branches`
--
ALTER TABLE `bi_companies_branches`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_dropdown_list`
--
ALTER TABLE `bi_dropdown_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_gj`
--
ALTER TABLE `bi_gj`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_gj_entries`
--
ALTER TABLE `bi_gj_entries`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_im`
--
ALTER TABLE `bi_im`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_list_brand`
--
ALTER TABLE `bi_list_brand`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_list_general_bank`
--
ALTER TABLE `bi_list_general_bank`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_list_godown`
--
ALTER TABLE `bi_list_godown`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_list_item`
--
ALTER TABLE `bi_list_item`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_list_loader`
--
ALTER TABLE `bi_list_loader`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_list_model`
--
ALTER TABLE `bi_list_model`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_list_origin`
--
ALTER TABLE `bi_list_origin`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_list_packing`
--
ALTER TABLE `bi_list_packing`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_list_transporter`
--
ALTER TABLE `bi_list_transporter`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_list_variety`
--
ALTER TABLE `bi_list_variety`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_lot_list`
--
ALTER TABLE `bi_lot_list`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_lot_quantity`
--
ALTER TABLE `bi_lot_quantity`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_po`
--
ALTER TABLE `bi_po`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_por`
--
ALTER TABLE `bi_por`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_po_so_amount`
--
ALTER TABLE `bi_po_so_amount`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_po_so_on_account`
--
ALTER TABLE `bi_po_so_on_account`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_report_column_preset_data`
--
ALTER TABLE `bi_report_column_preset_data`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_report_column_preset_title`
--
ALTER TABLE `bi_report_column_preset_title`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_settings`
--
ALTER TABLE `bi_settings`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_so`
--
ALTER TABLE `bi_so`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_sor`
--
ALTER TABLE `bi_sor`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_users`
--
ALTER TABLE `bi_users`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_users_permission`
--
ALTER TABLE `bi_users_permission`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_users_role`
--
ALTER TABLE `bi_users_role`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_users_status`
--
ALTER TABLE `bi_users_status`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_voucher_ex`
--
ALTER TABLE `bi_voucher_ex`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_voucher_py`
--
ALTER TABLE `bi_voucher_py`
  ADD PRIMARY KEY (`id`);

--
-- Indexes for table `bi_voucher_re`
--
ALTER TABLE `bi_voucher_re`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `bi_app_config`
--
ALTER TABLE `bi_app_config`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bi_chequebook`
--
ALTER TABLE `bi_chequebook`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `bi_coa`
--
ALTER TABLE `bi_coa`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=503;

--
-- AUTO_INCREMENT for table `bi_coa_account_category`
--
ALTER TABLE `bi_coa_account_category`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=10;

--
-- AUTO_INCREMENT for table `bi_coa_account_type`
--
ALTER TABLE `bi_coa_account_type`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `bi_coa_ac_report_group`
--
ALTER TABLE `bi_coa_ac_report_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bi_coa_group`
--
ALTER TABLE `bi_coa_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `bi_coa_sub_group`
--
ALTER TABLE `bi_coa_sub_group`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=40;

--
-- AUTO_INCREMENT for table `bi_companies`
--
ALTER TABLE `bi_companies`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `bi_companies_branches`
--
ALTER TABLE `bi_companies_branches`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bi_dropdown_list`
--
ALTER TABLE `bi_dropdown_list`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT for table `bi_gj`
--
ALTER TABLE `bi_gj`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=406;

--
-- AUTO_INCREMENT for table `bi_gj_entries`
--
ALTER TABLE `bi_gj_entries`
  MODIFY `id` int(255) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=1126;

--
-- AUTO_INCREMENT for table `bi_im`
--
ALTER TABLE `bi_im`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bi_list_brand`
--
ALTER TABLE `bi_list_brand`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bi_list_general_bank`
--
ALTER TABLE `bi_list_general_bank`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT for table `bi_list_godown`
--
ALTER TABLE `bi_list_godown`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=14;

--
-- AUTO_INCREMENT for table `bi_list_item`
--
ALTER TABLE `bi_list_item`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=13;

--
-- AUTO_INCREMENT for table `bi_list_loader`
--
ALTER TABLE `bi_list_loader`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `bi_list_model`
--
ALTER TABLE `bi_list_model`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bi_list_origin`
--
ALTER TABLE `bi_list_origin`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `bi_list_packing`
--
ALTER TABLE `bi_list_packing`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `bi_list_transporter`
--
ALTER TABLE `bi_list_transporter`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `bi_list_variety`
--
ALTER TABLE `bi_list_variety`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=24;

--
-- AUTO_INCREMENT for table `bi_lot_list`
--
ALTER TABLE `bi_lot_list`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `bi_lot_quantity`
--
ALTER TABLE `bi_lot_quantity`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=57;

--
-- AUTO_INCREMENT for table `bi_po`
--
ALTER TABLE `bi_po`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=52;

--
-- AUTO_INCREMENT for table `bi_por`
--
ALTER TABLE `bi_por`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=61;

--
-- AUTO_INCREMENT for table `bi_po_so_amount`
--
ALTER TABLE `bi_po_so_amount`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=116;

--
-- AUTO_INCREMENT for table `bi_po_so_on_account`
--
ALTER TABLE `bi_po_so_on_account`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=112;

--
-- AUTO_INCREMENT for table `bi_report_column_preset_data`
--
ALTER TABLE `bi_report_column_preset_data`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=20;

--
-- AUTO_INCREMENT for table `bi_report_column_preset_title`
--
ALTER TABLE `bi_report_column_preset_title`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=27;

--
-- AUTO_INCREMENT for table `bi_settings`
--
ALTER TABLE `bi_settings`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `bi_so`
--
ALTER TABLE `bi_so`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=41;

--
-- AUTO_INCREMENT for table `bi_sor`
--
ALTER TABLE `bi_sor`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=39;

--
-- AUTO_INCREMENT for table `bi_users`
--
ALTER TABLE `bi_users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT for table `bi_users_permission`
--
ALTER TABLE `bi_users_permission`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=30;

--
-- AUTO_INCREMENT for table `bi_users_role`
--
ALTER TABLE `bi_users_role`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=6;

--
-- AUTO_INCREMENT for table `bi_users_status`
--
ALTER TABLE `bi_users_status`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `bi_voucher_ex`
--
ALTER TABLE `bi_voucher_ex`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT for table `bi_voucher_py`
--
ALTER TABLE `bi_voucher_py`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=86;

--
-- AUTO_INCREMENT for table `bi_voucher_re`
--
ALTER TABLE `bi_voucher_re`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=171;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
