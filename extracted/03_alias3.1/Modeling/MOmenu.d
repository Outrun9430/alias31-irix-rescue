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
	Purpose:	WDL - Modeling Level menu constants file
	Date:		Mon Jun  9 13:28:46 EDT 1986
	Author:		rak
*/

/*
 *  Modeling Definition Names
 *	Each #define that begins with M_ refers to a modeling main menu cell. Those
 *  that begin with MP_ refer to modeling popup selections under a cell. Those
 *  that begin with MO_ refer to modeling option selections under a popup cell.
 *  The constant declarations are grouped so all the popup selections 
 *  immediately follow the menu cell constant that they are related to.
 *  in the small comment just above each menu cell constant decl., the
 *  principal menu file, the associated popup and the WDL variables
 *  that take the named values are listed.  The form of the comment is:
 *		principle_menu_file.m
 *		popup_menu_file.m
 *		wdl_variable	(DEFAULT_VAL)
 *	All of the wdl_variables that take defaults are defined in wdl_vars.h
 */

/*
	generally useful constants
*/

POP			= 0
OPT			= 1

/*
	the following define is used to refresh the stats layer from the
	sys_config.m file.
*/

M_REFRESH_STATS	= 20

/*
	mp_file			(MP_RETRIEVE)
	mp_file_str		('retrieve')
*/

M_FILE			= 0
	MP_LIST				= 0
	MP_STOREACTMODEL	= 1
	MP_STOREALL			= 2
	MP_RETRIEVE			= 3
	MP_GETPARAM			= 4
	MP_DEBUG			= 5
	MP_INTDEBUG			= 6
	MP_STOREPARAM		= 7
	MP_STORESELECT		= 8
	MP_RETRIEVEPARAM	= 9
	MP_RETRIEVEPIX		= 10
	MP_PLOT				= 11
	MP_SAVESCREEN		= 12
	MP_COUNTER			= 13
	MP_LUMPY			= 14
	MP_OUTPUTSLA		= 15
	MP_MACHECK			= 16
	MP_HIGH_GEOM		= 17
	MP_VERBOSE			= 18
	MP_SCRIPT			= 19
	MP_COLOURS			= 20

/*
	MP_RETRIEVE parameters
	mo_keepwin				(FALSE)
	$edittype
	mo_retrieve_scale
*/

	MO_RETRIEVE_SCALE	= 1106


/*
	MP_STOREACTMODEL / MP_STOREALL parameters
	mo_file_format				(MO_WIRE)
*/

		MO_WIRE		= 0
		MO_IGES		= 1
		MO_DES		= 2
		MO_VDA		= 3
		MO_DXF		= 4
		MO_BYU		= 5

/*
	MP_STOREACTMODEL / MP_STOREALL parameters
	mo_iges_option_0			(MO_IGES_BSPLINE)
*/

		MO_IGES_BSPLINE		= 0
		MO_IGES_PARAMETRIC	= 1

/*
	MP_STOREACTMODEL / MP_STOREALL parameters
	mo_iges_option_1			(MO_PRESERVE_SURF)
*/

		MO_PRESERVE_SURF	= 0
		MO_SURF_TO_CURVES	= 1

/*
	MP_STOREACTMODEL / MP_STOREALL parameters
	mo_iges_option_2			(MO_TRIMMED_SURF)
*/

		MO_TRIMMED_SURF	= 0
		MO_BOUNDED_SURF	= 1

/*
	MP_STOREACTMODEL / MP_STOREALL parameters
	mo_vda_option			(MO_DEFAULT_HDR)
*/

		MO_DEFAULT_HDR	= 0
		MO_CHANGE_HDR	= 1

/*
	MP_STOREACTMODEL / MP_STOREALL parameters
	mo_des_option			(MO_METRIC)
*/

		MO_METRIC	= 0
		MO_ENGLISH	= 1

/*
	MP_STOREACTMODEL / MP_STOREALL parameters
	mo_dxf_option			(MO_3DOUTPUT)
*/

		MO_3DOUTPUT	= 0
		MO_2DVIEWS	= 1

/*
	MP_STOREACTMODEL / MP_STOREALL parameters
	$edittype
	mo_store_scale
*/
	MO_STORE_SCALE	= 1107

/*
	MP_STOREALL parameters
	mo_file_shaders  (MO_FILE_SHADERS_REF)
*/

	MO_FILE_SHADERS_ALL	= 1104
	MO_FILE_SHADERS_REF	= 1105

/*
	MP_STORESELECT parameters
	mo_store_select_scope	(MO_ACTIVE)
*/

	MO_STORE_ALL		= 0
	MO_STORE_ACTIVE		= 1

/*
	MP_STORESELECT parameters
	mo_store_select_anim	(TRUE)
	mo_store_model			(TRUE)
	mo_store_attributes		(TRUE)
*/

/*
	MP_STOREPARAM parameters
	mo_store_param_trans_x	(TRUE)
	mo_store_param_trans_y	(TRUE)
	mo_store_param_trans_z	(TRUE)
	mo_store_param_rotate_x	(TRUE)
	mo_store_param_rotate_y	(TRUE)
	mo_store_param_rotate_z	(TRUE)
	mo_store_param_scale_x	(TRUE)
	mo_store_param_scale_y	(TRUE)
	mo_store_param_scale_z	(TRUE)
*/

/*
	MP_PLOT parameters
	Modeling/ui/MOfile.p.m
	Modeling/ui/MOplot.o.m
	mo_plot_scope		(MO_PLOT_ALL)
*/

		MO_PLOT_ALL		= 0
		MO_PLOT_ACTIVE	= 1

/*
	MP_PLOT parameters
	Modeling/ui/MOfile.p.m
	Modeling/ui/MOplot.o.m
	mo_plot_border		(TRUE)
*/

/*
	MP_PLOT parameters
	Modeling/ui/MOfile.p.m
	Modeling/ui/MOplot.o.m
	mo_plot_scale		(MO_PLOT_RELATIVE)
*/

		MO_PLOT_RELATIVE	= 0
		MO_PLOT_RATIO		= 1

/*
	MP_PLOT parameters
	Modeling/ui/MOfile.p.m
	Modeling/ui/MOplot.o.m
	mo_plot_units			(MO_PLOT_CENTIMETERS)
*/

		MO_PLOT_CENTIMETERS	= 0
		MO_PLOT_INCHES		= 1

/*
	MP_PLOT parameters
	Modeling/ui/MOfile.pop.m
	Modeling/ui/MOplot.opt.m
	$edittype
	mo_plot_world_space
	mo_plot_plot_space
	mo_plot_xoffset
	mo_plot_yoffset
*/

	MO_PLOT_WORLD_SPACE	= 1100
	MO_PLOT_PLOT_SPACE	= 1101
	MO_PLOT_XOFFSET		= 1102
	MO_PLOT_YOFFSET		= 1103

	MO_DBG_FLOAT		= 9901
	MO_DBG_INT			= 9902

/*
	MP_OUTPUTSLA parameters
	Modeling/ui/MOfile.p.m
	Modeling/ui/MOsla.o.m
	mo_sla_absolute		(FALSE)
	mo_sla_center		(FALSE)
	mo_sla_ascii		(FALSE)
*/

/*
	MP_OUTPUTSLA parameters
	Modeling/ui/MOfile.p.m
	Modeling/ui/MOsla.o.m
	mo_sla_target		(MO_INCHES)
*/

/*
	MP_OUTPUTSLA parameters
	Modeling/ui/MOfile.p.m
	Modeling/ui/MOsla.o.m
	$edittype
	mo_sla_abs_scale	(MO_SLA_ABS_DEFAULT)
	mo_sla_rel_scale	(MO_SLA_REL_DEFAULT)
	mo_sla_vat_size		(MO_SLA_VAT_DEFAULT)

	NOTE: since these float edit cells use 2 decimal places you have
	to divide the following numbers by 100 to get the actual default
	value
*/

	MO_SLA_ABS_SCALE	= 1200
	MO_SLA_REL_SCALE	= 1201
	MO_SLA_VAT_SIZE		= 1202

	MO_SLA_ABS_DEFAULT	= 100		/* default really 1.00 */
	MO_SLA_REL_DEFAULT	= 2500		/* default really 25.00 */
	MO_SLA_VAT_DEFAULT	= 900		/* default really 9.00 */

/*
	mp_objtools		(MP_PRIMITVE)
	mp_objtools_str	('prim')
*/

M_OBJTOOLS		= 1
	MP_INSERT			= 23
	MP_OFFSET			= 22
	MP_GEOM_MEASURE		= 21
	MP_PRIMITIVE		= 19
	MP_END_TAN			= 18
	MP_TEXT				= 17
	MP_GROUP			= 16
	MP_UNGRP			= 15
	MP_COPY				= 14
	MP_REVERSE_DIR		= 13
	MP_ATTACH			= 12
	MP_DETACH			= 11
	MP_UNATTACH			= 20
	MP_CLOSE			= 10
	MP_INSTANT_TEXT		= 24
	MP_ASSEMBLE         = 25
	MP_EDIT_ASSEMBLY    = 26
	MP_DISASSEMBLE      = 27
/*
	MP_UNGRP parameters
	mo_ungrp_xform (MO_KEEP_XFORM_OFF)
*/
		MO_KEEP_XFORM_ON	= 1501
		MO_KEEP_XFORM_OFF	= 1502
		MO_COLLAPSE			= 1503

/*
	MP_GRP parameters
	mo_grp_type	(MO_GROUP_HIER)
*/
		MO_GROUP_HIER	= 1601
		MO_GROUP_SET	= 1602

/*
    MP_ASSEMBLE parameters
    mo_assemble_type        (MO_ASSEMBLE_SET)
    mo_assemble_members     (MO_ASSEMBLE_MULTI)
*/
    MO_ASSEMBLE_SET         = 1701
    MO_ASSEMBLE_CLUSTER     = 1702
    MO_ASSEMBLE_MULTI       = 1703
    MO_ASSEMBLE_EXCLUSIVE   = 1704

/*
	MP_PRIMITIVE parameters
	mo_prim_type		(CUBE)
*/

		MO_CUBE			= 190
		MO_CIRCLE		= 191
		MO_CONE			= 192
		MO_CYLINDER		= 193
		MO_SPHERE		= 194
		MO_PLANE		= 195

/*
	MP_PRIMITIVE parameters
	mo_prim_caps (0) - the actual values are numeric.
	$edittype
*/

		MO_SECTIONS		= 1900
		MO_SWEEP		= 1901

/*
	MP_OBJLIGHT parameters
	mo_light_type		(MO_POINT)
*/

		MO_POINT	= 180
		MO_SUN		= 181
		MO_SPOT		= 182
		MO_LINE		= 183

/*
	MP_OBJLIGHT parameters
	mo_light_window		(FALSE)
*/

