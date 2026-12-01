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
	Purpose:	WDL - Animation Level menu constants file
	Date:		Sun Dec 13 13:13:13 EDT 1989
	Author:		rak
*/

/*
 *  Anim Definition Names
 *	Each #define that begins with A_ refers to a animation main menu cell. Those
 *  that begin with AP_ refer to animation popup selections under a cell. Those
 *  that begin with AO_ refer to animation option selections under a popup cell.
 *  The constant declarations are grouped so all the popup selections 
 *  immediately follow the menu cell constant that they are related to.
 *  in the small comment just above each menu cell constant decl., the
 *  principal menu file, the associated popup and the WDL variables
 *  that take the named values are listed.  The form of the comment is:
 *		principle_menu_file.m
 *		popup_menu_file.m
 *		wdl_variable	(DEFAULT_VAL)
 *	All of the wdl_variables that take defaults are defined in wdlmod_vars.h
 *  All of the manifest constants in this file have to be duplicated in
 *  wdl_const.h
 */
 
/*
	ap_file			(AP_MRETRIEVE)
	ap_file_str		('retrieve')
*/

A_FILE			= 0
	AP_RETRIEVE		= 0
	AP_STORE		= 1
	AP_PRESERVE		= 2
	AP_REPLACE		= 3
	AP_STOREACTMODEL = 4
	AP_STOREALL		= 5
	AP_MRETRIEVE	= 6
	AP_LIST			= 7

/*
	AP_STORE parameters
	ao_store_objects	(AO_STORE_ALL)
*/

	AO_STORE_ALL		= 0
	AO_STORE_ACTIVE		= 1

/*
	AP_STORE parameters
	ao_store_param		(AO_STORE_ALL)

	AO_STORE_ALL				= 0
*/
	AO_STORE_GLOBAL_PARAM_CTRL	= 1
	AO_STORE_LOCAL_PARAM_CTRL	= 2

/*
	AP_STORE parameters
	ao_store_data_per_frame	(TRUE)
*/

/*
	AP_STORE parameters
	$edittype
*/

		AO_STORE_START	= 1385
		AO_STORE_END	= 1386
		AO_STORE_BY		= 1387
		
/*
	ap_param_tan		(AP_PARAM_TAN_SET)
	ap_param_tan_str	('set')
*/

/* Note the Anim level uses M_OBJTOOLS and M_CRVTOOLS */

/* These 2 popups only appear at the anim level
*  but they are defined in MOmenu.d
*	AP_PARAM_TAN_SET	= MP_SETUP_DIGIT instead in MOmenu.d
*	AP_PARAM_TAN_LOCK	= MP_DIGITIZE_MODE instead in MOmenu.d
*/
	
/*
	ao_lock_type		(AO_PARAM_TAN_LOCK)
*/
	AO_PARAM_TAN_LOCK	= 0
	AO_PARAM_TAN_UNLOCK	= 1

/*
	AP_PARAM_TAN_SET parameters
	ao_param_tan_set_method		(AO_PARAM_TAN_SET_SLIDER)
*/

		AO_PARAM_TAN_SET_SLIDER		= 0
		AO_PARAM_TAN_SET_KEYBD		= 1
	
/*
	ap_set			(AP_SETPARAM)
	ap_set_str		('param')
*/

A_SET			= 3
	AP_SET_TANGENT		= 30
	AP_SETMODELPATH		= 31
	AP_SETPARAM			= 32
	AP_SET_APPLY_PARAM	= 33
	AP_SET_UP_MDL_PATH	= 34

/*
	AP_SET_UP_MDL_PATH
	ao_set_up_hier
*/
	AO_SET_UP_HIER_ABOVE	= 0
	AO_SET_UP_HIER_NONE		= 1
/*
	AP_SET_UP_MDL_PATH
	ao_set_up_bank
*/
	AO_SET_UP_BANK_IN		= 0
	AO_SET_UP_BANK_OUT		= 1
