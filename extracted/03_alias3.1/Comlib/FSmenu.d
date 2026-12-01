/*****************************************************************************
*                                                                            *
*            Copyright (C) 1985, 1986, 1987, Alias Research, Inc.            *
*                                                                            *
*    These coded instructions,  statements and  computer programs contain    *
*    unpublished information proprietary to Alias Research, Inc.  and are    *
*    protected by the Canadian and US Federal copyright law. They may not    *
*    be disclosed to third parties  or copied  or duplicated, in whole or    *
*    in part,  without the prior written consent of Alias Research,  Inc.    *
*                                                                            *
* Unpublished-rights reserved under the Copyright Laws of the United States. *
*                                                                            *
*****************************************************************************/


/*
	File:		wdlfs_umenu.h
	Routines:	<none>
	Purpose:	WDL File - File System menu constant definitions
	Date:		Mon Jun  9 13:28:46 EDT 1986
	Author:		rak

	Mod:		added in actual details for File Lister menu
	Mod Date:	July 30, 1987
	Mod Author:	Dan Cooperstock

	Mod:		
	Mod Date:	
	Mod Author:	

	Directory:	comlib/filesys/include
	Known Limitations:
*/

/*
 *  File System Definition Names
 *	Each #define that begins with F_ refers to a file system main menu cell. 
 *  Those that begin with FP_ refer to modeling popup selections under a cell. 
 *  Those that begin with FO_ refer to modeling option selections under a 
 *  popup cell. The constant declarations are grouped so all the popup 
 *  selections immediately follow the menu cell constant that they are related 
 *  to. In the small comment just above each menu cell constant decl., the
 *  principal menu file, the associated popup and the WDL variables
 *  that take the named values are listed.  The form of the comment is:
 *		principle_menu_file.m
 *		popup_menu_file.m
 *		wdl_variable	(DEFAULT_VAL)
 *	All of the wdl_variables that take defaults are defined in wdl_vars.h
 */

/*
	comlib/filesys/menu/filesys.m
*/

F_LIST			= 0
/*
	comlib/filesys/menu/filesys.m
	comlib/filesys/menu/tape.pop.m
	fp_tape			(FP_BACKUP)
	fp_tape_str		('back')
*/

F_TAPE			= 1
	FP_BACKUP		= 0
	FP_RESTORE		= 1

/*
	comlib/filesys/menu/filesys.m
*/

F_DELETE		= 2
F_COPY			= 3
F_MOVE			= 4
F_RENAME		= 5

/*
	comlib/filesys/menu/filesys.m
	comlib/filesys/menu/sort.pop.m
	fp_sortby		(FP_NAME)
	fp_sortby_str	('name')
*/

F_SORTBY		= 6
	FP_NAME			= 50
	FP_TIME			= 51
	FP_SIZE			= 52

/*
	comlib/filesys/menu/filesys.m
	comlib/filesys/menu/proj.pop.m
	fp_projname		(FP_SELECT)
	fp_projname_str	('select')
*/

F_PROJNAME		= 7
	FP_SELECT		= 60
	FP_CREATE		= 61
	FP_DELETE		= 62

/*
	comlib/filesys/menu/filesys.m
	comlib/filesys/menu/prcat.pop.m
	fp_printcat		(FP_PRINTCAT)
	fp_printcat_str	('print')
*/

F_PRINTCAT		= 8
	FP_PRINTCAT		= 70

/*
	comlib/filesys/menu/prcat.pop.m
	comlib/filesys/menu/print.opt.m
	fo_printwhat		(FO_CURPROJ)
*/

		FO_CURPROJ	= 7000
		FO_ALLPROJ	= 7001
		FO_ONEPROJ	= 7002

/*
	comlib/filesys/menu/prcat.pop.m
	comlib/filesys/menu/print.opt.m
	fo_printtype	(FO_ALLTYPE)
*/

		FO_ONETYPE	= 7010
		FO_ALLTYPE	= 7011

/*
	comlib/filesys/menu/prcat.pop.m
	comlib/filesys/menu/print.opt.m
	fo_format		(FO_LONG)
*/

		FO_LONG		= 7020
		FO_SHORT	= 7021

/*
	comlib/filesys/menu/prcat.pop.m
	comlib/filesys/menu/print.opt.m
	fo_printout		(FO_LINEPRINTER)
*/

		FO_LINEPRINTER	= 7030
		FO_LASER		= 7031
		FO_FILE			= 7032

/*
	comlib/filesys/menu/filesys.m
	comlib/filesys/menu/space.pop.m
	fp_space		(FP_CURPROJ)
	fp_space_str	('curr')
*/

F_SPACE			= 9
	FP_CURPROJ		= 80
	FP_ALLPROJ		= 81

/*
	comlib/filesys/menu/filesys.m
	comlib/filesys/menu/trash.pop.m
	fp_trash		(FP_CURPROJ) 	(also allows FP_ALLPROJ)
	fp_trash_str	('curr')
*/

F_TRASH			= 10

/*
	comlib/filesys/menu/filesys.m
	comlib/filesys/menu/goto.pop.m
	fp_goto		(FP_EXIT)
	fp_goto_str	('exit')
*/

F_GOTO			= 15
	FP_PAINT		= 150
	FP_RENDER		= 151
	FP_SCAN			= 152
	FP_FILM			= 153
	FP_PRINT		= 154
	FP_EXIT			= 155
	FP_MODEL		= 156