/*
	MP_OBJLIGHT parameters
	$edittype
*/

		MO_INTENSITY	= 1800
		MO_DECAY		= 1801
		MO_LIGHTR		= 1802
		MO_LIGHTG		= 1803
		MO_LIGHTB		= 1804
		MO_CUTOFF		= 1805
		MO_DROPOFF		= 1806
		MO_LIGHT_DIRX	= 1807
		MO_LIGHT_DIRY	= 1808
		MO_LIGHT_DIRZ	= 1809

/*
	MP_COPY parameters
	mo_copy_type		(MO_AS_COPY)
*/

		MO_AS_COPY		= 140
		MO_AS_INSTANCE	= 141

/*
	MP_COPY parameters
	$edittype
*/

		MO_XLATEX		= 1400
		MO_XLATEY		= 1401
		MO_XLATEZ		= 1402
		MO_SCALEX		= 1403
		MO_SCALEY		= 1404
		MO_SCALEZ		= 1405
		MO_ROTATEX		= 1406
		MO_ROTATEY		= 1407
		MO_ROTATEZ		= 1408
		MO_SHEARXA		= 1409
		MO_SHEARXB		= 1410
		MO_SHEARYA		= 1411
		MO_SHEARYB		= 1412
		MO_SHEARZA		= 1413
		MO_SHEARZB		= 1414
		MO_CPYNUMBER	= 1415

/*
	MP_REVERSE_DIR parameters
	mo_reverse_dir		(MO_REV_BOTH)
*/

		MO_REV_BOTH		= 130
		MO_REV_U		= 131
		MO_REV_V		= 132
		MO_SWAP_UV		= 133

/*
	MP_CLOSE parameters
	MOobjtoo.p.m
	MOclose.o.m
	mo_close_fudge		
*/

		MO_CLOSE_FUDGE		= 1099

/*
	MP_OFFSET parameters
	MOobjtoo.p.m
	MOoffset.o.m
*/

		MO_OFFSET_SUBDIV	= 2210
		MO_OFFSET_DENSITY	= 2211
		MO_OFFSET_DIST		= 2212
		MO_OFFSET_TOLRNC	= 2213
		MO_OFF_DISP_DENSITY	= 2214

/*
	MP_ATTACH parameters
	mo_attach_with_move		(FALSE)
*/

		MO_FILLET		 		= 120
		MO_FIT			 		= 121
		MO_FILLET_BIAS	 		= 122
		MO_SEAM_WEIGHT	 		= 123
		MO_ATTACH		 		= 124
		MO_ATT_TANGENT			= 125
		MO_ATT_CONNECT			= 126
		MO_ATTACH_INSERT_POS	= 127

/*
	MP_DETACH parameters
	mo_detach_break			(TRUE)
	mo_detach_break_type	(MO_BREAK_DUP)
	mo_detach_keep			(FALSE)
*/

		MO_BREAK_DUP	 = 110
		MO_BREAK_BEFORE	 = 111
		MO_BREAK_AFTER	 = 112

/*
	MP_END_TAN parameters
	mo_start_u_tan		(MO_STATIC)
*/

		MO_STATIC		= 201
		MO_AUTO			= 202
		MO_FREE			= 203

/*
	mp_crvtools		(MP_NEWCRV)
	mp_crvtools_str	('new')
*/

M_CRVTOOLS		= 2
	MP_THINCRV		= 29

	/* NOTE: Animation also uses this constant! */
	MP_DIGITIZE_MODE= 28

	MP_NEWCRV		= 27
	MP_ADDCRV		= 26
	MP_FIT_BSPLINE	= 25
  	MP_ADJINT		= 24
	MP_WEIGHT		= 23
	MP_INSTANT_WEIGHT	= 30
	MP_WADJUST		= 22
	MP_DUPLCRV		= 21
	MP_INST_DUPLCRV = 31

	/* NOTE: Animation also uses this constant! */
	MP_SETUP_DIGIT	= 20
  
 
  /*
  	MP_ADJINT parameters
  	Modeling/MOadjint.p.m
  	mo_modificn (MO_MODIFICN_GLOBAL)
  */
  
  		MO_MODIFICN_GLOBAL = 292 
  		MO_MODIFICN_LOCAL = 293
  		MO_MODIFICN_NONE = 294
  /*
  	MP_ADJINT parameters
  	Modeling/MOadjint.p.m
  	mo_intpt (MO_INTPT_VIEW)
  */
  
  		MO_INTPT_MANBASE 	= 295 
  		MO_INTPT_MANTARG 	= 296 
  		MO_INTPT_VIEW 		= 297
		MO_INTPT_CLOSEST 	= 298

  /* note 299 is used below */
  /*
  	MP_ADJINT parameters
  	Modeling/MOadjint.p.m
 	mo_segseln (MO_AUTO)
  */
  
 		MO_SEGSELN_MANUAL	= 2990
 		MO_SEGSELN_AUTO		= 2991
 		MO_SEGSELN_ENTIRE	= 2992
 
  /*
  	MP_ADJINT parameters
  	Modeling/MOadjint.p.m
  	mo_startmod (MO_STARTMOD_TANFIXED)
  */
  
  		MO_STARTMOD_FREE		= 2993
  		MO_STARTMOD_FIXED		= 2994
  		MO_STARTMOD_TANFIXED	= 2995
  /*
  	MP_ADJINT parameters
  	Modeling/MOadjint.p.m
  	mo_endmod (MO_ENDMOD_TANFIXED)
  */
  
  		MO_ENDMOD_FREE		= 2996
  		MO_ENDMOD_FIXED		= 2997
  		MO_ENDMOD_TANFIXED	= 2998

  /*
  	MP_ADJINT parameters
  	Modeling/MOadjint.p.m
  	mo_keeporig (MO_KEEPORIG_OFF)
  */
  
  		MO_KEEPORIG_ON 	= 299
  		MO_KEEPORIG_OFF = 2999
 
  /*
  	MP_THINCRV parameters
  	Modeling/MOthincrv.p.m
  	mo_thincrvtol - default of 500 copied from curve fit tolerance 
  */

		MO_THINCRV_TOL  = 2901

  /*
  	MP_THINCRV parameters
  	Modeling/MOthincrv.p.m
  	mo_thincrv_keeporig (MO_THINCRV_KEEPORIG_OFF)
  */

		MO_THINCRV_KEEPORIG_ON = 	2902
		MO_THINCRV_KEEPORIG_OFF = 	2903

  /*
  	MP_THINCRV parameters
  	Modeling/MOthincrv.p.m
  	mo_thinfactor  (1.0)
  */

		MO_THINFACTOR 	= 2904

/*
	MP_NEWCRV & MP_ADDCRV parameters
	Modeling/MOcrvtoo.p.m
	Modeling/MOnewcrv.o.m
	Modeling/MOaddcrv.o.m
	mo_geometry_type		(MO_BSPLINE)
*/

		MO_BSPLINE	= 270
		MO_CARDINAL	= 271
		MO_LINEAR	= 272
		MO_POLYGON	= 273

/*
	MP_NEWCRV & MP_ADDCRV parameters
	Modeling/MOcrvtoo.p.m
	Modeling/MOnewcrv.o.m
	Modeling/MOaddcrv.o.m
	mo_construct_mode		(MO_CV)
*/

		MO_CV		= 280
		MO_EDIT_PT	= 281

/*
	MP_EVALTOOLS parameters
	Modeling/MOhighlight.o.m
*/
		MO_HLADAPT		= 2010

/*
	MP_NEWCRV & MP_ADDCRV parameters
	mo_beep_mode		(FALSE)
	mo_sticky_mode		(FALSE)
*/

/*
	MP_AGSPLINE parameters
	Modeling/MOcrvtoo.p.m
	Modeling/MOagspline.o.m
	mo_end_condition		(MO_END_CIRCLE)
*/

		MO_END_CIRCLE	= 0
		MO_END_CUBIC	= 1
		MO_END_SPECIFY	= 2

/*
	MP_AGSPLINE parameters
	Modeling/MOcrvtoo.p.m
	Modeling/MOfitspl.o.m
	mo_temp_fit_start_utan_x - edittype
	mo_temp_fit_start_utan_y - edittype
	mo_temp_fit_start_utan_z - edittype
	mo_temp_fit_end_utan_x - edittype
	mo_temp_fit_end_utan_y - edittype
	mo_temp_fit_end_utan_z - edittype
	mo_temp_fit_start_vtan_x - edittype
	mo_temp_fit_start_vtan_y - edittype
	mo_temp_fit_start_vtan_z - edittype
	mo_temp_fit_end_vtan_x - edittype
	mo_temp_fit_end_vtan_y - edittype
	mo_temp_fit_end_vtan_z - edittype
*/

		MO_FIT_START_UTAN_X				= 2103
		MO_FIT_START_UTAN_Y				= 2104
		MO_FIT_START_UTAN_Z				= 2105

		MO_FIT_END_UTAN_X				= 2106
		MO_FIT_END_UTAN_Y				= 2107
		MO_FIT_END_UTAN_Z				= 2108

		MO_FIT_START_VTAN_X				= 2109
		MO_FIT_START_VTAN_Y				= 2110
		MO_FIT_START_VTAN_Z				= 2111

		MO_FIT_END_VTAN_X				= 2112
		MO_FIT_END_VTAN_Y				= 2113
		MO_FIT_END_VTAN_Z				= 2114

/*
	MP_AGSPLINE parameters
	Modeling/MOcrvtoo.p.m
	Modeling/MOagspline.o.m
	mo_fit_type		(MO_CUBIC_FIT)
*/

		MO_CUBIC_FIT	= 0
		MO_CUBIC_INTERP	= 1
		MO_FIT_OFF		= 2

/*
	MP_AGSPLINE parameters
	Modeling/MOcrvtoo.p.m
	Modeling/MOfitspl.o.m
	mo_temp_fit_tol - edittype
*/

		MO_FIT_TOL				= 2011

/*
	MP_AGSPLINE parameters
	Modeling/MOcrvtoo.p.m
	Modeling/MOagspline.o.m
	mo_knot_spacing		(MO_UNIFORM)
*/

		MO_UNIFORM				= 0
		MO_CHORD_LENGTH 		= 1

/*
	MP_DUPL_CRV parameters
	Modeling/MOcrvtoo.p.m
	Modeling/MOdplcrv.o.m
	mo_dupl_fit_tol		(MO_UNIFORM)
*/

		MO_DUPL_FIT_TOL			= 2101
		MO_CHORD_HT_RATIO		= 2102

/*
	MP_WEIGHT parameters
	Modeling/MOcrvtoo.p.m
	Modeling/MOweight.o.m
	mo_weight_increment		(1)
*/

		MO_SOFT		= 230
		MO_MEDIUM	= 231
		MO_HARD		= 232
		MO_WEIGHT_INCREMENT		= 230

/*
	mp_buildsurf		(MP_PATCH)
	mp_buildsurf_str	('patch')
*/

