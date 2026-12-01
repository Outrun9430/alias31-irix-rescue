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
	File:		wdlfm_umenu.h
	Routines:	<none>
	Purpose:	WDL - Film level menu constants
	Date:		Mon Jun  9 13:28:46 EDT 1986
	Author:		rak
	Mod Date:	
	Mod Author:	
	Directory:	
	Known Limitations:
*/

/* Film menu items */

FM_FILE		= 0
FM_SETUP	= 1
FM_SHOOT	= 2
FM_LOAD		= 3
FM_ADVANCE	= 4
FM_NOTCH	= 5
FM_REWIND	= 6
FM_GOTO		= 15

/* Film disk attributes */

FMP_SHOWTEST	= 0
FMP_SHOW		= 1
FMP_FILE_LIST	= 2
FMP_SHOOT		= 3

/* Setup popup */
FMP_FILM	= 0
FMP_ALIGN	= 1
FMP_COLOUR	= 2

/* Test image or real file */
FMP_TEST	= 0
FMP_FILE	= 1

/* Option box ditties */
/* Film types */
FMO_E100	= 0
FMO_5247	= 1

/* Apertures */
FMO_SLIDE		= 0
FMO_ACAD		= 1
FMO_FULL		= 2
FMO_ALT_ACAD	= 3
FMO_PAL			= 4

/* Resolution */
FMO_2K		= 2
FMO_4K		= 4

/* Crop format */
FMO_FIT			= 0
FMO_SIZE		= 1
FMO_SCALE_UP	= 2
FMO_SCALE_DOWN	= 3

/* Intensity - table values and editable cell id's.			*/
/* User-entered values are the alternative to table values. */
/* The FMO_INT* values must be different from FMO_SCALE*	*/
/* values because both also identify editable cells.		*/
FMO_TABLE_VALUE	= 0
FMO_INTR		= 4
FMO_INTG		= 5
FMO_INTB		= 6

/* from table or from user intput */
FMO_TABLE = 0
FMO_USER  = 1

/* Lookup tables  - correspond to values required by QCR */
FMO_LINEAR		= 1
FMO_E100_2K 	= 3
FMO_E100_4K 	= 4
FMO_EXT			= 255

/* Polarity */
FMO_RGB	= 0
FMO_CMY = 1
