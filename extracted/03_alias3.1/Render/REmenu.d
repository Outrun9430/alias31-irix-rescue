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
	File:		REmenu.d
	Purpose:	WDL - Rendering level menu constants
*/

/*
 *  Rendering Definition Names
 *	Each constant that begins with R_ refers to a rendering main menu cell.
 *	Those that begin with RP_ refer to rendering popup selections under a cell.
 *	Those *  that begin with RO_ refer to rendering option selections under a 
 *	popup cell. The constant declarations are grouped so all the popup 
 *	selections immediately follow the menu cell constant that they are related
 *	to, in the small comment just above each menu cell constant decl., the
 *  principal menu file, the associated popup and the WDL variables
 *  that take the named values are listed.  The form of the comment is:
 *		principle_menu_file.m
 *		popup_menu_file.m
 *		wdl_variable	(DEFAULT_VAL)
 *	All of the wdl_variables that take defaults are defined in wdlrnd_vars.h
 *  All of the manifest constants in this file have to be duplicated in
 *  wdlrnd_umenu.h

			Editcells start at 20000
 */

/* MENU BUTTONS */

	R_FILE			= 0
	R_RENDER		= 1
	R_FILTER		= 2
	R_BLANK			= 3
	R_PICK			= 4
	R_XFORM			= 5
	R_ENVIRON		= 6
	R_BACKGROUND	= 7
	R_DELETE		= 8
	R_VIEWS			= 9
	R_WINDOW		= 10
	R_OBJDISPLAY	= 11
	R_DISPLAY		= 12
	R_LIGHT			= 13
	R_SHADER		= 14
	R_GOTO			= 15



/* Common Constants */

	ON				= 1
	OFF				= 0

	TRUE			= 1
	FALSE			= 0

	RO_LOW			= 0
	RO_MED			= 1
	RO_HI			= 2
	
	RO_LOWRES		= 0
	RO_NTSC			= 1
	RO_PAL			= 2
	RO_HIDEF		= 3
	RO_ABEKAS_NTSC	= 4
	RO_ABEKAS_PAL	= 5
	RO_RASTER		= 6
	RO_HARRY 		= 7
	RO_SLIDE 		= 8
	RO_ACADEMY		= 9
	RO_FULL_CINE	= 10
	RO_FULL_SCREEN	= 14

	RO_XLABEL   	= 11
	RO_YLABEL   	= 12	
	RO_USERDEF  	= 13	
									

/* Common Editable Cells */

	RO_X_RESOLUTION	= 20000
	RO_Y_RESOLUTION	= 20001


/* Actual constants */

	DEFAULT_WIDTH	 =	645
	DEFAULT_HEIGHT	 =	486

/* NTSC values are now defined in ALmdef files in Comlib alias */

	LOW_WIDTH		 = 256
	LOW_HEIGHT		 = 256

	ABEKAS_NTSC_WIDTH	= 720
	ABEKAS_NTSC_HEIGHT	= 486

	ABEKAS_PAL_WIDTH	= 780
	ABEKAS_PAL_HEIGHT	= 576

	PAL_WIDTH		 =	780
	PAL_HEIGHT		 =	576

	RASTER_WIDTH	 =	512
	RASTER_HEIGHT	 =	512
										
	HARRY_WIDTH		 =	720
	HARRY_HEIGHT	 =	486
										
	SLIDE_WIDTH		 = 2048
	SLIDE_HEIGHT	 = 1366
										
	ACADEMY_WIDTH	 = 1254
	ACADEMY_HEIGHT	 =	911
										
	FULL_CINE_WIDTH	 = 1416
	FULL_CINE_HEIGHT = 1062

	FULL_SCREEN_WIDTH	 = 1280
	FULL_SCREEN_HEIGHT = 1024

	HIDEF_WIDTH	 = 1920
	HIDEF_HEIGHT = 1040