M_BUILDSURF		= 3
	MP_PATCH			= 36
	MP_BOUNDARY			= 35
	MP_FACE				= 34
	MP_SKIN				= 32
	MP_EXTRUDE			= 31
	MP_REVOLVE			= 30

/*
	MP_PATCH parameters
*/

		MO_RULED_SURF		= 360

/*
	MP_PATCH parameters
	Modeling/ui/MOpatch.o.m
	mo_patch_type		(MO_PARAM_BASED)
*/

		MO_PARAM_BASED		= 400
		MO_ARCLEN_BASED		= 401

/*
	MP_PATCH parameters
	Modeling/ui/MOpatch.o.m
	mo_patch_geom_type		(MO_CUBIC_PATCH)
*/

		MO_CUBIC_PATCH      		= 402
		MO_LINEAR_PATCH     		= 403

/*
	MP_PATCH parameters
	$edittype
*/

		MO_PATCH_SUBDIV		= 3600

/*
	MP_PATCH parameters
	Modeling/ui/MObldsrf.p.m
	Modeling/ui/MOpatch.o.m
	$edittype
*/

		MO_PATCH_TOL		= 3700

/*
	MP_BOUNDARY parameters
	mo_bound_type	(MO_COONS)
*/

		MO_COONS			= 350
		MO_GEN_COONS		= 351
		MO_TRIANGLE			= 352

/*
	MP_BOUNDARY parameters
	$edittype
*/

		MO_TOLERANCE		= 3500

/*
	MP_BOUNDARY parameters
	mo_prim_blender (MO_PRIMB_CUBIC)
	mo_sec_blender	(MO_SECB_CUBIC)
*/

		MO_PRIMB_CUBIC		= 361
		MO_PRIMB_LINEAR		= 362
		MO_SECB_CUBIC		= 363
		MO_SECB_LINEAR		= 364

/*
	MP_SKIN parameters
	mo_skintype		(MO_SKINOPEN)
*/

		MO_SKINOPEN		= 320
		MO_SKINCLOSED	= 321
		MO_CUBIC_SKIN	= 322
		MO_LINEAR_SKIN	= 323

/*
	MP_EXTRUDE parameters
	mo_extrudecaps		(MO_EXTRUDECAPS0)
*/

		MO_EXTRUDECAPS0		= 310
		MO_EXTRUDECAPS1		= 311
		MO_EXTRUDECAPS2		= 312

/*
	MP_EXTRUDE parameters
	mo_extrudetype		(MO_EXTRUDETUBE)
*/

		MO_EXTRUDETUBE		= 313
		MO_EXTRUDEFLAT		= 314

/*
	MP_REVOLVE parameters
	mo_revolvecaps		(MO_REVOLVECAPS0)
*/

		MO_REVOLVECAPS0		= 300
		MO_REVOLVECAPS1		= 301
		MO_REVOLVECAPS2		= 302

/*
	MP_REVOLVE parameters
	mo_revolve_axis		(REVOLVE_X)
*/

		REVOLVE_X		= 304
		REVOLVE_Y		= 305
		REVOLVE_Z		= 306

/*
	MP_REVOLVE parameters
	$edittype
*/

		MO_REVSECTIONS	= 1228
		MO_DEGREES		= 1229

/*
	mp_pick			(MP_CVERTEX)
	mp_pick_str		('cv')
*/

/*
 *  The pick attributes have a different numbering scheme than the other
 *  buttons because it sets a mask.
 */

/* NOTE: the same constants are also used in ANmenu.d */

M_PICK			= 4
	MP_NOTHING			= 0x0000
	MP_CVERTEX			= 0x0001
	MP_SCAFFOLD			= 0x0002
	MP_OBJECT			= 0x0004
	MP_CURRENT			= 0x0010
	MP_TEMPLATE			= 0x0020
	MP_ANYTHING			= 0x003F
	MP_EVERYTHING		= 0x0040
	MP_EDIT_POINT		= 0x0800
	MP_SET				= 0x0100
	MP_ASSEMBLY			= 0x0100
	MP_NAME				= 0x0200

/*
	mp_xform		(MP_MOVE)
	mp_xform_str	('move')

	MP_BOW, MP_BEND and MP_TAPER are special hooks for affecting
	PROPORTIONAL MODIFICATION using translation, rotation and
	non_proportional scaling operations.
*/

M_XFORM			= 5
	MP_TURNTABLE	= 574
	MP_SMOOTH		= 573
	MP_TAPER		= 572
	MP_BEND			= 571
	MP_BOW			= 570
	MP_UNXFORM		= 56
	MP_MOVE			= 55
	MP_ROTATE		= 54
	MP_SCALE		= 53
	MP_NONPSCALE	= 52
	MP_SHEAR		= 51
	MP_SETPIVOT		= 50

/*
	MP_SETPIVOT parameters
	mo_rot_pivot		(FALSE)
	mo_scale_pivot		(FALSE)
	mo_shear_pivot		(FALSE)
*/

/*
	MP_TURNTABLE parameters
*/

		MO_TRNTBL_RATE	= 5740
		MO_TRNTBL_POS	= 5741
		MO_TRNTBL_NEG	= 5742
		MO_TRNTBL_ORIGIN	= 5743
		MO_TRNTBL_AVG	= 5744

/*
	PROPORTIONAL MODIFICATIAON parameters
	mo_pmod_type		(MO_BOW)
*/

		MO_BOW		= 570
		MO_BEND		= 571
		MO_TAPER	= 572
		M0_SMOOTH	= 573

/*
	PROPORTIONAL MODIFICATIAON parameters
	$edittype
	mo_pmod_udegree
	mo_pmod_vdegree
	mo_pmod_uprec
	mo_pmod_vprec
	mo_pmod_usucc
	mo_pmod_vsucc
*/

	MO_PMOD_UDEGREE	= 5700
	MO_PMOD_VDEGREE	= 5701
	MO_PMOD_UPREC	= 5702
	MO_PMOD_VPREC	= 5703
	MO_PMOD_USUCC	= 5704
	MO_PMOD_VSUCC	= 5705

/*
	mp_environ		(MP_SHOW_STATS)
	mp_environ_str	('stats')
*/

M_ENVIRON		= 6
	MP_TOLERANCE 		= 69
	MP_SHOW_STATS		= 67
	MP_OBJRNDSTATS		= 68
	MP_LINEAR_DIMEN		= 66
	MP_ANGULAR_DIMEN	= 65
	MP_SET_COORD		= 60
	MP_EDIT_COMMENT		= 6061

/*
	MP_SHOW_STATS parameters
	mo_stats_interact	(MO_STATSKEEP)
*/

		MO_STATSKEEP	= 670
		MO_STATSREPLACE	= 671

/*
	MP_SHOW_STATS parameters
	mo_stats_transparency	(FALSE)
*/

/*
	MP_LINEAR_DIMEN parameters
	mo_ldimen_defined_state (FALSE)
*/

/*
	MP_LINEAR_DIMEN parameters
	mo_lmu_distance	(MO_CENTIMETERS)
	mo_lsu_distance	(MO_MILLIMETERS)
	mo_lpu_distance	(MO_MILLIMETERS)
*/

		MO_MILES		= 660
		MO_YARDS		= 661
		MO_FEET			= 662
		MO_INCHES		= 663
		MO_KILOMETERS	= 664
		MO_METERS		= 665
		MO_CENTIMETERS	= 666
		MO_MILLIMETERS	= 667

/*
	MP_LINEAR_DIMEN parameters
	$edittype
*/

		MO_SCALING_LMU		= 6600
		MO_SCALING_LSU		= 6601
		MO_SCALING_LPU		= 6602
		MO_LDIMEN_NUMBER	= 6603

/*
	MP_ANGULAR_DIMEN parameters
	mo_adimen_defined_state (FALSE)
*/

/*
	MP_ANGULAR_DIMEN parameters
	mo_lmu_angle	(MO_ANG_DEGREES)
	mo_lsu_angle	(MO_ANG_MINUTES)
	mo_lpu_angle	(MO_ANG_SECONDS)
*/

		MO_ANG_DEGREES	= 650
		MO_ANG_MINUTES	= 651
		MO_ANG_SECONDS	= 652
		MO_ANG_RADIANS	= 653

/*
	MP_ANGULAR_DIMEN parameters
	$edittype
*/

		MO_SCALING_AMU		= 6500
		MO_SCALING_ASU		= 6501
		MO_SCALING_APU		= 6502
		MO_ADIMEN_NUMBER	= 6503

/*
	MP_TOLERANCE parameters
	MOtolrnc.o.m
*/

		MO_TOL_CRV_FIT			= 6901
		MO_TOL_CONTINUITY_ANGLE	= 6902
		MO_TOL_CHECKPOINTS		= 6903
 		MO_TOL_MAXSURFSPANS 	= 6904

/*
	MP_SET_COORD parameters
	mo_coordinate_sys	(MO_WORLD_COORD)
*/

		MO_WORLD_COORD		= 600
		MO_CONSTRCT_COORD	= 601
		MO_LOCAL_COORD		= 602


M_GRID			= 7
	MP_INITGRIDROTATE	= 80
	MP_PERSPGRID_INIT	= 885
	MP_PERSPGRID		= 79
	MP_GRIDMESHDOTS		= 78
	MP_TOGGLEGRID		= 77
	MP_TOGGLETVGUIDE	= 76
	MP_GRIDSPACING		= 74
	MP_GRIDMOVE			= 73
	MP_GRIDROTATE		= 72
	MP_GRIDPREVIOUS		= 71
	MP_GRIDRESET		= 70

/*
	MP_GRIDSPACING parameters
	mo_grdspace_by_move		(FALSE)
    mo_grdmesh    (100)
	mo_grddots    (1)
	mo_grdsnap_mode  = MO_GRDSNAP_INTERS
*/
	MO_GRDSNAP_HORIZ  = 880
	MO_GRDSNAP_VERTIC = 881
	MO_GRDSNAP_INTERS = 882

	MO_GRIDMESH		= 883
	MO_GRIDDOTS		= 884

/*
	MP_PERSPGRID parameters
*/

		MO_PERSP_GRID_EXTENT	= 790

/*
	MP_GRIDMOVE parameters
*/

		MO_ORIGINX = 730
		MO_ORIGINY = 731
		MO_ORIGINZ = 732
		MO_AXIS1_X = 733
		MO_AXIS1_Y = 734
		MO_AXIS1_Z = 735
		MO_AXIS2_X = 736
		MO_AXIS2_Y = 737
		MO_AXIS2_Z = 738

/*
	MP_GRIDROTATE parameters
*/

		MO_CP_ROTX	= 720
		MO_CP_ROTY	= 721
		MO_CP_ROTZ	= 722


