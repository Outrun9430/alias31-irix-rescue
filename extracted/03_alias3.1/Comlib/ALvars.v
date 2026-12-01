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


/*$title Window Definition Language (UIMS) */
/*$sttl Declarations */

/*------------------------------------------------------------------------
	File:		wdl_vars.h

	Routines:	<none>

	Purpose:	Set defaults for WDL variables.

	Date:		Thu Feb 13 14:25:35 EST 1986

	Author:		rak
	Mod date:	Fri May  2 11:46:02 EDT 1986

	Mod Author:	dave springer
	Mod:		change defaults to new modeling menu, deleted text, extrusion,
				anim, dope and time menu variables.
	Mod date:	Mon Jun  9 13:05:11 EDT 1986
	Mod Author:	rak

	Mod Author:	Wellie Ho
	Mod Date:	Date: 10/20/86  Time: 11:37:56 AM
	Mod:		Added to WDL variables for slider

	Mod Author:	John Tytler & Mark Andrews
	Mod Date:	Date: Tue Nov 25 12:22:17 EST 1986
	Mod:		Added to WDL variables for File Locking

	Mod Author:	Wellie Ho
	Mod Date:	Date: 01/04/87  Time: 11:51:34 AM
	Mod:		Added to WDL variables for configuration menu

	Mod Author:	Wellie Ho
	Mod Date:	Date: 02/12/87  Time: 11:33:00 AM
	Mod:		Added to WDL variables conf_arrow_step for configuration menu

	Mod Author:	ARB
	Mod Date:	Date: 09/01/87
	Mod:		Added 'targa_ready' for targa confirm box (entry to level)

	Directory:	float0:/usr/e/dave/alias1.2/include

	Known Limitations:
-------------------------------------------------------------------------*/

scan_ok					= 0 /* initialize scan device check to zero */

config_box				= 0 /* flag to indicate option box is sys_config */

cur_menu_level			= CML_MAIN
last_menu_level			= CML_MAIN

vers_no					= ''
user_name				= ''
serial_number			= ''
product_name			= ''

slider_ivalue			= 0
slider_fvalue			= 0

/*
 *	Configuration menu definitions
 */
dcr_option				= FALSE

conf_select_device		= MOUSE
conf_select_device_temp	= MOUSE
conf_switch_dev_ok		= FALSE
conf_dcr_mode			= TRUE
conf_dcr_mode_str		= ''
conf_dcr_interval		= 5				/* Seconds of replay time interval	*/
conf_dcr_delay			= 2				/* seconds of replay time delay		*/
conf_dcr_window			= 5				/* Minutes of capture window		*/
conf_dcr_background		= FALSE
conf_bm_mode			= FALSE
conf_arrow_step			= 1

conf_dcr_mode_temp		= TRUE
conf_dcr_background_temp= FALSE
conf_bm_mode_temp		= FALSE
conf_arrow_step_temp	= 1

conf_stats_io			= CONF_CURRENT_DIMENSION
conf_temp_stats_io		= CONF_CURRENT_DIMENSION

conf_set_refresh_stats	= FALSE

/*
 *	Drawing mode variable
 *  - set to an invalid state initially so that the drawing mode will be
 *    initialized when the first page shows up
 */

draw_mode			= INVALID_DRAW_MODE;

/*
 *	Shading mode variable
 */

shaded_refresh			= FALSE;

/*
 * variable that tells us if we should stay in RGB mode in levels that
 * can contain modeling windows (MODEL, ANIM, RENDER, TRIM)
 */
stay_in_RGB				= FALSE;

/*
	Variables to tell us if a menu has been loaded.
*/
cml_modeling_loaded = FALSE
cml_rendering_loaded = FALSE
cml_trim_loaded = FALSE
cml_anim_loaded = FALSE

/*
 *	variables for exit and movement between menus
 */
lister_noexitpop	= FALSE

m_menu				= CML_MAIN
a_menu				= CML_MAIN
pt_menu				= CML_MAIN
render_menu			= CML_MAIN
s_menu				= CML_MAIN
f_menu				= CML_MAIN
v_menu				= CML_MAIN
pr_menu				= CML_MAIN
tg_menu				= CML_MAIN
trim_menu			= CML_MAIN

/* Is Targa ready to go and confirmed as such? */
targa_ready			= FALSE

/* initialize values for the save_option pop-up */
ma_save_opt = M_RESTORE
ma_save_opt_str = 'restore'

