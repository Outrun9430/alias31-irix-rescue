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
	Purpose:	WDL - Film level menu variables
	Date:		Mon Jun  9 13:28:46 EDT 1986
	Author:		rak
	Mod Date:	
	Mod Author:	
	Directory:	
	Known Limitations:
*/

fm_file = FMP_SHOW
fm_file_str = 'show pix'

/* Setup popup variables */
fm_setup_str	= 'align'
fm_setup		= FMP_ALIGN
fm_temp_setup	= FMP_ALIGN

/* Shoot popup variables */
fm_shoot_str 	= 'file'
fm_shoot		= FMP_FILE

/* Film type option box variables */
/* Film type */
fm_film			= FMO_E100
fm_temp_film	= FMO_E100


/* Align option box variables */
/* Aperture */
fm_aperture			= FMO_SLIDE
fm_temp_aperture	= FMO_SLIDE

/* Crop format */
fm_crop				= FMO_FIT
fm_temp_crop		= FMO_FIT
fm_scale_up			= 1
fm_temp_scale_up	= 1
fm_scale_down		= 1
fm_temp_scale_down	= 1

/* Resolution */
fm_res		= FMO_2K
fm_temp_res	= FMO_2K

/* Centre the image */
fm_centre		= TRUE
fm_temp_centre	= TRUE


/* Colour option box variables */
/* Intensity - red, green and blue */
fm_intr			= FMO_TABLE_VALUE
fm_temp_intr	= FMO_TABLE_VALUE
fm_intg			= FMO_TABLE_VALUE
fm_temp_intg	= FMO_TABLE_VALUE
fm_intb			= FMO_TABLE_VALUE
fm_temp_intb	= FMO_TABLE_VALUE

/* these variables get their real initial values from inside the program */
fm_r_table		= FMO_TABLE_VALUE
fm_g_table		= FMO_TABLE_VALUE
fm_b_table		= FMO_TABLE_VALUE

fm_r_user		= FMO_TABLE_VALUE
fm_g_user		= FMO_TABLE_VALUE
fm_b_user		= FMO_TABLE_VALUE

fm_temp_r_user		= FMO_TABLE_VALUE
fm_temp_g_user		= FMO_TABLE_VALUE
fm_temp_b_user		= FMO_TABLE_VALUE

/* from table or user */

fm_r_from 		= FMO_TABLE
fm_temp_r_from 	= FMO_TABLE
fm_g_from 		= FMO_TABLE
fm_temp_g_from 	= FMO_TABLE
fm_b_from 		= FMO_TABLE
fm_temp_b_from 	= FMO_TABLE


/* Lookup tables */
fm_lut		= FMO_E100_2K
fm_temp_lut	= FMO_E100_2K

/* Polarity */
fm_polarity			= FMO_RGB
fm_temp_polarity	= FMO_RGB