/*
	MP_GRIDPREVIOUS parameters
	mo_grdprev	(MO_CUR_WIND)
*/

		MO_ALL_WIND		= 4
		MO_CUR_WIND		= 5
		MO_RESTORE_WIND	= 6
		MO_NO_WIND		= 7

/*
	MP_GRIDRESET parameters
	mo_grdreset	(MO_CUR_WIND)
*/

/*
	mp_delete		(MP_DELACT)
	mp_delete_str	('active')
*/

M_DELETE	= 8
	MP_DELACT		= 84
	MP_DELOBJ		= 83
	MP_DELALL		= 82
	MP_DELWIND		= 81
	MP_DELVIDEO		= 80

/*
	MP_DELWIND parameters
	mo_delwind	(MO_STATS_LAYER)
*/

		MO_STATS_LAYER	= 810
		MO_INFO_LAYER	= 811
		MO_APPL_LAYER	= 812

		MO_DELWIN_CURRENT = 813 

/*
	mp_views		(MP_IN)
	mp_views_str	('zm in')
*/

M_VIEWS			= 9
	MP_TUMBLE			= 99
	MP_PAN				= 98
	MP_YAWPITCH			= 97
	MP_AZIMINC			= 96
	MP_IN				= 95
	MP_OUT				= 94
	MP_TWIST			= 93
	MP_FOV				= 92
	MP_PREVIOUS			= 91
	MP_RESET			= 90
	MP_AUTOTUMBLE		= 990
	MP_HELI				= 991

/*
	M_VIEWS parameters
	$edittype
*/

		MO_EYEX		= 9990
		MO_EYEY		= 9991
		MO_EYEZ		= 9992

		MO_VIEWX	= 9993
		MO_VIEWY	= 9994
		MO_VIEWZ	= 9995

		MO_UPX		= 9996
		MO_UPY		= 9997
		MO_UPZ		= 9998

		MO_ZOOM		= 9999

		MO_PERSP_GAIN	= 10000

		MO_PROPORTIONAL = 10001
		MO_NON_PROPORTIONAL = 10002

		MO_WORLD_POINT_X = 10003
		MO_WORLD_POINT_Y = 10004
		MO_WORLD_POINT_Z = 10005

		MO_VIEW_CENTRE = 0
		MO_WORLD_POINT = 1

/*
	mp_window		(MP_FRONT)
	mp_window_str	('front')
*/

M_WINDOW		= 10
	MP_ALL			= 109
	MP_PERSP		= 108
	MP_FRONT		= 107
	MP_RIGHT		= 106
	MP_TOP			= 105
	MP_SBD			= 104
	MP_NEWWIN		= 103
	MP_ADJUSTCLIP	= 102
	MP_SHOWLAYERS	= 101
	MP_REOPEN		= 100
	MP_WINDEF		= 111
	MP_WINDELETE	= 1112

/*
	MP_WINDEF parameters
	mo_windef (MO_WINDEF_ALIAS)
*/
	MO_WINDEF_USER 	= 1108
	MO_WINDEF_ALIAS	= 1109

/*
	MP_NEWWIN parameters
	mo_newwin		(MO_ALL)

 	This is a KLUDGE -- dependent upon the constants in 
 						v2/include/umenu.h.
	See also ALwin.h
*/

		MO_NO_WINDOW 	= -1
		MO_FRONT		= 0
		MO_BACK			= 1
		MO_RIGHT		= 2
		MO_LEFT			= 3
		MO_TOP			= 4
		MO_BOTTOM		= 5
		MO_PERSP		= 6
		MO_ALL			= 7
		MO_ANIM			= 8
		MO_DAG			= 9
		MO_TIME			= 10
		MO_GRAPH		= 11
		MO_SLIDER		= 12
		MO_STATS		= 13
/*      This is defined below	*/
/*		MO_ANIMSLIDEWIN	= 30	*/

		/* zoom window names for later */
		/* note how their values map to non zoom by subtracting 15 from them */
		/* this gets used in code					 						 */
		MO_ZFRONT		= 15
		MO_ZBACK		= 16
		MO_ZRIGHT		= 17
		MO_ZLEFT		= 18
		MO_ZTOP			= 19
		MO_ZBOTTOM		= 20
		MO_ZDAG			= 24

		/* window name for slider windows in advanced modeling */
		MO_AMSLIDERWIN      = 25

		MO_ANIMSLIDEWIN	= 30
		MO_TIMELINE		= 31	
		MO_ANIM_STATS	= 32	

/*
	MP_SHOWLAYERS parameters
	mo_statslayer	(TRUE)
	mo_infolayer	(TRUE)
	mo_applayer		(TRUE)
*/

/*
	MP_REOPEN parameters
	mo_windreopen	(MO_ALLAYERS)
*/

		MO_ALLAYERS		= 1000
		MO_STATSLAYER	= 1001
		MO_INFOLAYER	= 1002
		MO_APPLAYER		= 1003
		MO_ANIMLAYER	= 1004

/*
	mp_objdisplay		(MP_CRVPRECISION)
	mp_objdisplay_str	('crv p')
*/

M_OBJDISPLAY	= 11
	MP_XSECTION			= 118
	MP_CRVPRECISION		= 117
	MP_PATCHPRECISION	= 116
	MP_VISIBLE			= 115
	MP_INVISIBLE		= 114
	MP_TOGLTEMP			= 113
	MP_TOGLBBOX			= 112
	MP_COMPRESSBD		= 111
	MP_EXPANDSBD		= 110
	MP_RNDSUBDIV		= 119
	MP_SWAPVISIBLE		= 120

/*
	MP_VISIBLE parameters
*/

	MO_VISIBLE_ALL 		= 1150
	MO_VISIBLE_PICK 	= 1151

/*
	MP_XSECTION parameters
	mo_xsection_usage_x	(TRUE)
	mo_xsection_usage_y	(TRUE)
	mo_xsection_usage_z	(TRUE)
*/

/*
	MP_XSECTION parameters
	$edittype
	mo_xsection_start_x
	mo_xsection_start_y
	mo_xsection_start_z

	mo_xsection_end_x
	mo_xsection_end_y
	mo_xsection_end_z

	mo_xsection_step_x
	mo_xsection_step_y
	mo_xsection_step_z

	mo_xsection_tolerance
	mo_xsection_subdivision
*/

		MO_XSECTION_START_X		= 1180
		MO_XSECTION_START_Y		= 1181
		MO_XSECTION_START_Z		= 1182

		MO_XSECTION_END_X		= 1183
		MO_XSECTION_END_Y		= 1184
		MO_XSECTION_END_Z		= 1185

		MO_XSECTION_STEP_X		= 1186
		MO_XSECTION_STEP_Y		= 1187
		MO_XSECTION_STEP_Z		= 1188

		MO_XSECTION_TOLERANCE	= 1189
		MO_XSECTION_SUBDIVISION	= 1190

/*
	MP_PATCHPRECISION parameters
	mo_patch_precision	(MO_PREC_BOTH)
*/

		MO_PREC_BOTH	= 1160
		MO_PREC_U		= 1161
		MO_PREC_V		= 1162

/*
	MP_RNDSUBDIV parameters
	Modeling/ui/MOobjdisp.p.m
	Modeling/ui/MOsubdv.o.m
	mo_sbdv_edit = MO_SBDV_GLOBAL
	mo_sbdv_type = MO_SBDV_NONADAPT
	$edittype
	mo_sbdv_min
	mo_sbdv_max
	mo_sbdv_thresh
	mo_sbdv_u
	mo_sbdv_v
*/
		MO_SBDV_GLOBAL	= 1163
		MO_SBDV_ACTOBJ	= 1164
		MO_SBDV_ADAPT	= 1165
		MO_SBDV_NONADAPT= 1166

		MO_SBDV_G_MIN 	= 1167
		MO_SBDV_G_MAX 	= 1168
		MO_SBDV_G_THRESH= 1169
		MO_SBDV_G_U	 	= 1170
		MO_SBDV_G_V	 	= 1171

		MO_SBDV_O_MIN 	= 1172
		MO_SBDV_O_MAX 	= 1173
		MO_SBDV_O_THRESH= 1174
		MO_SBDV_O_U	 	= 1175
		MO_SBDV_O_V	 	= 1176

		MO_SBDV_LOADVARS= 1177
		MO_SBDV_SAVEVARS= 1178

/*
	mp_display			(MP_QUICK)
	mp_display_str		('quick')
*/

M_DISPLAY		= 12
	MP_TOGGLEPIVOTS		= 121
	MP_TOGGLEDIMS		= 122
	MP_TOGGLECONTROL	= 123
	MP_TOGGLEMODEL		= 125
	MP_TOGGLELIGHT		= 126
	MP_TOGGLECAMERA		= 127
	MP_SCLFRUSTRUM		= 128
	MP_QUICK			= 129
	MP_TOGGLECLIP		= 130
	MP_TOGGLESHADE		= 131
	MP_QKWIRE    		= 198
	MP_TOGGLELINESMOOTH = 199

/*
	MP_TOGGLELINESMOOTH paramters
	mo_smooth_quality   (MO_SMOOTH_QUALITY_BEST)
	mo_smooth_grids     (MO_SMOOTH_GRIDS_PERSP)
*/
		MO_SMOOTH_QUALITY_GOOD		= 0
		MO_SMOOTH_QUALITY_BETTER	= 1
		MO_SMOOTH_QUALITY_BEST		= 2
		MO_SMOOTH_GRIDS_NONE		= 0
		MO_SMOOTH_GRIDS_PERSP		= 1
		MO_SMOOTH_GRIDS_ALL			= 2

/*	
	MP_QKWIRE parameters	
*/
		MO_QKWIRE_QUALITY	= 1980

/*
	MP_QUICK parameters

	mo_qr_turbo_preproc			(FALSE)
	mo_qr_turbo_shade		(FALSE)
	mo_qr_mode				(QR_IRIS)
	mo_qr_shading			(TRUE)
	mo_qr_quality			(QR_DIFFUSE)
	mo_qr_sun				(TRUE)
	mo_qr_output			(FALSE)
	mo_qr_subdivisions		(FALSE)
	mo_qr_background		(FALSE)
*/
		RP_IRIS			= 82
		RP_PIXAR		= 81
		QR_DIFFUSE		= 0
		QR_SPECULAR		= 1
		QR_TEXTURE		= 2


/*
	MP_TOGGLE... parameters
	mo_tgl_model_options	(MO_ALL_WIND)
*/

		MO_ALL_OBJECTS		= 0
		MO_PICKED_OBJECTS	= 1
		MO_RESTORE_OBJECTS	= 2
		MO_NO_OBJECTS		= 3

/*
	MP_TOGGLE... parameters
	mo_disp_frustrum_options	(MO_FRUSTRUM_HALF)
*/
	MO_FRUSTRUM_OFF			= 0
	MO_FRUSTRUM_HALF		= 1
	MO_FRUSTRUM_FULL		= 2

