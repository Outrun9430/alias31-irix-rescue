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
	File:		wdlfs_uvars.h
	Routines:	<none>
	Purpose:	WDL - File System menu variables - creation and initialisations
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

fp_tape			= FP_BACKUP
fp_tape_str		= 'back'

fp_sortby		= FP_NAME
fp_sortby_str	= 'name'

fp_projname		= FP_SELECT
fp_projname_str	= 'select'

fp_printcat		= FP_PRINTCAT
fp_printcat_str	= 'print'

fp_space		= FP_CURPROJ
fp_space_str	= 'curr'

fp_goto			= CML_MAIN
fp_goto_str		= 'alias1'

/* option menu parameter declaration and assignment */

/* print catalogue */

fo_printwhat		= FO_CURPROJ
fo_temp_printwhat	= FO_CURPROJ
fo_printtype		= FO_ALLTYPE
fo_temp_printtype	= FO_ALLTYPE
fo_format			= FO_LONG
fo_temp_format		= FO_LONG
fo_printout			= FO_FILE
fo_temp_printout	= FO_FILE

/* emptying trash */

fp_trash		= FP_CURPROJ
fp_trash_str	= 'curr'

/* default menu choice */

fs_cur_function	= F_LIST