/*
	AP_SET_UP_MDL_PATH
	ao_set_up_degrees (cell id)
	ao_set_up_by      (cell id)
*/
	AO_SET_UP_DEGREES	= 3450
	AO_SET_UP_BY		= 3451

/* 
	AP_SET_TANGENT
	ao_set_tan_type		(AO_TAN_AVG)
*/
	AO_TAN_AVG			= 0
	AO_TAN_LINEAR		= 1
	AO_TAN_EASE_IN		= 2
	AO_TAN_EASE_OUT		= 3
	AO_TAN_IN_OUT		= 4
	AO_TAN_GENERAL		= 5
	AO_TAN_BLEND		= 6
	AO_TAN_ZERO			= 7

/*
	AP_SETPARAM parameters
	ao_set_param		(AO_SET_GLOBAL_PARAM_CTRL)
*/
		AO_SET_ALL					= 0
		AO_SET_LOCAL_PARAM_CTRL		= 1
		AO_SET_GLOBAL_PARAM_CTRL	= 2

/*
	AP_SET_APPLY_PARAM parameters
	ao_set_apply_obj	(AO_SET_APPLY_ACTIVE)
*/
		AO_SET_APPLY_ACTIVE	= 0
		AO_SET_APPLY_SETS	= 1

/*	ao_set_obj			(AO_SET_ACTIVE)
*/
		AO_SET_ACTIVE		= 0
		AO_SET_SET			= 1

/*
	AP_SETMODELPATH parameters
	ao_set_time			(TRUE)
	$edittype
	ao_set_start
	ao_set_end
*/

/*
		AO_SET_ALL		= 0
*/
		AO_SET_START	= 3250
		AO_SET_END		= 3251

/*
	AP_SETANIMPIVOTS parameters
	ao_rot_pivot		(FALSE)
	ao_scale_pivot		(FALSE)
*/


/*
 *  The pick attributes have a different numbering scheme than the other
 *  buttons because it sets a mask.
 */

/*
	ap_pick			(AP_OBJECT)
	ap_pick_str		('obj')
*/

/* Note the same constants are also used in MOmenu.d */

A_PICK			= 4
	AP_NOTHING			= 0x0000
	AP_CVERTEX			= 0x0001
	AP_SCAFFOLD			= 0x0002
	AP_OBJECT			= 0x0004
	AP_CURRENT			= 0x0010
	AP_TEMPLATE			= 0x0020
	AP_ANYTHING			= 0x003F
	AP_EVERYTHING		= 0x0040
	AP_ASSEMBLY			= 0x0100
	AP_NAME				= 0x1000
	AP_EDIT_POINT		= 0x0800
	AP_CV_BY_TIME		= 0x0400
	AP_ANIM_CRV			= 0x0200
	
/*
	ap_animate		(AP_PLAYBACK)
	ap_animate_str	('playback')
*/

A_ANIMATE		= 6
	AP_PLAYBACK		= 60
	AP_VIEWFRAME	= 61

/*
	for use by the animation call by Quickrender
*/
	AP_QUICKRENDER	= 62

/*
	AP_ANIM_PLAYBACK parameters
	ao_playback_mode		(AO_PLAYNATURAL)
*/

		AO_PLAYNATURAL		= 0
		AO_PLAYFRMTIME		= 1
		AO_PLAYSLIDER		= 2

/*
	AP_ANIM_PLAYBACK parameters
	ao_playback_objecttype	(AO_PLAYBACK_ACTIVE)
*/

		AO_PLAYBACK_ALL		= 0
		AO_PLAYBACK_ACTIVE	= 1
		AO_PLAYBACK_SETS	= 2

/*
	AP_ANIM_PLAYBACK parameters
	ao_playback_paramtype	(AO_PLAYBACK_ALL)
*/

/*		AO_PLAYBACK_ALL			= 0		*/
		AO_PLAYBACK_GLOBAL_PARAM_CTRL	= 1
		AO_PLAYBACK_LOCAL_PARAM_CTRL	= 2