/*
	MP_TOGGLE... parameters
	mo_tgl_cv_options	(MO_TGL_TRIM_CVS)
*/
		MO_TGL_SURF_CVS		= 0
		MO_TGL_TRIM_CVS		= 1
		MO_TGL_BOTH_CVS		= 2

/*
	MP_TOGGLE... parameters
	mo_tgl_shade_display	(MO_TGL_SHADE_CONT)
*/
		MO_TGL_SHADE_CONT		= 0
		MO_TGL_SHADE_UP			= 1


 /* curve curvature options 
 	MP_CRVCRV parameters   
 	mo_dispmode (MO_DISPMODE_OFF) */
 
 	MO_DISPMODE_OFF			= 1301  
 	MO_DISPMODE_ONCE		= 1302  
 	MO_DISPMODE_UPDATE		= 1303  
 	MO_DISPMODE_CONTINUOUS	= 1304  
 
 /*	MP_CRVCRV parameters   
 	mo_windows (MO_WINDOWS_ALL) */
 
 	MO_WINDOWS_ACTIVE	= 1305 
 	MO_WINDOWS_ALL		= 1306
 
 /*	MP_CRVCRV parameters   
 	mo_plotvalue (MO_PLOTVAL_CRV) */
 
 	MO_PLOTVAL_CRV		= 1307
 	MO_PLOTVAL_RAD		= 1308
 	MO_PLOTVAL_UNORM	= 1309
 
 /*	MP_CRVCRV parameters   
 	$edittype
 	mo_plotscale (1.0) */
 
 	MO_PLOTSCALE = 1310
 
 /*	MP_CRVCRV parameters   
 	mo_scaletype (MO_SCALETYPE_LINEAR) 	*/
 
 	MO_SCALETYPE_LINEAR		= 1311 	
 	MO_SCALETYPE_LOG		= 1312 	
 
 /*	MP_CRVCRV parameters   
 	$edittype
 	mo_maxcrvlen (100) */
 
 	MO_MAXCRVLEN = 1313
 
 /*	MP_CRVCRV parameters   
 	mo_crvdentype (MO_CRVDEN_PERCRV)   */
 
 	MO_CRVDEN_PERSPAN		= 1314
 	MO_CRVDEN_PERCRV		= 1315
 
 /*	MP_CRVCRV parameters   
 	$edittype
 	mo_crvdenval (10)   */
 
 	MO_CRVDENVAL = 1316
 
 /*	MP_CRVCRV parameters   
 	mo_crvdisplay (MO_CRVDISPLAY_COMB)   */
 
 	MO_CRVDISPLAY_COMB			= 1317
 	MO_CRVDISPLAY_OUTLINE		= 1318
 	MO_CRVDISPLAY_COMBLINE		= 1319

/*
	MP_CURVATURE and MP_HIGHLIGHT parameters
/*
	MP_CURVATURE and MP_HIGHLIGHT parameters
	must match the similar constants found in ar_const.h
*/
AM_CRV_MEAN		= 0
AM_CRV_GAUSSIAN	= 1
AM_CRV_PRINCMIN	= 2
AM_CRV_PRINCMAX	= 3
AM_CRV_DEFAULT	= 4

AM_CURVATURE	= 1
AM_RADIUS		= 2

AM_LINEAR		= 1
AM_LOGARITHMIC	= 2

AM_DIRECTIONAL	= 1

/*
	mp_advanced			(MP_CURVATURE)
	mp_advanced_str		('curv')
*/

M_ADVANCED		= 13
	MP_ALIGN			= 130
	MP_FILLET			= 131
	MP_FF_FILLET 		= 139
	MP_INTERSECT_CRV	= 132
  	MP_COMP_CRV			= 133
	MP_SWEPT			= 134
	MP_BIRAIL           = 135
	MP_SQUARE			= 136
	MP_TRIM				= 137
	MP_NSIDED			= 138

/*
	MP_ALIGN parameters
*/

		/*	get rid of these when the code doesn't
		 *	need them anymore
		 */
		MO_TRANS_FIRST 			= 1371
		MO_MODIFY_FIRST 		= 1372
		MO_MODIFY_BOTH			= 1373
		MO_FIX_INTERSECT		= 1374
		MO_FREE_INTERSECT		= 1375
		MO_ALIGN_FIX_END		= 1376
		MO_ALIGN_FREE_END		= 1377
		MO_ALIGN_MOD_SECOND 	= 1378

/*
	MP_FF_FILLET parameters
	MOadvanced.p.m
	MOff_fillet.o.m
*/
/*	mo_ff_radius $edittype */
	MO_FF_RADIUS 	= 1379

/* mo_ff_constrn (MO_CONSTRN_CIRC) */
	MO_FF_CONSTRN_CIRC 	= 1390
	MO_FF_CONSTRN_FF	= 1391

/*
	MP_FILLET parameters
	MOobjtoo.p.m
	MOoffset.o.m
*/

		MO_FILLET_RADIUS	= 1320
		MO_FILLET_TOLRNC	= 1321
		MO_FLT_PROFILE_DIST	= 1322
		MO_FLT_MERGE_GROUP	= 1323

/*
  	MP_COMP_CRV parameters
  	Modeling/MOcompcrv.p.m
  	mo_auto_direction (MO_AUTODIR_ON)
*/
  
  		MO_AUTODIR_ON = 1
  		MO_AUTODIR_OFF = 0

/*
	MP_SWEPT parameters
	Modeling/ui/MOswept.o.m
	mo_swept_concrv (MO_CONCRV_ON)
*/

	MO_SWEPT_CONCRVS_ON 	= 1341
	MO_SWEPT_CONCRVS_OFF 	= 1342

/*
	MP_SWEPT parameters
	Modeling/ui/MOswept.o.m
	mo_swept_concrv (MO_CONCRV_ON)
*/
	MO_SWEPT_SWPMODE_PARA 	= 1344
	MO_SWEPT_SWPMODE_VIEW	= 1345
	MO_SWEPT_SWPMODE_SPINE 	= 1346

/*
	MP_SWEPT parameters
	Modeling/ui/MOswept.o.m
	mo_swept_swproj (MO_SWEPT_SWPROJ_ACTIVEWIN)
*/
	MO_SWEPT_SWPROJ_ACTIVEWIN 	=  1390
	MO_SWEPT_SWPROJ_XY			= 1391
	MO_SWEPT_SWPROJ_XZ 		=  1392
	MO_SWEPT_SWPROJ_YZ 		=  1393

/*
	MP_SWEPT parameters
	Modeling/ui/MOswept.o.m
	mo_swept_thin (MO_SWEPT_THIN_OFF)
*/
	MO_SWEPT_THIN_ON 			= 1394
	MO_SWEPT_THIN_OFF 			= 1395

/*
	MP_SWEPT parameters
	Modeling/ui/MOswept.o.m
	mo_swept_surfeval (MO_SWEPT_SURFEVAL_OFF)
*/
	MO_SWEPT_SURFEVAL_CRV	= 1347
	MO_SWEPT_SURFEVAL_HLIGHT = 1348
	MO_SWEPT_SURFEVAL_QKREND	= 1349
	MO_SWEPT_SURFEVAL_OFF	= 1350

/*
	MP_SWEPT parameters
	Modeling/ui/MOswept.o.m
	mo_sweep_pivots (MO_SWEEP_PIVOTS_AUTO)
*/
	MO_SWEPT_PIVOTS_ON	= 1351
	MO_SWEPT_PIVOTS_OFF	= 1352
	MO_SWEPT_PIVOTS_AUTO	= 1353

/*
	MP_SWEPT parameters
	Modeling/ui/MOswept.o.m
	mo_fixedcrv (MO_SWEPT_FIXEDCRV_PATH)
*/
	MO_SWEPT_FIXEDCRV_GEN	= 1354
	MO_SWEPT_FIXEDCRV_PATH	= 1355

/*
	MP_SWEPT parameters
	Modeling/ui/MOswept.o.m
	mo_scale_xform (1.0)
*/
	MO_SWEPT_SCALE_XFORM = 1356

/*
	MP_SWEPT parameters
	Modeling/ui/MOswept.o.m
	mo_rotate_xform (0.0)
*/
	MO_SWEPT_ROTATE_XFORM = 1357

/*
	MP_SWEPT parameters
	Modeling/ui/MOswept.o.m
	mo_swept_crvseg (MO_SWEPT_CRVSEG_OFF)
*/
	MO_SWEPT_CRVSEG_ON	= 1358
	MO_SWEPT_CRVSEG_OFF	= 1359

/*
	MP_BIRAIL parameters
	Modeling/ui/MObirail.o.m
	mo_gencrvs (MO_GENCRVS_ONE)
*/

	MO_GENCRVS_ONE		= 3501
	MO_GENCRVS_TWO		= 3502
	MO_GENCRVS_MORE 	= 3503

/*
	MP_BIRAIL parameters
	Modeling/ui/MObirail.o.m
	mo_concrvs (MO_CONCRVS_ON)
*/

	MO_CONCRVS_ON		= 3504
	MO_CONCRVS_OFF		= 3505

/*
	MP_BIRAIL parameters
	Modeling/ui/MObirail.o.m
	mo_sweepmode (MO_SWPMODE_EXACT)
*/
	MO_SWPMODE_EXACT		= 3506
	MO_SWPMODE_PROP 		= 3507
	MO_SWPMODE_VIEW 		= 3508
	MO_SWPMODE_SPINE 		= 3509

/*
	MP_BIRAIL parameters
	Modeling/ui/MObirail.o.m
	mo_birail_swproj (MO_BIRAIL_SWPROJ_ACTIVEWIN)
*/
	MO_BIRAIL_SWPROJ_ACTIVEWIN 	=  3526
	MO_BIRAIL_SWPROJ_XY			=  3527
	MO_BIRAIL_SWPROJ_XZ 		=  3528
	MO_BIRAIL_SWPROJ_YZ 		=  3529

/*
	MP_BIRAIL parameters
	Modeling/ui/MObirail.o.m
	mo_birail_thin (MO_BIRAIL_THIN_OFF)
*/
	MO_BIRAIL_THIN_ON 			= 3530
	MO_BIRAIL_THIN_OFF 			= 3531

/*
	MP_BIRAIL parameters
	Modeling/ui/MObirail.o.m
	mo_surfeval (MO_SURFEVAL_OFF)
*/

	MO_SURFEVAL_CRV 	= 3510
	MO_SURFEVAL_HLIGHT 	= 3511
	MO_SURFEVAL_QKREND 	= 3512
	MO_SURFEVAL_OFF		= 3513

/*
	MP_BIRAIL parameters
	Modeling/ui/MObirail.o.m
	mo_contsgc (MO_CONTSGC_OFF)
*/
	MO_CONTSGC_ON		= 3514
	MO_CONTSGC_OFF		= 3515

