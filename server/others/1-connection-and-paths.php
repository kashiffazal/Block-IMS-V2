<?php

	if ($_SERVER['HTTP_HOST'] == 'localhost') {
			#Local Host
			$live_server = false;
			$host = "localhost";
			$user = "root";
			$password = "";
			$dbname = "blockims";
			$domainName = "localhost/myProjects/react/BlockIMS/BlockIMSv2";
			$mainDomain = "http://$domainName";
			$redirectPath = "http://localhost:3000/#";//for login email verification 
			$DIRECT_ACCESS_PAGE = (@$DIRECT_ACCESS_PAGE ? $DIRECT_ACCESS_PAGE : 'true');
	} else {
			// $dbHost = 'innomxhs_';
			$dbHost = 'u272433291_';
			$live_server = true;
			$host = "localhost";
			$user = $dbHost.'block_ims_uc';
			$password = '0nJ#oh@b#r>';
			$dbname = $dbHost.'block_ims';
			$domainName = "blockims.innotechcloud.com";
			$mainDomain = "https://$domainName";
			$redirectPath = $mainDomain."/#";//for login email verification
			$DIRECT_ACCESS_PAGE = (@$DIRECT_ACCESS_PAGE ? $DIRECT_ACCESS_PAGE : 'false');
	} //End if condition
	
	//@ cron-job.org - API Key (Schedule for Backup)
	$cronJobOrgApiKey = 'v+b2kqKsIXc/dYBnG6MKZzNKWvS5GqEWmCj6KIlWOB8='; // Replace with your API key
	

	$public = $live_server ? "" : "/public";
	$domainPath = $mainDomain."/server";
	$clientDomainForLink = $mainDomain.$public."/w";
	$publicFolderPath = "https://$domainName";


	if(!isset($_SERVER['HTTP_REFERER']) AND $DIRECT_ACCESS_PAGE != 'true'){
		header($_SERVER["SERVER_PROTOCOL"] . " 404 Not Found");
		exit;
	}//End if condition  
	
	//Set DSN and PDO instance
	$dsn = "mysql:host=".$host.";dbname=".$dbname.";charset=utf8mb4";
	$pdo = new PDO($dsn,$user,$password);
	$pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);
	$pdo->setAttribute(PDO::ATTR_STRINGIFY_FETCHES, true);
	$pdo->setAttribute( PDO::ATTR_ERRMODE, PDO::ERRMODE_SILENT);
	
	//Tables name
	$app_table = "bi_app_config";

	//Tables name
	$users_table = "bi_users";

	// -- User Management Tables
	$users_role_table = "bi_users_role";
	$users_permission_table = "bi_users_permission";
	$users_status_table = "bi_users_status";

	// -- List Tables
	$list_item_table = "bi_list_item";
	$list_variety_table = "bi_list_variety";
	$list_model_table = "bi_list_model";
	$list_origin_table = "bi_list_origin";
	$list_general_bank_table = "bi_list_general_bank";
	$list_brand_table = "bi_list_brand";
	$list_packing_table = "bi_list_packing";
	$list_transporter_table = "bi_list_transporter";
	$list_loader_table = "bi_list_loader";
	$list_godown_table = "bi_list_godown";

	// -- Others
	$companies_table = "bi_companies";
	$branches_table = "bi_companies_branches";
	$dropdown_table = "bi_dropdown_list";

	// -- Chart of Accounts
	$coa_table = "bi_coa";
	$coa_account_category_table = "bi_coa_account_category";
	$coa_account_type_table = "bi_coa_account_type";
	$coa_group_table = "bi_coa_group";
	$coa_sub_group_table = "bi_coa_sub_group";

	// -- General Journal
	$gj_table = "bi_gj";
	$gj_log_table = "bi_gj_log";
	$gj_entries_table = "bi_gj_entries";

	// -- Purchase Order
	$po_table = "bi_po";
	$por_table = "bi_por";
	$po_so_on_account_table =  "bi_po_so_on_account";
	$po_so_amount_table = 'bi_po_so_amount';

	// -- Sale Order
	$so_table = "bi_so";
	$sor_table = "bi_sor";

	// -- Import
	$im_table = "bi_im";
	
	// -- Lot Number
	$lot_list_table = "bi_lot_list";
	$lot_quantity_table = "bi_lot_quantity";

	// -- Expense
	$ex_cat_table = 'bi_expense_categories';
	$ex_table = 'bi_voucher_ex';

	// -- Payment and Receipt Voucher Table
	$py_table = 'bi_voucher_py';
	$re_table = 'bi_voucher_re';


	// -- Cheque Book Table
	$ch_table = 'bi_chequebook';

	//--Reporting
	$report_ac_group_table = "bi_coa_ac_report_group";
	$report_column_preset_title_table = "bi_report_column_preset_title";
	$report_column_preset_data_table = "bi_report_column_preset_data";

	//--Setting
	$setting_table = "bi_settings";

	// -- Backup
	$backup_table = 'bi_backup';

	#App Default COA ref id(s) [Ids from "bi_coa" table]
	$cash_ref_id = '1';
	$local_brokery = '2';
	$sukri_ref_id = '3';
	$retain_earning_ref_id = '4';
?>