/*
	AP_ANIM_PLAYBACK parameters
	ao_playback_hierarchy		(AO_HIER_NONE)

		AO_HIER_NONE	= 0
		AO_HIER_ABOVE	= 1
		AO_HIER_BELOW	= 2
		AO_HIER_BOTH	= 3
*/

/*
	AP_ANIM_PLAYBACK parameters
	ao_playback_fast		(TRUE)
*/

/*
	AP_ANIM_PLAYBACK parameters
	ao_playback_rangefrom	(AO_FROMPROMPT)
*/

		AO_FROMPROMPT	= 0
		AO_FROMOPTMENU	= 1
		AO_FROMALL		= 2

/*
	AP_ANIM_PLAYBACK parameters
	$edittype
*/

		AO_PLAYBACK_STARTFRAME	= 6000
		AO_PLAYBACK_ENDFRAME	= 6001
		AO_PLAYBACK_SKIPBY		= 6002

/*
	ap_copy		(AP_COPY_OBJECT)
	ap_copy_str	('object')
*/

A_COPY	= 7
	AP_COPY_OBJECT		= 70
	AP_COPY_ANIMCURVES	= 71
	AP_COPY_SINGLECRV	= 72

/*
	AP_COPY_OBJECT parameters
	ao_copy_params		(AO_COPY_ALL)
*/

		AO_COPY_ALL					= 0
		AO_COPY_GLOBAL_PARAM_CTRL	= 1
		AO_COPY_LOCAL_PARAM_CTRL	= 2

/*
	AP_COPY_OBJECT parameters
	ao_copy_group		(TRUE)
	ao_copy_type		(AO_AS_COPY)
*/

		AO_AS_COPY		= 0
		AO_AS_INSTANCE	= 1

/*
	AP_COPY_OBJECT parameters
	ao_copy_hierarchy		(AO_HIER_BOTH)
*/

		AO_HIER_NONE	= 0
		AO_HIER_ABOVE	= 1
		AO_HIER_BELOW	= 2
		AO_HIER_BOTH	= 3

/*
	AP_COPY_OBJECT parameters
	$edittype
*/

		AO_CPOBJXLATEX	= 7000
		AO_CPOBJXLATEY	= 7001
		AO_CPOBJXLATEZ	= 7002
		AO_CPOBJSCALEX	= 7003
		AO_CPOBJSCALEY	= 7004
		AO_CPOBJSCALEZ	= 7005
		AO_CPOBJROTATEX	= 7006
		AO_CPOBJROTATEY	= 7007
		AO_CPOBJROTATEZ	= 7008
		AO_CPOBJNUMBER	= 7009
		AO_CPOBJOFFSET	= 7010

/*
	AP_COPY_ANIMCURVES parameters
	ao_cp_crvs_src		(AO_PICK_OBJS)
	ao_cp_crvs_dest		(AO_PICK_OBJS)
*/

		AO_PICK_OBJS	= 0
		AO_PICK_CVS		= 1
		AO_PICK_CAMERAS	= 2

/*
	AP_COPY_ANIMCURVES
	ao_copy_crvs_hierarchy		(AO_HIER_BOTH)

		AO_HIER_NONE	= 0
		AO_HIER_ABOVE	= 1
		AO_HIER_BELOW	= 2
		AO_HIER_BOTH	= 3

	AP_COPY_ANIMCURVES parameters
	ao_copy_crvs_params				(AO_COPY_ALL)

		AO_COPY_ALL					= 0
		AO_COPY_GLOBAL_PARAM_CTRL	= 1
		AO_COPY_LOCAL_PARAM_CTRL	= 2
*/

/*
	AP_COPY_ANIMCURVES parameters
	$edittype
*/

		AO_CPCRVXLATEX	= 7200
		AO_CPCRVXLATEY	= 7201
		AO_CPCRVXLATEZ	= 7202
		AO_CPCRVSCALEX	= 7203
		AO_CPCRVSCALEY	= 7204
		AO_CPCRVSCALEZ	= 7205
		AO_CPCRVROTATEX	= 7206
		AO_CPCRVROTATEY	= 7207
		AO_CPCRVROTATEZ	= 7208
		AO_CPCRVOFFSET	= 7209