/*
**************************************************************************
**								F i l e									**
**************************************************************************
	REfile.p.m
	rp_file			(RP_STORE)
	rp_file_str		('storeSDL')
*/
									RP_SHOWWIRE			= 0
									RP_SHOWPIX			= 1
									RP_EDIT				= 2
									RP_LIST				= 3
									RP_DELETE			= 4
									RP_STORE			= 5
									RP_STOREACTMODEL	= 6
									RP_STOREALL			= 7
									RP_RETRIEVE			= 8
/* 
	REstore.o.m
	ro_store_mode		(RO_STORE_RAYCAST)
*/
									RO_STORE_RAYCAST	= 0
									RO_STORE_RAYTRACE	= 1
									RO_STORE_WIRE		= 2
/*
	REshow.o.m
	ro_sho_xoffset 		($edittype)
	ro_sho_yoffset 		($edittype)
	ro_sho_type			(RO_SHO_PIX)
	ro_sho_scale		(FALSE)
*/
									RO_SHO_XOFF			= 20500
									RO_SHO_YOFF			= 20501
									RO_SHO_PIX			= 0
									RO_SHO_MASK			= 1
									RO_SHO_HEADER		= 2



/*
**************************************************************************
**                             R E N D E R								**
**************************************************************************
	RErender.p.m
	rp_render		(RP_RAYCAST)
	rp_render_str	('raycast')
*/
									RP_QUALITY			= 0
									RP_GLOBALPARAMS		= 1
									RP_TRIANGLES		= 2
									RP_RENDERWIRE		= 3
									RP_MODELERWIRE		= 4
									RP_RAYTRACE			= 5
									RP_RAYCAST			= 6
									RP_QUICKRND			= 7
									RP_CONTROL			= 8

/*** quality ***

	REquality.o.m
	ro_quality			(RO_MED)

	ro_subdiv_min		($edittype)
	ro_subdiv_max		($edittype)
	ro_crv_thresh		($edittype)

	ro_subdiv_u			($edittype)
	ro_subdiv_v			($edittype)

	ro_aa_minlevel		($edittype)
	ro_aa_maxlevel		($edittype)

	ro_aa_thresh		($edittype)
	ro_aa_width			($edittype)
	ro_aa_jitter		($edittype)
	ro_aa_smallobjs		(ON)

	ro_max_reflections	($edittype)
	ro_max_refractions	($edittype)
	ro_max_shadow_level	($edittype)

	(L/M/H)
*/

									RO_L_SUBDIV_MIN			= 20601
									RO_L_SUBDIV_MAX			= 20602
									RO_L_CRV_THRESH			= 20603
									RO_L_SUBDIV_U			= 20604
									RO_L_SUBDIV_V			= 20605
									RO_L_AA_MINLEVEL		= 20606
									RO_L_AA_MAXLEVEL		= 20607
									RO_L_AA_THRESH			= 20608
									RO_L_AA_WIDTH			= 20609
									RO_L_AA_JITTER			= 20610
									RO_L_MAX_REFLECTIONS	= 20611
									RO_L_MAX_REFRACTIONS	= 20612
									RO_L_MAX_SHADOW_LEVEL	= 20613
								
									RO_M_SUBDIV_MIN			= 20631
									RO_M_SUBDIV_MAX			= 20632
									RO_M_CRV_THRESH			= 20633
									RO_M_SUBDIV_U			= 20634
									RO_M_SUBDIV_V			= 20635
									RO_M_AA_MINLEVEL		= 20636
									RO_M_AA_MAXLEVEL		= 20637
									RO_M_AA_THRESH			= 20638
									RO_M_AA_WIDTH			= 20639
									RO_M_AA_JITTER			= 20640
									RO_M_MAX_REFLECTIONS	= 20641
									RO_M_MAX_REFRACTIONS	= 20642
									RO_M_MAX_SHADOW_LEVEL	= 20643

									RO_H_SUBDIV_MIN			= 20644
									RO_H_SUBDIV_MAX			= 20645
									RO_H_CRV_THRESH			= 20646
									RO_H_SUBDIV_U			= 20647
									RO_H_SUBDIV_V			= 20648
									RO_H_AA_MINLEVEL		= 20649
									RO_H_AA_MAXLEVEL		= 20650
									RO_H_AA_THRESH			= 20651
									RO_H_AA_WIDTH			= 20652
									RO_H_AA_JITTER			= 20653
									RO_H_MAX_REFLECTIONS	= 20654
									RO_H_MAX_REFRACTIONS	= 20655
									RO_H_MAX_SHADOW_LEVEL	= 20656
								