/*
	MP_BIRAIL parameters
	Modeling/ui/MObirail.o.m
	mo_contegc (MO_CONTEGC_OFF)
*/
	MO_CONTEGC_ON		= 3516
	MO_CONTEGC_OFF		= 3517

/*
	MP_BIRAIL parameters
	Modeling/ui/MObirail.o.m
	mo_transform (MO_TRANSFORM_SCALE)
*/
	MO_TRANSFORM_SCALE		= 3518
	MO_TRANSFORM_NONPSCALE 	= 3519
	MO_TRANSFORM_ROTATE 	= 3520
	MO_TRANSFORM_ROTRIM 	= 3521

/*
	MP_BIRAIL parameters
	Modeling/ui/MObirail.o.m
	mo_blend (MO_BLEND_OFF)
*/
	MO_BLEND_ON			= 3522
	MO_BLEND_OFF		= 3523

/*
	MP_BIRAIL parameters
	Modeling/ui/MObirail.o.m
	mo_crvseg (MO_CRVSEG_OFF)
*/
	MO_CRVSEG_ON		= 3524
	MO_CRVSEG_OFF		= 3525

/*
	MP_SQUARE parameters
	Modeling/ui/MOadvanced.p.m
	Modeling/ui/MOsquare.o.m

	mo_square_concrvs (MO_SQUARE_CONCRVS_ON)
*/

		MO_SQUARE_CONCRVS_ON  	= 	3601
		MO_SQUARE_CONCRVS_OFF  	= 	3602

/*
	MP_SQUARE parameters
	mo_square_blend (MO_SQUARE_BLENDMODE_LINEAR)
*/
		MO_SQUARE_BLENDMODE_LINEAR  	= 	3603
		MO_SQUARE_BLENDMODE_CUBIC  		= 	3604

/*
	MP_SQUARE parameters
	mo_square_contin_b1 (MO_SQUARE_CONTINB1)
	mo_square_contin_b2 (MO_SQUARE_CONTINB2)
	mo_square_contin_b2 (MO_SQUARE_CONTINB3)
	mo_square_contin_b2 (MO_SQUARE_CONTINB4)
*/
		MO_SQUARE_CONTINB1_ON 	= 	3605
		MO_SQUARE_CONTINB1_OFF 	= 	3606
		MO_SQUARE_CONTINB2_ON 	= 	3607
		MO_SQUARE_CONTINB2_OFF 	= 	3608
		MO_SQUARE_CONTINB3_ON 	= 	3609
		MO_SQUARE_CONTINB3_OFF 	= 	3610
		MO_SQUARE_CONTINB4_ON 	= 	3611
		MO_SQUARE_CONTINB4_OFF 	= 	3612
		
/*
	MP_SQUARE parameters
	mo_square_surfeval (MO_SQUARE_SURFEVAL_OFF)
*/
		MO_SQUARE_SURFEVAL_CURV 	= 	3613
		MO_SQUARE_SURFEVAL_HLIGHT 	= 	3614
		MO_SQUARE_SURFEVAL_QKREND   = 	3615
		MO_SQUARE_SURFEVAL_OFF 		= 	3616

/*
	MP_SQUARE parameters
	mo_square_dataredn (MO_SQUARE_DATARED_OFF)
*/
		MO_SQUARE_DATAREDN_ON 	= 	3617
		MO_SQUARE_DATAREDN_OFF 	= 	3618

/*
	MP_SQUARE parameters
	mo_square_blend (MO_SQUARE_BLEND_ON)
*/
		MO_SQUARE_BLEND_ON 	= 	3619
		MO_SQUARE_BLEND_OFF = 	3620

/*
	MP_SQUARE parameters
	mo_square_tanscale_u	(1.0)
	mo_square_tanscale_v 	(1.0)
*/
		MO_SQUARE_TANSCALE_U 	= 3621
		MO_SQUARE_TANSCALE_V 	= 3622

/*
	MP_NSIDED parameters
	Modeling/ui/MO_nsided.o.m
*/

/* 		mo_nsided_blendmode (MO_NSIDED_BLENDMODE_CUBIC) */
		MO_NSIDED_BLENDMODE_CUBIC	= 1380
		MO_NSIDED_BLENDMODE_LINEAR	= 1381

/* 		mo_nsided_num_sides (MO_NSIDED_N_SIDES) */
		MO_NSIDED_3_SIDES 			= 1382
		MO_NSIDED_N_SIDES 			= 1383

/* 		mo_nsided_continuity (MO_NSIDED_CONTINUITY_ON) */
		MO_NSIDED_CONTINUITY_ON		= 1384
		MO_NSIDED_CONTINUITY_OFF	= 1385

/* 		mo_nsided_rebuild (MO_NSIDED_REBUILD_ON) */
		MO_NSIDED_REBUILD_ON		= 1386
		MO_NSIDED_REBUILD_OFF		= 1387

/* 		mo_nsided_keeporig (MO_NSIDED_KEEPORIG_ON) */
		MO_NSIDED_KEEPORIG_ON		= 1388
		MO_NSIDED_KEEPORIG_OFF		= 1389

/*
	mp_evaltool			(MP_CURVATURE)
	mp_evaltool_str		('curv')
*/

M_EVALTOOL		= 14
	MP_CURVATURE    	= 154
	MP_CRVCRV_OFF		= 159 
	MP_CURVPARM    		= 155
	MP_HIGHLIGHT    	= 156
	MP_HIGHPARM    		= 157
	MP_MINMAX    		= 158
 	MP_CRVCRV			= 150
	MP_MASS_PROP		= 151
	MP_MEASURE			= 152
	MP_LOCATE			= 153

/*
	MP_MEASURE parameters
	mo_measure_type	(MO_LINEAR_DISTANCE)
*/

		MO_LINEAR_DISTANCE	= 1521
		MO_ARC_DISTANCE		= 1522
		MO_ANG_DISTANCE		= 1523

/*
	MP_MEASURE parameters
	$edittype
	mo_arc_error
*/

		MO_ARC_ERROR			= 1524

/*
	MP_MASS_PROP parameters
	mo_volume_type	(MO_SOLID)
*/

		MO_SOLID				= 610
		MO_SHELL_INT			= 611
		MO_SHELL_EXT			= 612

/*
	MP_MASS_PROP parameters
	mo_volume_boundary	(OFF)
*/

/*
	MP_MASS_PROP parameters
	mo_volume_axis	(MO_VOLUME_AXIS_Z)
*/
		MO_VOLUME_AXIS_X		= 614
		MO_VOLUME_AXIS_Y		= 615
		MO_VOLUME_AXIS_Z		= 616

/*
	MP_MASS_PROP parameters
	$edittype
	mo_volume_min_bound
	mo_volume_max_bound
	mo_volume_thickness
	mo_volume_precision
*/

		MO_VOLUME_MIN_BOUND	= 6100
		MO_VOLUME_MAX_BOUND	= 6101
		MO_VOLUME_THICKNESS	= 6102
		MO_VOLUME_PRECISION	= 6103

/*
	mp_anim			(MP_CRCLMN)
	mp_anim_str		('clmn')

M_ANIM			= 13
	MP_ANIM_STATS	= 138
	MP_CRCLMN		= 137
	MP_SETKEY		= 136
	MP_ANIMATE		= 135
	MP_VIEW			= 134
	MP_TRANSTYPE	= 133
	MP_DOPE			= 132
	MP_PATH			= 131
	MP_PARAMCRVS	= 130
*/

/*
	MP_ANIMATE parameters
	mo_animoutput	(MO_IRIS)

		MO_IRIS			= 1350
		MO_ABEKAS		= 1351
		MO_LYONLAMB		= 1352
		MO_ANIMRENDER	= 1353
*/

/*
	MP_ANIMATE parameters
	mo_animate_comptype		(MO_COMPALL)

		MO_COMPALL		= 1354
		MO_COMPACTIVE	= 1355
*/

/*
	MP_ANIMATE parameters
	mo_animgrid		(TRUE)
*/

/*
	MP_ANIMATE parameters
	mo_animplayback		(MO_ANIMNATURAL)

		MO_ANIMNATURAL		= 1356
		MO_ANIMFRMTIME		= 1357
		MO_ANIMSKIP			= 1358
		MO_ANIMSLIDER		= 1359
*/

/*
	MP_ANIMATE parameters
	mo_animrangefrom		(MO_FROMDOPESHEET)
*/

		MO_FROMDOPESHEET	= 1360
		MO_FROMOPTIONPANEL	= 1361

/*
	MP_ANIMATE parameters
	$edittype

		MO_ANIMSTARTFRAME	= 1362
		MO_ANIMENDFRAME		= 1363
		MO_ANIMSKIPBY		= 1364
*/

/*
	MP_TRANSTYPE parameters
	mo_transtype		(MO_PATH)

		MO_PATH			= 1335
		MO_PARAMCRVS	= 1336
*/

/*
	mp_surf			(MP_SURF_USER_DEFINED)
	mp_surf_str		('new')

M_SURF			= 14
	MP_SURF_STATUS			= 350
	MP_SURF_TEXTURE			= 351
	MP_SURF_PREVIOUS		= 352
	MP_SURF_PREDEFINED		= 353
	MP_SURF_USER_DEFINED	= 354

	MP_SURF_COLOUR			= 140
	MP_SURF_INCANDES		= 141
	MP_SURF_SPECULAR		= 142
	MP_SURF_REFLECTION		= 143
	MP_SURF_TRANSPARENCY	= 144
	MP_SURF_REFLECTIVITY	= 145
	MP_SURF_ABS_BUMP		= 146
	MP_SURF_REL_BUMP		= 147
	MP_SURF_ABS_DISPLACE	= 148
	MP_SURF_REL_DISPLACE	= 149

	MP_SURF_CRVSTART		= 150
	MP_SURF_CRVEND			= 151
	MP_SURF_CRVNONE			= 152
	MP_SURF_MAPDELETE		= 153
*/

/*
*/

/*
	CONFIGURATION parameters
	mo_mode_drag		(TRUE)
*/

/*
	CONFIGURATION parameters
	mo_kybd_options		(MO_KYBD_ABS)
*/

		MO_KYBD_ABS	= 0
		MO_KYBD_REL	= 1

/*
 *  Dope Sheet Definition Names
 *	Each #define that begins with D_ refers to a modeling main menu cell. Those
 *  that begin with DP_ refer to modeling popup selections under a cell. Those
 *  that begin with DO_ refer to modeling option selections under a popup cell.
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
	dp_file			(DP_RETRIEVE)
	dp_file_str		('retrv')
*/

D_FILE			= 0
	DP_LIST			= 0
	DP_STOREALL		= 1
	DP_STORE		= 2
	DP_RETRIEVE		= 3
	DP_DOPE_DEBUG	= 9

/*
	dp_debug		(DP_COLUMNS)
	dp_debug_str	('clmn')
*/