/*
	AP_COPY_SINGLECRV parameters
	ao_copy_use_param_offset	(AO_COPY_OPT_MENU)
*/

		AO_COPY_DEFAULT		= 0
		AO_COPY_OPT_MENU	= 1

/*
	AP_COPY_SINGLECRV parameters
	$edittype
*/

		AO_CPSNGCRVPARAM_OFFSET	= 7300
		AO_CPSNGCRVTIME_OFFSET	= 7301

/*
	ap_delete		(AP_DELACT)
	ap_delete_str	('active')
*/

A_DELETE		= 8
	AP_DELANIMCVS		= 80
	AP_DELACTCRVS		= 81
	AP_DELANIMCRVS		= 82
	AP_DELWIND			= 83
	AP_DELACT			= 84
	AP_DELOBJ			= 85
	AP_DELALL			= 86

/*
	AP_DELANIMCRVS parameters
	ao_del_objects	(AO_DEL_ACTIVE)
*/

	AO_DEL_ALL		= 0
	AO_DEL_ACTIVE	= 1
	AO_DEL_SETS		= 2

/*
	AP_DELANIMCRVS parameters
	ao_del_params	(AO_DEL_ALL)

	AO_DEL_ALL		= 0
*/
	AO_DEL_GLOBAL_PARAM_CTRL	= 1
	AO_DEL_LOCAL_PARAM_CTRL		= 2

/* AP_DELWIND parameter - see also MO_DELWIND parameters in MOmenu.d */

	AO_ANIMGRAPHS   = 814

/*
	ap_animwinds		(AP_GRAPHS)
	ap_animwinds_str	('graphs')
*/

/*
	ap_timetools		(AP_NEW_LEVEL)
	ap_timetools_str	('warp')
*/

A_TIME_TOOLS	= 13
	AP_NEW_LEVEL	= 130
	AP_TIME_SCALE	= 131
	AP_TIME_CYCLE	= 132
	AP_TIME_USE_RESULT = 133
	AP_PATH_BTWNS	= 134
	AP_PATH_CONNECT = 135
	AP_LAST_FRAMES	= 136
	AP_RANDOMIZE_CV = 137
	AP_SET_SPRING_MESH = 138
	AP_WORLD_TO_LOCAL_TIME = 139

/*
	AP_NEW_LEVEL parameters
	ao_new_level_objects		(AO_TIME_ACTIVE)

		AO_TIME_ALL		= 0
		AO_TIME_ACTIVE	= 1
		AO_TIME_SETS	= 2
*/

/*
	AP_NEW_LEVEL parameters
	ao_new_level_params		(AO_TIME_ALL)

		AO_TIME_ALL					= 0
*/
		AO_TIME_GLOBAL_PARAM_CTRL	= 1
		AO_TIME_LOCAL_PARAM_CTRL	= 2

/*
	AP_NEW_LEVEL parameters
	ao_new_level_range	(AO_TIME_ALL)

		AO_TIME_ALL		= 0
		AO_FROMOPTMENU	= 1
*/

/*
	AP_NEW_LEVEL parameters
	$edittype
*/

		AO_NEW_LEVEL_START	= 1226
		AO_NEW_LEVEL_END	= 1227

/*
	AP_TIME_SCALE parameters
	ao_scale_objects		(AO_TIME_ACTIVE)

		AO_TIME_ALL		= 0
		AO_TIME_ACTIVE	= 1
*/

/*
	AP_TIME_SCALE parameters
	ao_scale_params		(AO_TIME_ALL)

		AO_TIME_ALL					= 0
		AO_TIME_GLOBAL_PARAM_CTRL	= 1
		AO_TIME_LOCAL_PARAM_CTRL	= 2
*/

/*
	AP_TIME_SCALE parameters
	ao_scale_range	(AO_TIME_ALL)

		AO_TIME_ALL		= 0
		AO_FROMOPTMENU	= 1
*/