/*** global params ***

	REgblprms.o.m

	ro_restype		(RO_NTSC)
	ro_xres			($edittype)
	ro_yres			($edittype)

	ro_animate		(OFF)
	ro_startframe	($edittype)
	ro_endframe		($edittype)
	ro_byframe		($edittype)
	ro_fields		(OFF)

	ro_default_sun		(ON)
	ro_default_ambient	(ON)
	ro_lights		(ON)

	ro_frequency	($edittype)

	ro_geomsrc		(RO_GEOMSRC_MODELER)
	ro_pixout		(OFF)
	ro_pixname		($edittype)
	ro_matteout		(OFF)
	ro_mattename	($edittype)
	ro_record		(OFF)
	ro_quality		(RO_MED)
	ro_active		(OFF)
	ro_savegeom		(OFF)
	ro_textures		(ON)
	ro_subdiv		(RO_OBJECTS_SUBDIV)
	ro_background	(OFF)
	ro_flat			(OFF)
*/
									RO_GEOMSRC_MODELER	= 0
									RO_GEOMSRC_SDL		= 1
									RO_STARTFRAME		= 20682
									RO_ENDFRAME			= 20683
									RO_BYFRAME			= 20684

									RO_BOTHFIELDS		= 1
									RO_ODDFIELDS		= 2
									RO_EVENFIELDS		= 3

									RO_XRES				= 20685
									RO_YRES				= 20686
									RO_OBJECTS_SUBDIV	= 0
									RO_GLOBAL_SUBDIV	= 1

									RO_FREQUENCY		= 20687


/*** modeler wire ***

	REmdlwire.o.m
	ro_mdl_doubleline (RO_MDLWIRE_THIN)
*/

									RO_MDLWIRE_THIN		= 0
									RO_MDLWIRE_THICK	= 1
									RO_MDLWIRE_NORMAL	= 2


/*
**************************************************************************
**                             L I G H T  								**
**************************************************************************
	RElight.p.m
	rp_light		(RP_LIGHT_DEFAULT)
	rp_light_str	('default')
*/
									RP_LIGHT_LINK		= 0
									RP_LIGHT_UNLINK		= 1
									RP_LIGHT_DEFAULT	= 2
									RP_LIGHT_AREA		= 3
									RP_LIGHT_LINEAR		= 4
									RP_LIGHT_AMBIENT	= 5
									RP_LIGHT_DIRECTIONAL= 6
									RP_LIGHT_SPOT		= 7
									RP_LIGHT_POINT		= 8
									RP_LIGHT_EDIT		= 9
									RP_LIGHT_ILLUM		= 10
									RP_LIGHT_DEFLIST	= 11
/*** spot ***
	REspot.o.m

	ro_spot_intensity
	ro_spot_red
	ro_spot_green
	ro_spot_blue
	ro_spot_dirx
	ro_spot_diry	
	ro_spot_dirz
	ro_spot_spread
	ro_spot_dropoff
	ro_spot_shadows	(OFF)
	ro_spot_size
	ro_spot_mult
	ro_spot_offset
	ro_spot_minbias
	ro_spot_maxbias
	ro_spot_decay
*/
									RO_SPOT_INTENSITY	= 20800
									RO_SPOT_RED			= 20801
									RO_SPOT_GREEN		= 20802
									RO_SPOT_BLUE		= 20803
									RO_SPOT_DIRX		= 20804
									RO_SPOT_DIRY		= 20805
									RO_SPOT_DIRZ		= 20806
									RO_SPOT_SPREAD		= 20807
									RO_SPOT_DROPOFF		= 20808
									RO_SPOT_SIZE		= 20809
									RO_SPOT_MULT		= 20810
									RO_SPOT_OFFSET		= 20811
									RO_SPOT_MINBIAS		= 20812
									RO_SPOT_MAXBIAS		= 20813
									RO_SPOT_DECAY		= 20814