D_DEBUG			= 1
	DP_COLUMNS				= 10
	DP_KEYFRAMES			= 11
	DP_TIME_KNOTS			= 12
	DP_ACTIVE_COLS			= 13
	DP_ACTIVE_KEYS			= 14
	DP_ACTIVE_TIME_KNOTS	= 15
	DP_ACTIVE_TIME_SEGMENTS	= 16
	DP_TMS					= 17

/*
*/

D_SCROLL		= 1
	DP_SCRCOL	= 10
	DP_SCRFRM	= 11

/*
*/

D_ANCHOR		= 2

/*
*/

D_SYNC			= 3
	DP_SYNCDELETE = 30
	DP_SYNCAPPEND = 31
	DP_SYNCNEW = 32

/*
	dp_pick			(DP_ANYTHING)
	dp_pick_str		('any')
*/

D_PICK			= 4
	DP_ANYTHING		= 40
	DP_EVERYCOLUMN	= 41
	DP_NOCOLUMN		= 42

/*
	dp_move			(DP_MOVEKEYSINGLE)
	dp_move_str		('single')
*/

D_MOVE			= 5
	DP_MOVEKEYSINGLE		= 50
	DP_MOVEKEYRANGE		= 51

/*
*/

D_SCALE			= 6

/*
	dp_copy		(DP_COPY_COLUMN)
	dp_copy_str	('column')
*/

D_COPY	= 7
	DP_COPY_COLUMN		= 70
	DP_COPY_ANIMCURVES	= 71
	DP_COPY_KEYFRAME	= 72

/*
	DP_COPY_COLUMN parameters
	do_copy_group		(TRUE)
	do_copy_type		(DO_AS_COPY)
*/

		DO_AS_COPY		= 700
		DO_AS_INSTANCE	= 701

/*
	DP_COPY_COLUMN parameters
	do_copy_hierarchy		(DO_HIER_BOTH)
*/

		DO_HIER_NONE	= 702
		DO_HIER_ABOVE	= 703
		DO_HIER_BELOW	= 704
		DO_HIER_BOTH	= 705

/*
	DP_COPY_COLUMN parameters
	$edittype
*/

		DO_COLXLATEX	= 7000
		DO_COLXLATEY	= 7001
		DO_COLXLATEZ	= 7002
		DO_COLSCALEX	= 7003
		DO_COLSCALEY	= 7004
		DO_COLSCALEZ	= 7005
		DO_COLROTATEX	= 7006
		DO_COLROTATEY	= 7007
		DO_COLROTATEZ	= 7008
		DO_COLCPYNUMBER	= 7009
		DO_COLCPYNAME	= 7010

/*
	DP_COPY_ANIMCURVES parameters
	do_cp_crvs_src		(DO_PICK_OBJS)
	do_cp_crvs_dest		(DO_PICK_OBJS)
*/

		DO_PICK_OBJS	= 710
		DO_PICK_CVS		= 711

/*
	DP_COPY_ANIMCURVES
	do_copy_crvs_hierarchy		(DO_HIER_BOTH)

		DO_HIER_NONE	= 702
		DO_HIER_ABOVE	= 703
		DO_HIER_BELOW	= 704
		DO_HIER_BOTH	= 705
*/

/*
	DP_COPY_ANIMCURVES parameters
	$edittype
*/

		DO_CRVXLATEX	= 7100
		DO_CRVXLATEY	= 7101
		DO_CRVXLATEZ	= 7102
		DO_CRVSCALEX	= 7103
		DO_CRVSCALEY	= 7104
		DO_CRVSCALEZ	= 7105
		DO_CRVROTATEX	= 7106
		DO_CRVROTATEY	= 7107
		DO_CRVROTATEZ	= 7108
		DO_CRVCPYNAME	= 7109

/*
	DP_COPY_KEYFRAME parameters
	$edittype
*/

		DO_KEYXLATEX	= 7200
		DO_KEYXLATEY	= 7201
		DO_KEYXLATEZ	= 7202
		DO_KEYSCALEX	= 7203
		DO_KEYSCALEY	= 7204
		DO_KEYSCALEZ	= 7205
		DO_KEYROTATEX	= 7206
		DO_KEYROTATEY	= 7207
		DO_KEYROTATEZ	= 7208

		DO_KEYEYEX		= 7209
		DO_KEYEYEY		= 7210
		DO_KEYEYEZ		= 7211
		DO_KEYVIEWX		= 7212
		DO_KEYVIEWY		= 7213
		DO_KEYVIEWZ		= 7214
		DO_KEYFOV		= 7215
		DO_KEYTWIST		= 7216

		DO_KEYFIRST		= 7217
		DO_KEYLAST		= 7218
		DO_KEYTO		= 7219
		DO_KEYOFFSET	= 7220
		DO_KEYCPYNUMBER	= 7221

/*
	dp_delete		(DP_KEYFRAME)
	dp_delete_str	('keyfr')
*/

D_DELETE		= 8
	DP_KEYFRAME		= 80
	DP_COLUMN		= 81

/*
	dp_animateopts		(DP_ANIMATEOPTS)
	dp_animateopts_str	('opts')
*/

D_ANIMATE		= 9
	DP_ANIMATEOPTS	= 90

/*
*/

D_VIEW			= 10

/*
*/

D_RENAME		= 11

/*
*/

D_PATH			= 12

/*
*/

D_PARAMCRVS			= 13

/*
*/

D_MODEL			= 15

/*
 *  Path Definition Names
 *	Each #define that begins with PTH_ refers to a modeling main menu cell.Those
 *  that begin with PTHP_ refer to modeling popup selections under a cell. Those
 *  that begin with PTHO_ refer to modeling option selections under popup cells.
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
*/

PTH_NEXTOBJ		= 0

/*
	pthp_display		(PTHP_BETWEENS)
	pthp_display_str	('btwns')
*/

PTH_DISPLAY		= 1
	PTHP_BETWEENS	= 10
	PTHP_OBJECTS	= 11
	PTHP_TGLPATHS	= 12

/*
	pthp_settan		(PTHP_SETTAN)
	pthp_settan_str	('keybd')
*/

PTH_SETTAN		= 2
	PTHP_KEYBRD			= 20
	PTHP_LINEAR			= 21
	PTHP_ORIGINAL		= 22

/*
	pthp_tgllock		(PTHP_TANLOCK)
	pthp_tgllock_str	('lock')
*/

PTH_TGLLOCK		= 3
	PTHP_TANLOCK		= 30
	PTHP_TANUNLOCK		= 31

/*
*/

PTH_INSERTCV	= 4

/*
*/

PTH_PICKCV		= 5

/*
	pthp_move			(PTHP_CV)
	pthp_move_str		('cv')
*/

PTH_MOVE		= 6
	PTHP_CV			= 60
	PTHP_TANIN		= 61
	PTHP_TANOUT		= 62
	PTHP_BOTH		= 63

/*
*/

PTH_DELETECV	= 7

/*
	pthp_views			(PTHP_IN)
	pthp_views_str		('in')
*/

PTH_VIEWS		= 8
	PTHP_RESET			= 80
	PTHP_PREVIOUS		= 81
	PTHP_FOV			= 82
	PTHP_TWIST			= 83
	PTHP_TUMBLE			= 84
	PTHP_AUTOTUMBLE		= 881
	PTHP_AZIMINC		= 85
	PTHP_YAWPITCH		= 188
	PTHP_PAN			= 86
	PTHP_OUT			= 87
	PTHP_IN				= 88

/*
	pthp_animateopts		(PTHP_ANIMATEOPTS)
	pthp_animateopts_str	('opts')
*/

PTH_ANIMATE		= 9
	PTHP_ANIMATEOPTS	= 90

/*
*/

PTH_VIEW		= 10

/*
*/
PTH_COPY		= 11

/*
*/

PTH_PATHTIME	= 12

/*
*/

PTH_DOPE		= 13

/*
*/

PTH_PARAMCRVS	= 14

/*
*/

PTH_MODEL		= 15

/*
 *  Param Definition Names
 *	Each #define that begins with PAR_ refers to a modeling main menu cell.Those
 *  that begin with PARP_ refer to modeling popup selections under a cell. Those
 *  that begin with PARO_ refer to modeling option selections under popup cells.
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
*/

PAR_NEXTOBJ		= 0

/*
	parp_settan		(PARP_SETTAN)
	parp_settan_str	('keybd')
*/

PAR_SETTAN		= 2
	PARP_KEYBRD			= 20
	PARP_LINEAR			= 21
	PARP_ORIGINAL		= 22

/*
	parp_tgllock		(PARP_TANLOCK)
	parp_tgllock_str	('lock')
*/

PAR_TGLLOCK		= 3
	PARP_TANLOCK		= 30
	PARP_TANUNLOCK		= 31

/*
*/

PAR_INSERTCV	= 4

/*
*/

PAR_PICKCV		= 5
	PAR_PICKCVBYTIME	= 51
	PAR_PICKCURVE		= 52

/*
*/

PAR_MOVE		= 6

/*
*/

PAR_DELETECV	= 7

/*
	parp_views			(PARP_IN)
	parp_views_str		('dl in')
*/

PAR_VIEWS		= 8
	PARP_RESET			= 80
	PARP_PREVIOUS		= 81
	PARP_FOV			= 82
	PARP_TWIST			= 83
	PARP_TUMBLE			= 84
	PARP_AUTOTUMBLE		= 881
	PARP_AZIMINC		= 85
	PARP_YAWPITCH		= 188
	PARP_PAN			= 86
	PARP_OUT			= 87
	PARP_IN				= 88

/*
	parp_animateopts		(PARP_ANIMATEOPTS)
	parp_animateopts_str	('opts')
*/

PAR_ANIMATE		= 9
	PARP_ANIMATEOPTS	= 90

/*
*/

PAR_VIEW		= 10

/*
*/
PAR_COPY		= 11

/*
*/

PAR_PATH		= 12

/*
*/

PAR_DOPE		= 13

/*
*/

PAR_MODEL		= 15

/*
 *  Time Definition Names
 *	Each #define that begins with T_ refers to a modeling main menu cell.Those
 *  that begin with TP_ refer to modeling popup selections under a cell. Those
 *  that begin with TO_ refer to modeling option selections under popup cells.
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
*/

T_NEXTOBJ	= 0

/*
	pthp_display		(TP_BETWEENS)
	pthp_display_str	('btwns')
*/

T_DISPLAY		= 1
	TP_BETWEENS	= 10
	TP_OBJECTS	= 11
	TP_TGLPATHS	= 12

/*
	parp_settan		(PARP_SETTAN)
	parp_settan_str	('keybd')
*/

T_SETTAN		= 2
	TP_KEYBRD			= 20
	TP_LINEAR			= 21
	TP_ORIGINAL			= 22

/*
	tp_tgllock		(TP_TANLOCK)
	tp_tgllock_str	('lock')
*/