/* AP_TIME_CYCLE parameters
	$edittype
*/
	AO_CYCLE_START	= 1380
	AO_CYCLE_END	= 1381
	AO_CYCLE_BTWN	= 1382
	AO_CYCLE_NUMBER = 1383
	AO_CYCLE_PASTE	= 1384

/*
	AP_TIME_USE_RESULT parameters
	$ edittype
*/
		AO_USE_RES_START	= 1330
		AO_USE_RES_END		= 1331
		AO_USE_RES_BY		= 1332


/*
	AP_TIME_SCALE parameters
	$edittype
*/

		AO_SCALE_START	= 1340
		AO_SCALE_END	= 1341
		AO_SCALE_TIME	= 1342

A_ANIMWINDS		= 14
	AP_GRAPHS		= 140
	AP_PARAM_CNTRL	= 141
	AP_TIME_LINE	= 142
	AP_ANIM_STATS	= 143
	AP_MDL_STATS	= 144

/*
	AP_GRAPHS parameters
	ao_graphs_param		(AO_GRAPHS_GLOBAL_PARAM_CTRL)
*/

	AO_GRAPHS_ALL				= 0
	AO_GRAPHS_GLOBAL_PARAM_CTRL	= 1
	AO_GRAPHS_LOCAL_PARAM_CTRL	= 2

	AO_GRAPHS_RESULT_ON		= 1
	AO_GRAPHS_RESULT_OFF	= 0

/*
	AP_GRAPHS parameters
	ao_graphs_hierarchy		(AO_HIER_NONE)

		AO_HIER_NONE	= 0
		AO_HIER_ABOVE	= 1
		AO_HIER_BELOW	= 2
		AO_HIER_BOTH	= 3
*/

/*
	AP_GRAPHS parameters
	ao_graphs_graphs		(AO_GRAPHS_NEW)
*/

	AO_GRAPHS_APPEND	= 0
	AO_GRAPHS_NEW		= 1

/*
	AP_GRAPHS parameters
	ao_graphs_number		(AO_GRAPHS_ONE_PER_PARAM)
*/

	AO_GRAPHS_ONE_PER_PARAM		= 0
	AO_GRAPHS_ONE_PER_OBJECT	= 1
	AO_GRAPHS_ALL_IN_ONE		= 2

/*
	AP_GRAPHS parameters
	ao_graphs_xrange		(AO_GRAPHS_ALL)
	ao_graphs_yrange		(AO_GRAPHS_ALL)

	AO_GRAPHS_ALL		= 0
*/
	AO_GRAPHS_OPT_MENU	= 1

/*
	AP_GRAPHS parameters
	$edittype
*/

		AO_GRAPHS_XMIN	= 1220
		AO_GRAPHS_YMIN	= 1221
		AO_GRAPHS_XMAX	= 1222
		AO_GRAPHS_YMAX	= 1223
		AO_GRAPHS_XINC	= 1224
		AO_GRAPHS_YINC	= 1225
		
/*
	AP_TIME_LINE parameters
	ao_time_line_objects		(AO_TIME_ACTIVE)	
*/

		AO_TIME_ALL		= 0
		AO_TIME_ACTIVE	= 1
		AO_TIME_SETS	= 2
		
/*
	AP_TIME_LINE parameters
	ao_time_line_params		(AO_TIME_ALL)

		AO_TIME_ALL					= 0
 		AO_TIME_GLOBAL_PARAM_CTRL	= 1
 		AO_TIME_LOCAL_PARAM_CTRL	= 2
*/

/*
	AP_RANDOMIZE_CV parameters
	$edittype
*/
		AO_RANDOMIZE_CV_XMIN =  1372
		AO_RANDOMIZE_CV_XMAX =  1374
		AO_RANDOMIZE_CV_YMIN =  1376
		AO_RANDOMIZE_CV_YMAX =  1378

/*
	AP_RANDOMIZE_CV parameters
	ao_randomize_cv_xmin	(AO_COPY_OPT_MENU)
*/
		AO_RANDOMIZE_REL	= 0
		AO_RANDOMIZE_PROP	= 1

