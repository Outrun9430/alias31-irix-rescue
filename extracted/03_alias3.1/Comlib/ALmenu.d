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
	File:		wdl_menu.h
	Routines:	<none>
	Purpose:	the wdl code menu constants are defined through this file.
	Date:		Wed May 14 00:05:45 EDT 1986
	Author:		rak
	Date Mod:	Mon Jun  9 12:53:50 EDT 1986
	Mod Author:	rak

	Mod Author:	Wellie Ho
	Mod Date:	Mon Aug 11 12:19:53 EDT 1986
	Mod:		Added 3 variable for data type used by editable cell

	Mod Author:	John Tytler & Mark Andrews
	Mod Date:	Tue Nov 25 12:20:47 EST 1986
	Mod:		Added Variables Required for File Locking

	Mod Author:	Wellie Ho
	Mod Date:	Date: 01/04/87  Time: 11:50:55 AM
	Mod:		Added Variables Required for configuration menu

	Mod Author:	Wellie Ho
	Mod Date:	Date: 02/09/87  Time: 03:05:59 PM
	Mod:		Changed editable cell to 10000-20000 range

 	Mod Author:	Dan Cooperstock
 	Mod Date:		Sept 4, 1987
 	Mod:			Made it more device-independent in terms of measurements.

	Directory:	
	Known Limitations:
*/

/*
 *
 *	 ALIAS/1 manifest menu defines 
 *
 */

/* #include	"Comlib/ALmdef.d" */

/* for micro write routine */
STANDARD_EXTENDED = 0

/*
 *    Complete Menu Area Locations and Sizes --
 *    Function, Attributes, Menu Name, Info & Help and Prompt Area
 */

/*
 * When this file is converted to a .mh file all occurences of XMAXSCREEN
 * and YMAXSCREEN are changed to calls to appropriate functions that will
 * return the appropriate values at run-time. The XMAXSCREEN and YMAXSCREEN
 * WDL variables are also set to these values when the interactive package
 * starts up.
 */

MENUAREA_XSIZE  = XMAXSCREEN
MENUAREA_YSIZE  = 112

XSIZE = (MENUAREA_XSIZE+1)
YSIZE = YMAXSCREEN

MENUAREA_XSTART = 0
MENUAREA_YSTART = (YMAXSCREEN - MENUAREA_YSIZE - 1)

MENU_AREA = (MENUAREA_YSTART + MENUAREA_YSIZE)

/*
 *    Function buttons
 */

FUNCTION_XSTART = 0
FUNCTION_YSTART = 48
FUNCTION_XSIZE  = (MENUAREA_XSIZE/16)
FUNCTION_YSIZE  = 64

FUNCTION_WTH  = (XSIZE/16)
FUNCTION_HT  = 64

/*
 *    Attribute buttons
 */

ATTRIBUTE_XSTART     = 0
ATTRIBUTE_YSTART     = 88
ATTRIBUTE_XSIZE      = MENUAREA_XSIZE
ATTRIBUTE_YSIZE         = 24

ATTRIBUTE_WTH           = FUNCTION_WTH
ATTRIBUTE_HT            = 24

/*
 *
 *	Menu Name
 *
 */

MENUNAME_XSTART			= 0
MENUNAME_YSTART			= 64
MENUNAME_XSIZE			= (FUNCTION_WTH*2)
MENUNAME_YSIZE			= 24

MENUNAME_WTH			= MENUNAME_XSIZE
MENUNAME_HT				= 24

/*
 *    Info and Help Buttons
 */

INFO_HELP_XSTART        = (XSIZE-MENUNAME_XSIZE)
INFO_HELP_YSTART        = 64
INFO_HELP_XSIZE         = MENUNAME_XSIZE
INFO_HELP_YSIZE         = 24

INFO_HELP_WTH           = FUNCTION_WTH
INFO_HELP_HT            = 24

/*
 *    Prompt Area 
 *
 * NOTE: These aren't actually used in WDL, that is why the positions
 * are relative to the bottom of the screen as opposed to the WDL method 
 * which always uses the top of the screen (or PAGEPORT) as 0
 */

PROMPTAREA_XSIZE		= (MENUAREA_XSIZE-FUNCTION_WTH*4)
PROMPTAREA_YSIZE		= 24
PROMPTAREA_XSTART		= MENUNAME_XSIZE
PROMPTAREA_YSTART		= (MENUAREA_YSIZE-MENUNAME_YSTART-PROMPTAREA_YSIZE+1)

PROMPTAREA_WTH		    = PROMPTAREA_XSIZE
PROMPTAREA_HT		    = 24

/*
 *
 *	SYSTEM STATUS 
 *
 */

NUM_SYS_STAT_ITEMS		= 6

SYS_MENUXSTART	    	= 0
SYS_MENUYSTART	    	= 0
SYS_MENUXSIZE			= 128
SYS_MENUYSIZE			= 144

SYS_STATHT				= 24
SYS_STATWTH				= 128

/*
 *
 *	ICONIC MENU and ATTRIBUTES MENU information
 *
 */

PULLHT					= 24
PULLWTH					= MENUNAME_XSIZE

$PR_OPTION				= '!~^'
DIALOGXSIZE				= FUNCTION_WTH
DIALOGYSIZE				= 24
OPTION_XSIZE			= 24
OPTION_YSIZE			= 24

NOFUNC					= -1
TRAP					= -2

/*
 *
 *		Top-Level Menu Constants
 *
 *	NOTE: If you increase the number of possible levels (ie. by adding a
 *	new level) make sure you change the NUM_OF_LEVELS define in
 *	uims_defin.h to reflect the new number of possible levels.
 *
 */

CML_MAIN				= 0
CML_PAINT				= 1
CML_MODELING			= 2
CML_RENDERING			= 3
CML_SCANNING			= 4
CML_TARGA				= 13
CML_FILMING				= 5
CML_PRINTING			= 6
CML_SURFACE				= 7
CML_DOPE				= 8
CML_PATH				= 9
CML_TIME				= 10
CML_PARAM				= 14
CML_COLOUR				= 11
CML_BROWSE				= 12
CML_TOOLBOX				= 15
CML_FILESYS				= 16
CML_TRIM				= 17
CML_VIDEO				= 18
CML_ANIM				= 19

/*
 *
 *		Main Menu Definition Names
 *
 */

M_SAVE_OPT 				= 0
M_TBOX					= 3
M_PAINT					= 4
M_MODELING				= 5
M_RENDERING				= 6
M_SCANNING				= 7
M_TARGA					= 8
M_FILMING				= 9
M_PRINTING				= 10
M_FILESYS				= 11
M_QUIT					= 15
M_CONFIG				= 16

/* values for pop_up from main level
 *
 */

M_SAVE					= 0
M_RESTORE				= 1

/*
 *	Configuration cell id
 */
CONF_DCR_INTERVAL		= 18011
CONF_DCR_DELAY			= 18012
CONF_DCR_WINDOW			= 18013
CONF_ARROW_STEP			= 18021

/* used for stat windows */

CONF_STRAIGHT_THRU		= 0
CONF_CURRENT_DIMENSION	= 1

/*
 *
 *		Menu Definition Name for Security
 *
 */

M_SECURITY				= 1

/* security attributes */

FILE_UNLOCK				= 0
FILE_LOCK				= 1