T_TGLLOCK		= 3
	TP_TANLOCK		= 30
	TP_TANUNLOCK	= 31

/*
*/

T_INSERTCV	= 4

/*
*/

T_PICKCV	= 5

/*
*/

T_MOVE		= 6

/*
*/

T_DELETECV	= 7

/*
	tp_views			(TP_IN)
	tp_views_str		('in')
*/

T_VIEWS		= 8
	TP_RESET			= 80
	TP_PREVIOUS			= 81
	TP_FOV				= 82
	TP_TWIST			= 83
	TP_TUMBLE			= 84
	TP_AUTOTUMBLE		= 881
	TP_AZIMINC			= 85
	TP_YAWPITCH			= 188
	TP_PAN				= 86
	TP_OUT				= 87
	TP_IN				= 88

/*
	tp_animateopts		(TP_ANIMATEOPTS)
	tp_animateopts_str	('opts')
*/

T_ANIMATE		= 9
	TP_ANIMATEOPTS	= 90

/*
*/

T_VIEW		= 10

/*
*/

T_PATH		= 12

/*
 *  Trimming Definition Names
 *	Each #define that begins with TR_ refers to a modeling main menu cell. Those
 *  that begin with TRP_ refer to modeling popup selections under a cell. Those
 *  that begin with TRO_ refer to modeling option selections under a popup cell.
 *  Note that some TRO_ defines have a "$edittype" where the default normally 
 *	is. These are editable cells, whose default values are defined in the WDL
 *  script.
 *  The constant declarations are grouped so all the popup selections 
 *  immediately follow the menu cell constant to which they are related.
 *  In the small comment just above each menu cell constant decl., the
 *  principal menu file, the associated popup and the WDL variables
 *  that take the named values are listed.  The form of the comment is:
 *		principle_menu_file.m
 *		popup_menu_file.m
 *		wdl_variable	(DEFAULT_VAL)
 *	All of the wdl_variables that take defaults are defined in wdlmod_vars.h
 *  All of the constants in this file have to be duplicated in wdl_const.h.
 */

/*
	trp_file			(TRP_RETRIEVE)
	trp_file_str		('retrieve')
*/

TR_FILE			= 0
	TRP_RETRIEVE		= 3
	TRP_STOREALL		= 2
	TRP_STOREACTMODEL	= 1
	TRP_LIST			= 0

/*
	trp_objtools		(TRP_ATTACH)
	trp_objtools_str	('attach')
*/

TR_OBJTOOLS		= 1
	TRP_ATTACH		= 12
	TRP_DETACH		= 11
	TRP_CLOSE		= 10

/*
	TRP_ATTACH parameters
	tro_attach_with_move		(FALSE)
*/

			TRO_FILLET		= 1230
			TRO_FIT			= 1231
			TRO_FILLET_BIAS	= 1232
			TRO_SEAM_WEIGHT	= 1233
			TRO_ATTACH		= 1234

/*
	TRP_DETACH parameters
	tro_detach_break		(TRUE)
	tro_detach_break_type	(TRO_BREAK_DUP)
	tro_detach_keep			(FALSE)
*/

		TRO_BREAK_DUP		= 110
		TRO_BREAK_BEFORE	= 111
		TRO_BREAK_AFTER		= 112

/*
	trp_crvtools		(TRP_ADDCRV)
	trp_crvtools_str	('add')
*/

TR_CRVTOOLS		= 2
	TRP_NEWCRV		= 27
	TRP_ADDCRV		= 26
	TRP_CUT_CURVE	= 24
	TRP_INSTANT_WEIGHT      = 28
	TRP_WEIGHT		= 23
	TRP_WADJUST		= 22
	TRP_DUPLCRV		= 21
	TRP_INST_DUPLCRV        = 29

/*
	TRP_NEWCRV & TRP_ADDCRV parameters
	tro_geometry_type		(TRO_BSPLINE)
*/

		TRO_BSPLINE		= 270
		TRO_CARDINAL	= 271
		TRO_LINEAR		= 272
		TRO_POLYGON		= 273

/*
	TRP_NEWCRV & TRP_ADDCRV parameters
	tro_beep_mode		(FALSE)
	tro_sticky_mode		(FALSE)
*/

/*
	trp_trim		(TRP_PROJECT)
	trp_trim_str	('proj')
*/

TR_TRIM		= 3
	TRP_PROJECT		= 30
	TRP_INTERSECT	= 31
	TRP_TRIM		= 32
	TRP_UNTRIM		= 33
	TRP_UVMAPPING	= 34

/*
	TRP_PROJECT parameters
	$edittype
	tro_proj_subdivisions
	tro_proj_tolerance
*/

		TRO_PROJ_CONSTRUCT_SUBDIVISIONS		= 3000
		TRO_PROJ_TARGET_SUBDIVISIONS		= 3001
		TRO_PROJ_CONSTRUCT_TOLERANCE		= 3002
		TRO_PROJ_TARGET_TOLERANCE			= 3003

/*
	TRP_INTERSECT parameters
	$edittype
	tro_isect_subdivisions
	tro_isect_tolerance
*/

		TRO_ISECT_CONSTRUCT_SUBDIVISIONS	= 3100
		TRO_ISECT_TARGET_SUBDIVISIONS		= 3101
		TRO_ISECT_CONSTRUCT_TOLERANCE		= 3102
		TRO_ISECT_TARGET_TOLERANCE			= 3103

/*
	TRP_UVMAPPING parameters

	tro_uvmap_umin
	tro_uvmap_umax
	tro_uvmap_vmin
	tro_uvmap_vmax
	tro_uvmap_divisions
*/

		TRO_UVMAP_UMIN				= 3200
		TRO_UVMAP_UMAX				= 3201
		TRO_UVMAP_VMIN				= 3202
		TRO_UVMAP_VMAX				= 3203
		TRO_UVMAP_DIVISIONS			= 3204
		TRO_UVMAP_PARAM				= 3205
		TRO_UVMAP_ARCLEN			= 3206

/*
 *  The pick attributes have a different numbering scheme than the other
 *  buttons because it sets a mask.
 *
 *				DANGER!
 *				*******
 *		These numbers *MUST* correspond to those in wdl_const.h!
 *
 */

/*
	trp_pick		(TRP_OBJECT)
	trp_pick_str	('obj')
*/


TR_PICK			= 4
	TRP_NOTHING			= 0x0000
	TRP_CVERTEX			= 0x0001
	TRP_SCAFFOLD		= 0x0002
	TRP_OBJECT			= 0x0004
	TRP_CURRENT			= 0x0010
	TRP_TEMPLATE		= 0x0020
	TRP_ANYTHING		= 0x003F
	TRP_ASSEMBLY		= 0x0100
	TRP_NAME			= 0x1000
	TRP_TRIM_CURVE		= 0x0200
	TRP_TRIM_CURVE_CV	= 0x0400
	TRP_EDIT_POINT		= 0x0800

/*
	trp_xform		(TRP_MOVE)
	trp_xform_str	('move')

	TRP_BOW, TRP_BEND and TRP_TAPER are special hooks for affecting
	PROPORTIONAL MODIFICATION using translation, rotation and
	non-proportional scaling operations.
*/

TR_XFORM	= 5
	TRP_TURNTABLE	= 574
	TRP_SMOOTH		= 573
	TRP_TAPER		= 572
	TRP_BEND		= 571
	TRP_BOW			= 570
	TRP_UNXFORM		= 56
	TRP_MOVE		= 55
	TRP_ROTATE		= 54
	TRP_SCALE		= 53
	TRP_NONPSCALE	= 52
	TRP_SHEAR		= 51
	TRP_SETPIVOT	= 50

/*
	TRP_SETPIVOT parameters
	tro_rot_pivot		(FALSE)
	tro_scale_pivot		(FALSE)
	tro_shear_pivot		(FALSE)
*/

/*
	PROPORTIONAL MODIFICATIAON parameters
	tro_pmod_type		(TRO_BOW)
*/

		TRO_BOW		= 570
		TRO_BEND	= 571
		TRO_TAPER	= 572
		TRO_SMOOTH	= 573

/*
	PROPORTIONAL MODIFICATIAON parameters
	$edittype
	tro_pmod_udegree
	tro_pmod_vdegree
	tro_pmod_uprec
	tro_pmod_vprec
	tro_pmod_usucc
	tro_pmod_vsucc
*/

	TRO_PMOD_UDEGREE	= 5710
	TRO_PMOD_VDEGREE	= 5711
	TRO_PMOD_UPREC		= 5712
	TRO_PMOD_VPREC		= 5713
	TRO_PMOD_USUCC		= 5714
	TRO_PMOD_VSUCC		= 5715

/*
	trp_delete		(TRP_DELACT)
	trp_delete_str	('del act')
*/

TR_DELETE	= 8
	TRP_DELACT	= 80
	TRP_DELHIST	= 81

/*
	trp_locator		(TRP_MOVE_LOCATOR)
	trp_locator_str	('move')
*/

TR_LOCATOR		= 13
	TRP_MOVE_LOCATOR	= 130
	TRP_SWITCH_LOCATOR	= 131
	TRP_SET_VECTOR		= 132

TR_QUIT		= 15

/*
 *	Menu customization definitions:
 */
M_EXTENSION       = 0x4000
WIRE_INPUT        = 0x01
WIRE_OUTPUTALL    = 0x02
WIRE_OUTPUTACTIVE = 0x04
PROC_WAIT         = 0x08
/*
 *	External applications can be invoked in any of the following modes:
 */
	WIRE_NONE_NOWAIT        = (M_EXTENSION)
	WIRE_NONE_WAIT          = (M_EXTENSION + PROC_WAIT)
	WIRE_IN_WAIT            = (M_EXTENSION + WIRE_INPUT  + PROC_WAIT)
	WIRE_ALLOUT_NOWAIT      = (M_EXTENSION + WIRE_OUTPUTALL)
	WIRE_ACTIVEOUT_NOWAIT   = (M_EXTENSION + WIRE_OUTPUTACTIVE)
	WIRE_ALLOUT_WAIT        = (M_EXTENSION + WIRE_OUTPUTALL + PROC_WAIT)
	WIRE_ACTIVEOUT_WAIT     = (M_EXTENSION + WIRE_OUTPUTACTIVE + PROC_WAIT)
	WIRE_ALLOUT_IN_WAIT     = (M_EXTENSION + WIRE_OUTPUTALL + WIRE_INPUT + PROC_WAIT)
	WIRE_ACTIVEOUT_IN_WAIT  = (M_EXTENSION + WIRE_OUTPUTACTIVE + WIRE_INPUT + PROC_WAIT)
/*
 *	Special escape for push/pop/stow type stuff:
 */
M_WINDOW_CONTROL	= 0x5000
M_WINDOW_PUSH		= 0x5001
M_WINDOW_POP		= 0x5002
M_WINDOW_STOW		= 0x5003
