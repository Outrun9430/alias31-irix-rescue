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
	File:		wdltga_umenu.h
	Routines:	<none>
	Purpose:	WDL - Targa level menu constants
	Date:		Mon Nov 1986
	Author:		RE
	Mod Date:	
	Mod Author:	
	Directory:	
	Known Limitations:
*/

/* Targa definition names */

TG_FILE		= 0
TG_ALIGN	= 2
TG_GRAB		= 3
TG_GET		= 4
TG_PUT		= 5
TG_MODE		= 6
TG_HUE		= 7
TG_SAT		= 8
TG_CON		= 9
TG_ZOOM		= 10
TG_SMPTE	= 11
TG_STATUS	= 12
TG_GETVIFC	= 14
TG_GOTO		= 15

/* Targa disk attributes */

TGP_FILE_LIST			= 0
TGP_STORE				= 1
TGP_SAVE_TEXTURE_256	= 2
TGP_SAVE_TEXTURE_512	= 3
TGP_SAVE_TV				= 4
TGP_STORE_PREV			= 5
TGP_RETRIEVE			= 6

/* Targa mode attributes */

TGP_GENLOCK			= 0
TGP_LIVE_MODE		= 1
TGP_DISP_MODE		= 2
TGP_OVER_MODE		= 3
TGP_BLND_MODE		= 4

/* Targa hue attributes */

TGP_SET_HUE			= 0
TGP_VARY_HUE		= 1

/* Targa saturation attributes */

TGP_SET_SATURATION	= 0
TGP_VARY_SATURATION	= 1

/* Targa contrast attributes */

TGP_SET_CONTRAST	= 0
TGP_VARY_CONTRAST	= 1

/* Targa align attributes */

TGP_SET_HALIGN		= 0
TGP_SET_VALIGN		= 1
TGP_VARY_HALIGN		= 2
TGP_VARY_VALIGN		= 3

/* Targa zoom attributes */

TGP_SET_ZOOM		= 0
TGP_VARY_ZOOM		= 1

/* Targa get attributes */

TGP_GET_FIXED		= 0
TGP_GET_MOVABLE		= 1

/* Targa put attributes */

TGP_PUT_FIXED		= 0
TGP_PUT_MOVABLE		= 1