/*** linear ***
	RElinear.o.m

	ro_linear_intensity
	ro_linear_red
	ro_linear_green
	ro_linear_blue
	ro_linear_decay
	ro_linear_shadows (OFF)
*/
									RO_LINEAR_INTENSITY	= 20820
									RO_LINEAR_RED		= 20821
									RO_LINEAR_GREEN		= 20822
									RO_LINEAR_BLUE		= 20823
									RO_LINEAR_DECAY		= 20824
/*** ambient ***
	REambient.o.m

	ro_ambient_red
	ro_ambient_green
	ro_ambient_blue
	ro_ambient_ambientshade	
*/
									RO_AMBIENT_RED		= 20831
									RO_AMBIENT_GREEN	= 20832
									RO_AMBIENT_BLUE		= 20833
									RO_AMBIENT_AMBIENTSHADE= 20837
/*** directional ***
	REdirect.o.m

	ro_direct_intensity
	ro_direct_red
	ro_direct_green
	ro_direct_blue
	ro_direct_dirz
	ro_direct_diry	
	ro_direct_dirz
	ro_direct_shadows	(OFF)
*/
									RO_DIRECT_INTENSITY	= 20840
									RO_DIRECT_RED		= 20841
									RO_DIRECT_GREEN		= 20842
									RO_DIRECT_BLUE		= 20843
									RO_DIRECT_DIRX		= 20844
									RO_DIRECT_DIRY		= 20845
									RO_DIRECT_DIRZ		= 20846
/*** area ***
	REarea.o.m

	ro_area_intensity
	ro_area_red
	ro_area_green
	ro_area_blue
	ro_area_decay
	ro_area_shadows	(OFF)
*/
									RO_AREA_INTENSITY	= 20850
									RO_AREA_RED			= 20851
									RO_AREA_GREEN		= 20852
									RO_AREA_BLUE		= 20853
									RO_AREA_DECAY		= 20854
/*** point ***
	REpoint.o.m

	ro_point_intensity
	ro_point_red
	ro_point_green
	ro_point_blue
	ro_point_decay
	ro_point_shadows	(OFF)
*/
									RO_POINT_INTENSITY	= 20860
									RO_POINT_RED		= 20861
									RO_POINT_GREEN		= 20862
									RO_POINT_BLUE		= 20863
									RO_POINT_DECAY		= 20864

/*** default ***

	REdefault.o.m

	ro_defambient_red
	ro_defambient_green
	ro_defambient_blue
	ro_defambient_ambientshade	
*/
									RO_DEFAMBIENT_RED		= 20871
									RO_DEFAMBIENT_GREEN		= 20872
									RO_DEFAMBIENT_BLUE		= 20873
									RO_DEFAMBIENT_AMBIENTSHADE= 20877
/*
	ro_defdirect_intensity
	ro_defdirect_red
	ro_defdirect_green
	ro_defdirect_blue
	ro_defdirect_dirx
	ro_defdirect_diry	
	ro_defdirect_dirz
	ro_defdirect_shadows	(OFF)
*/
									RO_DEFDIRECT_INTENSITY	= 20880
									RO_DEFDIRECT_RED		= 20881
									RO_DEFDIRECT_GREEN		= 20882
									RO_DEFDIRECT_BLUE		= 20883
									RO_DEFDIRECT_DIRX		= 20884
									RO_DEFDIRECT_DIRY		= 20885
									RO_DEFDIRECT_DIRZ		= 20886

/*** edit ***
	Stats windows for each light on the picklist.
*/
	


/*
**************************************************************************
**                             S H A D E R								**
**************************************************************************
	REshader.p.m
	rp_shader		(RP_SHADER_NEW)
	rp_shader_str	('new')
*/
									RP_WS_EDGE_SELECT	= 0
									RP_SHADER_NEW		= 1
									RP_SHADER_LISTALL	= 2
									RP_SHADER_BROWSE	= 3
									RP_SHADER_EDIT		= 4
									RP_SHADER_CLOSE		= 5
									RP_SHADER_LISTPICKED= 6

/*** new shader ***
	Edwin editor.
*/
/*** list all ***
	Edwin lister.
*/
/*** browser ***
	Edwin browser.
*/
/*** edit ***
	Edwin editor.
*/



/*
**************************************************************************
**                             B A C K G R O U N D						**
**************************************************************************
	REback.p.m
	rp_background		(RP_BACKGND_COLOR)
	rp_background_str	('color')
*/
									RP_BACKGND_ATMOS	= 0
									RP_BACKGND_PROC		= 1
									RP_BACKGND_RAMP		= 2
									RP_BACKGND_COLOR	= 3
									RP_BACKGND_FILE		= 4

/*** color ***

	REcolor.o.m
	envoke the  Edwin ColorEditor, to modify values
	ro_backgnd_r	($edittype)
	ro_backgnd_g	($edittype)
	ro_backgnd_b	($edittype)
*/
									RO_BACKGND_R 		= 20700
									RO_BACKGND_G		= 20701
									RO_BACKGND_B 		= 20702


/*** file ***

	REbackfi.o.m
	ro_backgnd_by	($edittype)
	ro_backgnd_start($edittype)
	ro_backgnd_end	($edittype)
	ro_backgnd_sequence (TRUE)

	envoke the  Edwin Image Browser to get the filename.
*/
									RO_BACKGND_BY 		= 20720
									RO_BACKGND_START	= 20721
									RO_BACKGND_END 		= 20722

/*** ramp ***
	Talk to AP
*/

/*** procedural ***
	Get Somthing from Edwin Texture Editor.
*/

/*** atmospheric ***
	Undefined interface.
*/



/*
**************************************************************************
**                             F I L T E R        						**
**************************************************************************
	REfilter.p.m
	rp_filter		(RP_FLTR_CONVERT)
	rp_filter_str	('convert')
*/
										RP_HARRY	= 0
										RP_RESIZE	= 1
										RP_GAMMA	= 2
										RP_CONVERT	= 3

/* shared variables *
	ro_application		(RO_SINGLE)
*/
										RO_SINGLE				= 0
										RO_SEQUENCE				= 1

										RO_FILTER_START_FRAME	= 20101
										RO_FILTER_END_FRAME		= 20102
										RO_FILTER_BY_FRAME		= 20103

/*** resize ***
	REresize.opt.m
	ro_rsz_type				(RP_RSZ_PIX)
	ro_resize_resolution 	(RO_NTSC)
	ro_resize_y_resolution 	($edittype)
	ro_resize_y_resolution 	($edittype)
*/
										RP_RSZ_PIX				= 0
										RP_RSZ_MASK				= 1
										RP_RSZ_PIXMASK			= 3

										RO_RESIZE_X_RESOLUTION	= 20091
										RO_RESIZE_Y_RESOLUTION	= 20092

/*** harry ***
	REharry.opt.m
	ro_harry_mode		(RO_IRIS_TO_HARRY)
*/
										RO_IRIS_TO_HARRY		= 0
										RO_HARRY_TO_IRIS		= 1


/*** convert ***
	ro_filter_mult_red   (1000)
	ro_filter_mult_green (1000)
	ro_filter_mult_blue  (1000)
*/
										RO_GAMMA_R				= 20251
										RO_GAMMA_G				= 20252
										RO_GAMMA_B				= 20253

/*** convert ***
	ro_convert_mode		(RO_LIGHTNESS)
	ro_convert_output	(RO_EIGHT_BITS)
*/
										RO_LIGHTNESS			= 0
										RO_LUMINANCE			= 1
										RO_COMPLEMENT			= 2

										RO_EIGHT_BITS			= 0
										RO_TWENTY_FOUR_BITS		= 1


/*
**************************************************************************
**								M e n u									**
**************************************************************************
	REgoto.p.m
	rp_goto			(RP_EXIT)
	rp_goto_str		('exit')
*/
										RP_PAINT			= 0
										RP_MODEL			= 1
										RP_SCAN				= 2
										RP_FILM				= 3
										RP_PRINT			= 4
										RP_EXIT				= 5

