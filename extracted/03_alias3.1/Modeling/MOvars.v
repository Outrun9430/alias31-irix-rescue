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
	File:		wdlmod_uvars.h
	Routines:	<none>
	Purpose:	WDL - Modleing level menu variables file
	Date:		Mon Jun  9 13:57:43 EDT 1986
	Author:		rak

	Mod Author:	W Ho
	Mod Date:	Date: 02/18/87  Time: 11:46:37 AM
	Mod:		Changed the default function in build surface as extrude
				instead of patch
	Mod Author:	Milan
	Mod Date:	Sat Mar 14 13:08:10 EST 1987
	Mod:		changed it back to patch

	Mod Author: Carol MacQueen
	Mod Date :	Date: 03/18/87  Time: 10:47:05 AM
	Mod:		Changed MO_ON and MO_OFF to TRUE and FALSE.

	Mod Author:	Milan
	Mod Date:	Mar 31 14:12:10 EST 1987
	Mod:		default function in bldmod to 'face' & MP_FACE

	Mod Author: Carol MacQueen
	Mod Date:	04/06/87  Time: 02:34:50 PM
	Mod:		Added new variables to implement Save, Exit and Go features.

	Mod Author: Wellie Ho
	Mod Date:	Date: 04/08/87  Time: 12:54:05 PM
	Mod:		Changed quick render sub-divisions from 6 to 4

	Mod Author: Angus Poon
	Mod Date:	Date: 04/08/87  Time: 12:54:05 PM
	Mod:		add patch variables

	Mod Author: Alok Saxena
	Mod Date:	Aug.10, 1987 , 11:10:20 EST	
	Mod:		file format vars(mo_file_format,mo_temp_file_format)

	Directory:	v2/modules/modeling/include
*/

mp_file			= MP_RETRIEVE
mp_file_str		= 'retrieve'

mp_objtools		= MP_PRIMITIVE
mp_objtools_str	= 'prim'

mp_crvtools		= MP_NEWCRV
mp_crvtools_str	= 'new'
mp_tools_pop_str = 'new'

mp_buildsurf	= MP_PATCH
mp_buildsurf_str= 'patch'

mp_pick			= MP_OBJECT
mp_pick_str		= 'object'

mp_xform		= MP_MOVE
mp_xform_str	= 'move'

mp_environ		= MP_SHOW_STATS
mp_environ_str	= 'mdl stat'

mp_grid			= MP_GRIDSPACING
mp_grid_str		= 'space'

mp_delete		= MP_DELACT
mp_delete_str	= 'active'

mp_views		= MP_TUMBLE
mp_views_str	= 'tumble'

mp_window		= MP_ALL
mp_window_str	= 'all'

mp_objdisplay		= MP_CRVPRECISION
mp_objdisplay_str	= 'curve'

mp_display		= MP_QUICK
mp_display_str	= 'qk ren'

mp_advanced		= MP_FF_FILLET
mp_advanced_str	= 'fillet'

mp_evaltool		= MP_CURVATURE
mp_evaltool_str	= 'srf crv'

mp_anim			= MP_CRCLMN
mp_last_anim	= MP_CRCLMN
mp_anim_str		= 'clmn'
mp_enter_param  = 0

mp_surf			= MP_SURF_USER_DEFINED
mp_surf_from	= MP_SURF_USER_DEFINED
mp_surf_str		= 'new'
mp_surf_done	= 0
mp_surf_maptype	= MP_SURF_COLOUR
mp_surf_temp_maptype = MP_SURF_COLOUR
mp_surf_action	= MP_SURF_CRVNONE
mp_surf_temp_action	= MP_SURF_CRVNONE

mp_goto			= CML_MAIN
mp_goto_str		= 'alias1'

/* OPTION MENU parameter declaration and assignment */

/* configuration options */

mo_mode_drag		= TRUE
mo_temp_mode_drag	= TRUE

mo_kybd_options		= MO_KYBD_ABS
mo_temp_kybd_options= MO_KYBD_ABS

/* store options file formats -- wire, iges, des, vda, dxf */

mo_file_format		= MO_WIRE
mo_temp_file_format	= MO_WIRE

mo_iges_option_0		= MO_IGES_BSPLINE
mo_temp_iges_option_0	= MO_IGES_BSPLINE
mo_iges_option_1		= MO_PRESERVE_SURF
mo_temp_iges_option_1	= MO_PRESERVE_SURF
mo_iges_option_2		= MO_TRIMMED_SURF
mo_temp_iges_option_2	= MO_TRIMMED_SURF
mo_vda_option			= MO_DEFAULT_HDR
mo_temp_vda_option		= MO_DEFAULT_HDR
mo_des_option			= MO_METRIC
mo_temp_des_option		= MO_METRIC
mo_dxf_option           = MO_3DOUTPUT
mo_temp_dxf_option      = MO_3DOUTPUT
mo_file_shaders 		= MO_FILE_SHADERS_REF
mo_temp_file_shaders	= MO_FILE_SHADERS_REF
mo_store_scale			= 10000
mo_temp_store_scale		= 10000
mo_file_comments		= FALSE
mo_temp_file_comments	= FALSE

/* store options -- store select */

mo_store_select_scope			= MO_STORE_ACTIVE
mo_temp_store_select_scope		= MO_STORE_ACTIVE

mo_store_select_anim			= TRUE
mo_temp_store_select_anim		= TRUE

mo_store_select_model			= TRUE
mo_temp_store_select_model		= TRUE

mo_store_select_attributes		= TRUE
mo_temp_store_select_attributes	= TRUE

/* store options -- store select */

mo_store_param_trans_x			= TRUE
mo_temp_store_param_trans_x		= TRUE
mo_store_param_trans_y			= TRUE
mo_temp_store_param_trans_y		= TRUE
mo_store_param_trans_z			= TRUE
mo_temp_store_param_trans_z		= TRUE
mo_store_param_rotate_x			= TRUE
mo_temp_store_param_rotate_x	= TRUE
mo_store_param_rotate_y			= TRUE
mo_temp_store_param_rotate_y	= TRUE
mo_store_param_rotate_z			= TRUE
mo_temp_store_param_rotate_z	= TRUE
mo_store_param_scale_x			= TRUE
mo_temp_store_param_scale_x		= TRUE
mo_store_param_scale_y			= TRUE
mo_temp_store_param_scale_y		= TRUE
mo_store_param_scale_z			= TRUE
mo_temp_store_param_scale_z		= TRUE

/* debugging options -- DBG,DUMP options  */

mo_dbg_flag_1 					= FALSE
mo_temp_dbg_flag_1				= FALSE
mo_dbg_flag_2 					= FALSE
mo_temp_dbg_flag_2				= FALSE
mo_dbg_flag_3 					= FALSE
mo_temp_dbg_flag_3				= FALSE
mo_dbg_flag_4 					= FALSE
mo_temp_dbg_flag_4				= FALSE
mo_dbg_float 					= 100
mo_temp_dbg_float				= 100
mo_dbg_int 						= -1
mo_temp_dbg_int					= -1

/*	debugging utilities	*/

mo_dbg_util_func				= MP_HIGH_GEOM
mo_temp_dbg_util_func 			= MP_HIGH_GEOM

/* retrieve options */

mo_keepwin		= FALSE
mo_temp_keepwin	= FALSE
mo_keepanim		= TRUE
mo_temp_keepanim = TRUE
mo_keepbackground		= TRUE
mo_temp_keepbackground = TRUE
mo_retrieve_scale			= 10000
mo_temp_retrieve_scale		= 10000
mo_group_ret		= FALSE
mo_temp_group_ret	= FALSE
mo_coalesce_srf_ret			= FALSE
mo_temp_coalesce_srf_ret	= FALSE


/* plot options */

mo_plot_scope				= MO_PLOT_ALL
mo_temp_plot_scope			= MO_PLOT_ALL
mo_plot_border				= TRUE
mo_temp_plot_border			= TRUE
mo_plot_scale				= MO_PLOT_RELATIVE
mo_temp_plot_scale			= MO_PLOT_RELATIVE
mo_plot_units				= MO_PLOT_CENTIMETERS
mo_temp_plot_units			= MO_PLOT_CENTIMETERS
mo_plot_world_space			= 100000
mo_temp_plot_world_space	= 100000
mo_plot_plot_space			= 100000
mo_temp_plot_plot_space		= 100000
mo_plot_xoffset				= 0
mo_temp_plot_xoffset		= 0
mo_plot_yoffset				= 0
mo_temp_plot_yoffset		= 0

/* SLA options */

mo_sla_absolute				= FALSE
mo_temp_sla_absolute		= FALSE
mo_sla_target				= MO_INCHES
mo_temp_sla_target			= MO_INCHES
mo_sla_center				= FALSE
mo_temp_sla_center			= FALSE
mo_sla_ascii				= FALSE
mo_temp_sla_ascii			= FALSE
mo_sla_abs_scale			= MO_SLA_ABS_DEFAULT
mo_temp_sla_abs_scale		= MO_SLA_ABS_DEFAULT
mo_sla_rel_scale			= MO_SLA_REL_DEFAULT
mo_temp_sla_rel_scale		= MO_SLA_REL_DEFAULT
mo_sla_vat_size				= MO_SLA_VAT_DEFAULT
mo_temp_sla_vat_size		= MO_SLA_VAT_DEFAULT

/* primitive options */

mo_prim_type				= MO_SPHERE
mo_temp_prim_type			= MO_SPHERE
mo_prim_geometry_type		= MO_BSPLINE
mo_temp_prim_geometry_type	= MO_BSPLINE
mo_prim_exact				= FALSE
mo_temp_prim_exact			= FALSE
mo_prim_caps				= 2
mo_temp_prim_caps			= 2
mo_sections					= 8
mo_temp_sections 			= 8
mo_sweep					= 36000
mo_temp_sweep				= 36000

/* ungroup options */
mo_ungrp_xform		= MO_KEEP_XFORM_OFF
mo_temp_ungrp_xform	= MO_KEEP_XFORM_OFF

/* group options */
mo_grp_type			= MO_GROUP_HIER
mo_temp_grp_type	= MO_GROUP_HIER

/* edit assembly options */
mo_edit_asm_type         = MO_ASSEMBLE_CLUSTER
mo_temp_edit_asm_type    = MO_ASSEMBLE_CLUSTER

/* disassemble options */
mo_disassemble_type      = MO_ASSEMBLE_CLUSTER
mo_temp_disassemble_type = MO_ASSEMBLE_CLUSTER

/* assemble options */
mo_assemble_type         = MO_ASSEMBLE_CLUSTER
mo_temp_assemble_type    = MO_ASSEMBLE_CLUSTER
mo_assemble_members      = MO_ASSEMBLE_EXCLUSIVE
mo_temp_assemble_members = MO_ASSEMBLE_EXCLUSIVE

/* pick assembly options */
mo_pick_assemble_type         = MO_ASSEMBLE_CLUSTER
mo_temp_pick_assemble_type    = MO_ASSEMBLE_CLUSTER

/* pick by name options */
mo_pickname_type         = MO_ASSEMBLE_CLUSTER
mo_temp_pickname_type    = MO_ASSEMBLE_CLUSTER
mo_pickname_active       = FALSE
mo_temp_pickname_active  = FALSE

/* ungroup options */
mo_ungrp_type		= MO_GROUP_HIER
mo_temp_ungrp_type	= MO_GROUP_HIER

/* light options */

mo_light_type		= MO_POINT
mo_temp_light_type	= MO_POINT
mo_decay			= 1
mo_temp_decay		= 1
mo_lightr			= 255
mo_temp_lightr		= 255
mo_lightg			= 255
mo_temp_lightg		= 255
mo_lightb			= 255
mo_temp_lightb		= 255
mo_intensity		= 10000
mo_temp_intensity	= 10000
mo_dropoff			= 20000
mo_temp_dropoff		= 20000
mo_cutoff			= 900000
mo_temp_cutoff		= 900000
mo_light_dirx			= 0
mo_temp_light_dirx		= 0
mo_light_diry			= 0
mo_temp_light_diry		= 0
mo_light_dirz			= 0
mo_temp_light_dirz		= 0

/* copy options */

mo_copy_geom_type		= MO_AS_COPY
mo_temp_copy_geom_type	= MO_AS_COPY
mo_cpynumber			= 1
mo_temp_cpynumber		= 1
mo_xlatex				= 0
mo_temp_xlatex			= 0
mo_xlatey				= 0
mo_temp_xlatey			= 0
mo_xlatez				= 0
mo_temp_xlatez			= 0
mo_rotatex				= 0
mo_temp_rotatex			= 0
mo_rotatey				= 0
mo_temp_rotatey			= 0
mo_rotatez				= 0
mo_temp_rotatez			= 0
mo_scalex				= 10000
mo_temp_scalex			= 10000
mo_scaley				= 10000
mo_temp_scaley			= 10000
mo_scalez				= 10000
mo_temp_scalez			= 10000
mo_cpgroup				= TRUE
mo_temp_cpgroup			= TRUE

/* NOTE : if mo_copy_geom_type = MO_AS_INST, mo_cpygroup MUST be TRUE */

/* close options */

mo_insert_knots			= FALSE
mo_temp_insert_knots	= FALSE
mo_close_fudge			= 50
mo_temp_close_fudge		= 50
mo_close_save_shape 		= TRUE
mo_temp_close_save_shape	= TRUE

/* reverse direction options */

mo_reverse_dir			= MO_REV_U
mo_temp_reverse_dir		= MO_REV_U

/* end tangent options */

mo_start_u_tan			= MO_STATIC
mo_temp_start_u_tan		= MO_STATIC
mo_start_v_tan			= MO_STATIC
mo_temp_start_v_tan		= MO_STATIC
mo_end_u_tan			= MO_STATIC
mo_temp_end_u_tan		= MO_STATIC
mo_end_v_tan			= MO_STATIC
mo_temp_end_v_tan		= MO_STATIC

/* offset options */

mo_temp_offset_interactive	= TRUE
mo_offset_interactive		= TRUE
mo_temp_offset_subdiv 		= 500
mo_offset_subdiv			= 500
mo_temp_off_knot_insrt_spc 	= FALSE
mo_off_knot_insrt_spc 		= FALSE
mo_temp_offset_dist 		= 100
mo_offset_dist				= 100
mo_temp_offset_tolrnc 		= 10
mo_offset_tolrnc			= 10
mo_temp_off_disp_density 	= 10
mo_off_disp_density			= 10
mo_temp_offset_density 		= 3
mo_offset_density			= 3

/* freeform fillet options */

mo_ff_constrn 				= MO_FF_CONSTRN_CIRC
mo_temp_ff_constrn 			= MO_FF_CONSTRN_CIRC

mo_ff_radius 				= 10000	/*really 1.00*/
mo_temp_ff_radius 			= 10000	/*really 1.00*/

mo_ff_blend 				= FALSE
mo_temp_ff_blend 			= FALSE
mo_ff_trim 					= FALSE
mo_temp_ff_trim				= FALSE

/* fillet options */

mo_temp_fillet_radius 		= 10000
mo_fillet_radius			= 10000
mo_temp_fillet_tolrnc 		= 10
mo_fillet_tolrnc			= 10
mo_temp_flt_profile_dist 	= 2000
mo_flt_profile_dist			= 2000
mo_temp_fillet_autopos		= FALSE
mo_fillet_autopos			= FALSE
mo_temp_fillet_pos 			= TRUE
mo_fillet_pos 				= TRUE
mo_temp_fillet_trim 		= FALSE
mo_fillet_trim 				= FALSE

/* align options */

mo_align_keep_orig			= FALSE 
mo_temp_align_keep_orig		= FALSE
mo_align_tangent_scaling		= FALSE
mo_temp_align_tangent_scaling	= FALSE
mo_align_mod_type			= MO_ALIGN_FIX_END 
mo_temp_align_mod_type		= MO_ALIGN_FIX_END
mo_align_snap_mode 			= MO_MODIFY_FIRST
mo_temp_align_snap_mode		= MO_MODIFY_FIRST
mo_align_align_mode 		= MO_MODIFY_FIRST
mo_temp_align_align_mode	= MO_MODIFY_FIRST

/* attach options */

mo_attach_keep_orig			= FALSE 
mo_temp_attach_keep_orig	= FALSE
mo_attach_insert_knots		= FALSE 
mo_temp_attach_insert_knots	= FALSE
mo_attach_insert_pos 		= 1000
mo_temp_attach_insert_pos	= 1000
mo_attach_mod_type			= MO_ATTACH 
mo_temp_attach_mod_type		= MO_ATTACH
mo_fillet_bias 				= 5000
mo_temp_fillet_bias			= 5000
mo_seam_weight 				= 10000
mo_temp_seam_weight			= 10000

/* detach options */

mo_detach_keep				= FALSE
mo_temp_detach_keep			= FALSE
mo_detach_interactive		= FALSE
mo_temp_detach_interactive	= FALSE

/* curve options */

mo_geometry_type		= MO_BSPLINE
mo_temp_geometry_type 	= MO_BSPLINE
mo_construct_mode		= MO_CV
mo_temp_construct_mode	= MO_CV
mo_beep_mode  			= FALSE
mo_temp_beep_mode  		= FALSE
mo_knot_spacing			= MO_UNIFORM
mo_temp_knot_spacing	= MO_UNIFORM
mo_addcv_preprocess		= TRUE			/* Not actually in the option box.	*/

/* duplicate curve options */

mo_dupl_fit						= MO_FIT_OFF
mo_temp_dupl_fit				= MO_FIT_OFF 
mo_dupl_interactive				= FALSE
mo_temp_dupl_interactive		= FALSE
mo_dupl_fit_tol					= 100
mo_temp_dupl_fit_tol			= 100
mo_dpl_end_condition			= MO_END_CUBIC
mo_temp_dpl_end_condition		= MO_END_CUBIC
mo_dpl_knot_spacing				= MO_UNIFORM
mo_temp_dpl_knot_spacing		= MO_UNIFORM


/* adjust intersection options */

mo_modificn 				= MO_MODIFICN_GLOBAL
mo_temp_modificn 			= MO_MODIFICN_GLOBAL
mo_intpt 					= MO_INTPT_VIEW
mo_temp_intpt 				= MO_INTPT_VIEW
mo_segseln 					= MO_SEGSELN_AUTO
mo_temp_segseln 			= MO_SEGSELN_AUTO
mo_startmod					= MO_STARTMOD_TANFIXED
mo_temp_startmod 			= MO_STARTMOD_TANFIXED
mo_endmod 					= MO_ENDMOD_TANFIXED
mo_temp_endmod 				= MO_ENDMOD_TANFIXED
mo_keeporig					= MO_KEEPORIG_OFF
mo_temp_keeporig			= MO_KEEPORIG_OFF

/* thin curve options */

/* thin curve tolerance is same as curve fit tolerance */
mo_temp_thincrvtol		 = 10000	/* is really 0.01 */
mo_thincrvtol			 =	10000	/* is really 0.01 */

mo_temp_thincrv_keeporig =  MO_THINCRV_KEEPORIG_OFF
mo_thincrv_keeporig		 = 	MO_THINCRV_KEEPORIG_OFF

mo_temp_thinfactor = 100
mo_thinfactor = 100	/* is really 1.0 */

/* composite curve options */

mo_auto_direction	 = MO_AUTODIR_ON
mo_temp_auto_direction = MO_AUTODIR_ON

/* fit bspline options */

mo_end_condition			= MO_END_CUBIC
mo_temp_end_condition		= MO_END_CUBIC
mo_fit_type					= MO_CUBIC_FIT
mo_temp_fit_type			= MO_CUBIC_FIT
mo_fit_tol					= 100
mo_temp_fit_tol				= 100
mo_chord_h_ratio			= FALSE
mo_temp_chord_h_ratio		= FALSE
mo_val_chord_h_ratio		= 10000
mo_temp_val_chord_h_ratio	= 10000
mo_fit_knot_spacing			= MO_CHORD_LENGTH
mo_temp_fit_knot_spacing	= MO_CHORD_LENGTH

mo_fit_start_utan_x			= 10000
mo_temp_fit_start_utan_x	= 10000
mo_fit_start_utan_y			= 0
mo_temp_fit_start_utan_y	= 0
mo_fit_start_utan_z			= 0
mo_temp_fit_start_utan_z	= 0

mo_fit_end_utan_x			= -10000
mo_temp_fit_end_utan_x		= -10000
mo_fit_end_utan_y			= 0
mo_temp_fit_end_utan_y		= 0
mo_fit_end_utan_z			= 0
mo_temp_fit_end_utan_z		= 0

mo_fit_start_vtan_x			= 10000
mo_temp_fit_start_vtan_x	= 10000
mo_fit_start_vtan_y			= 0
mo_temp_fit_start_vtan_y	= 0
mo_fit_start_vtan_z			= 0
mo_temp_fit_start_vtan_z	= 0

mo_fit_end_vtan_x			= -10000
mo_temp_fit_end_vtan_x		= -10000
mo_fit_end_vtan_y			= 0
mo_temp_fit_end_vtan_y		= 0
mo_fit_end_vtan_z			= 0
mo_temp_fit_end_vtan_z		= 0

/* weight options */

mo_weight_increment			= 3
mo_temp_weight_increment	= 3

/* boundary options */

mo_tolerance			= 1000000
mo_temp_tolerance		= 1000000
mo_bound_type			= MO_COONS
mo_temp_bound_type		= MO_COONS
mo_prim_blender			= MO_PRIMB_CUBIC
mo_temp_prim_blender	= MO_PRIMB_CUBIC
mo_sec_blender			= MO_SECB_CUBIC
mo_temp_sec_blender		= MO_SECB_CUBIC
mo_bcurve1				= FALSE
mo_temp_bcurve1			= FALSE
mo_bcurve2				= FALSE
mo_temp_bcurve2			= FALSE
mo_bcurve3				= FALSE
mo_temp_bcurve3			= FALSE
mo_bcurve4				= FALSE
mo_temp_bcurve4			= FALSE
mo_bkeep_profiles		= FALSE
mo_temp_bkeep_profiles	= FALSE

/* patch options */

mo_patch_tol			= 50000
mo_temp_patch_tol		= 50000
mo_patch_type			= MO_PARAM_BASED
mo_temp_patch_type		= MO_PARAM_BASED
mo_patch_subdiv			= 1
mo_temp_patch_subdiv	= 1
mo_patch_geom_type 		= MO_CUBIC_PATCH
mo_temp_patch_geom_type	= MO_CUBIC_PATCH
mo_pcurve1				= FALSE
mo_temp_pcurve1			= FALSE
mo_pcurve2				= FALSE
mo_temp_pcurve2			= FALSE
mo_pkeep_profiles		= FALSE
mo_temp_pkeep_profiles	= FALSE
mo_p_single_surface		= TRUE
mo_temp_p_single_surface = TRUE

	
/* extrude & revolve options*/

mo_keep_extrud_profiles 	 = TRUE
mo_temp_keep_extrud_profiles = TRUE

/*	skin options	*/

mo_skin_knot_spacing	  = MO_CHORD_LENGTH
mo_temp_skin_knot_spacing = MO_CHORD_LENGTH
mo_keep_profiles		= TRUE
mo_temp_keep_profiles	= TRUE
mo_skin_extrapolate			= TRUE
mo_temp_skin_extrapolate	= TRUE
mo_extrudecaps			= MO_EXTRUDECAPS2
mo_temp_extrudecaps		= MO_EXTRUDECAPS2
mo_extrudetype			= MO_EXTRUDETUBE
mo_temp_extrudetype		= MO_EXTRUDETUBE
mo_skintype				= MO_SKINOPEN
mo_temp_skintype		= MO_SKINOPEN
mo_skin_geom_type		= MO_CUBIC_SKIN
mo_temp_skin_geom_type	= MO_CUBIC_SKIN

/*	revolve options	*/

mo_revolvecaps			= MO_REVOLVECAPS2
mo_temp_revolvecaps		= MO_REVOLVECAPS2
mo_revolve_axis			= REVOLVE_Z
mo_temp_revolve_axis	= REVOLVE_Z
mo_revolve_exact		= FALSE
mo_temp_revolve_exact	= FALSE
mo_revolve_geometry_type		= MO_BSPLINE
mo_temp_revolve_geometry_type	= MO_BSPLINE
mo_revsections			= 8
mo_temp_revsections		= 8
mo_degrees				= 36000
mo_temp_degrees			= 36000

/* pivot options */

mo_rot_pivot		= TRUE
mo_temp_rot_pivot	= TRUE
mo_scale_pivot		= TRUE
mo_temp_scale_pivot	= TRUE

/* proportional modification options */

mo_pmod_type			= MO_BOW
mo_temp_pmod_type		= MO_BOW

mo_pmod_udegree			= 100
mo_temp_pmod_udegree		= 100
mo_pmod_vdegree			= 100
mo_temp_pmod_vdegree		= 100
mo_pmod_uprec			= 0
mo_temp_pmod_uprec		= 0
mo_pmod_vprec			= 0
mo_temp_pmod_vprec		= 0
mo_pmod_usucc			= 0
mo_temp_pmod_usucc		= 0
mo_pmod_vsucc			= 0
mo_temp_pmod_vsucc		= 0

/* mass property options */

mo_volume			= TRUE
mo_temp_volume		= TRUE
mo_surf_area		= TRUE
mo_temp_surf_area	= TRUE
mo_centroid			= TRUE
mo_temp_centroid	= TRUE
mo_moment			= TRUE
mo_temp_moment		= TRUE
mo_1st_moment		= TRUE
mo_temp_1st_moment	= TRUE
mo_2nd_moment		= TRUE
mo_temp_2nd_moment	= TRUE

/* show stats options */

mo_stats_interact			= MO_STATSKEEP
mo_temp_stats_interact		= MO_STATSKEEP
mo_stats_transparency		= FALSE
mo_temp_stats_transparency	= FALSE

/* linear dimension options */

mo_ldimen_defined_state			= FALSE
mo_temp_ldimen_defined_state	= FALSE
mo_ldimen_number		= 1
mo_temp_ldimen_number	= 1
mo_lmu_distance			= MO_CENTIMETERS
mo_temp_lmu_distance	= MO_CENTIMETERS
mo_lsu_distance			= MO_MILLIMETERS
mo_temp_lsu_distance	= MO_MILLIMETERS
mo_lpu_distance			= MO_MILLIMETERS
mo_temp_lpu_distance	= MO_MILLIMETERS

mo_scaling_lmu			= 10000
mo_temp_scaling_lmu		= 10000
mo_scaling_lsu			= 10000
mo_temp_scaling_lsu		= 10000
mo_scaling_lpu			= 10000
mo_temp_scaling_lpu		= 10000

mo_maintain_lgrid_spacing		= TRUE
mo_temp_maintain_lgrid_spacing	= TRUE

/* angular dimension options */

mo_adimen_defined_state			= FALSE
mo_temp_adimen_defined_state	= FALSE
mo_adimen_number		= 1
mo_temp_adimen_number	= 1
mo_amu_angle			= MO_ANG_DEGREES
mo_temp_amu_angle		= MO_ANG_DEGREES
mo_asu_angle			= MO_ANG_MINUTES
mo_temp_asu_angle		= MO_ANG_MINUTES
mo_apu_angle			= MO_ANG_SECONDS
mo_temp_apu_angle		= MO_ANG_SECONDS

mo_scaling_amu			= 10000
mo_temp_scaling_amu		= 10000
mo_scaling_asu			= 10000
mo_temp_scaling_asu		= 10000
mo_scaling_apu			= 10000
mo_temp_scaling_apu		= 10000

/* tolerance table options */
/* Note: these values should be kept the same as those defined in  */
/*	Modeling/stats/tolerance.c 									*/

mo_tol_crv_fit					= 10000 	/* is really 0.01 */
mo_temp_tol_crv_fit 			= 10000 	/* is really 0.01 */
mo_tol_continuity_angle			= 100000 	/* is really 0.1 */
mo_temp_tol_continuity_angle 	= 100000	/* is really 0.1 */
mo_tol_checkpoints				= 5
mo_temp_tol_checkpoints 		= 5
mo_tol_maxsurfspans 			= 25
mo_temp_tol_maxsurfspans 		= 25

/* values below are current linear/angular dimension units, and cannot be
changed from the tolerance table option box */
mo_tol_lin_unit 				= mo_lmu_distance
mo_tol_ang_unit 				= mo_amu_angle


/* measure options */

mo_measure_type		= MO_LINEAR_DISTANCE
mo_temp_measure_type= MO_LINEAR_DISTANCE
mo_arc_error			= 10
mo_temp_arc_error		= 10

/* volume options */

mo_volume_type				= MO_SOLID
mo_temp_volume_type			= MO_SOLID
mo_volume_boundary			= FALSE
mo_temp_volume_boundary		= FALSE
mo_volume_axis				= MO_VOLUME_AXIS_Z
mo_temp_volume_axis		= MO_VOLUME_AXIS_Z
mo_volume_min_bound			= -1000000
mo_temp_volume_min_bound	= -1000000
mo_volume_max_bound			= 1000000
mo_temp_volume_max_bound	= 1000000
mo_volume_thickness			= 500000
mo_temp_volume_thickness	= 500000
mo_volume_precision			= 16
mo_temp_volume_precision	= 16

/* set coord options */

mo_coordinate_sys		= MO_WORLD_COORD
mo_temp_coordinate_sys	= MO_WORLD_COORD

/* set construction plane options */

mo_construct_type		= MO_ORTHOGRAPHIC
mo_temp_construct_type	= MO_ORTHOGRAPHIC

/* grid spacing options */

mo_grdspace_by_move			= FALSE
mo_temp_grdspace_by_move	= FALSE
mo_temp_grdmesh				= 10000
mo_grdmesh                  = 10000
mo_grid_labels				= FALSE
mo_temp_grid_labels			= FALSE
mo_temp_grddots				= 1
mo_grddots                  = 1
mo_grid_all_windows			= TRUE
mo_temp_grid_all_windows	= TRUE

/* snap mode toggle vars */

mo_magmode 					= FALSE
mo_snapgrid					= FALSE

/* perspective window grid options */
mo_persp_grid_extent 		= 3200
mo_temp_persp_grid_extent	= 3200

/* grid set options */

mo_cpc_interactive			= FALSE
mo_temp_cpc_interactive		= FALSE
mp_cpc_exec 				= POP

/* rotate construction plane options */

mo_cp_rot_x					= 0
mo_temp_cp_rot_x			= 0
mo_cp_rot_y					= 0
mo_temp_cp_rot_y			= 0
mo_cp_rot_z					= 0
mo_temp_cp_rot_z			= 0
mo_originx					= 0
mo_temp_originx				= 0
mo_originy					= 0
mo_temp_originy				= 0
mo_originz					= 0
mo_temp_originz				= 0
mo_axis1_x					= 10000
mo_temp_axis1_x				= 10000
mo_axis1_y					= 0
mo_temp_axis1_y				= 0
mo_axis1_z					= 0
mo_temp_axis1_z				= 0
mo_axis2_x					= 0
mo_temp_axis2_x				= 0
mo_axis2_y					= 10000
mo_temp_axis2_y				= 10000
mo_axis2_z					= 0
mo_temp_axis2_z				= 0

/* grid previous options */

mo_grdprev					= MO_CUR_WIND
mo_temp_grdprev				= MO_CUR_WIND

/* grid reset options */

mo_grdreset					= MO_CUR_WIND
mo_temp_grdreset				= MO_CUR_WIND

/* delete windows options */

mo_delwind					= MO_STATS_LAYER
mo_temp_delwind				= MO_STATS_LAYER


/* delete all  options */

mo_delshaders				= TRUE
mo_temp_delshaders			= TRUE

/* views options */

mo_eyex					= 0
mo_temp_eyex			= 0
mo_eyey					= 0
mo_temp_eyey			= 0
mo_eyez					= 0
mo_temp_eyez			= 0
mo_viewx		 		= 0
mo_temp_viewx		 	= 0
mo_viewy		 		= 0
mo_temp_viewy		 	= 0
mo_viewz		 		= 0
mo_temp_viewz		 	= 0
mo_upx					= 0
mo_temp_upx				= 0
mo_upy					= 0
mo_temp_upy				= 0
mo_upz					= 0
mo_temp_upz				= 0
mo_zoom					= 400000
mo_temp_zoom			= 400000
mo_tumble_centre_type		= MO_WORLD_POINT
mo_temp_tumble_centre_type	= MO_WORLD_POINT
mo_world_point_x 		= 0
mo_temp_world_point_x	= 0
mo_world_point_y 		= 0
mo_temp_world_point_y	= 0
mo_world_point_z 		= 0
mo_temp_world_point_z	= 0
mo_persp_gain			= 10000
mo_temp_persp_gain		= 10000
mo_scaling				= MO_PROPORTIONAL
mo_temp_scaling			= MO_PROPORTIONAL

/* views->turntable options */

mo_trntbl_axis 			= REVOLVE_Z
mo_temp_trntbl_axis		= REVOLVE_Z
mo_trntbl_dir 			= MO_TRNTBL_POS
mo_temp_trntbl_dir		= MO_TRNTBL_POS
mo_trntbl_pivot			= MO_TRNTBL_ORIGIN
mo_temp_trntbl_pivot	= MO_TRNTBL_ORIGIN
mo_trntbl_rate 			= 6000
mo_temp_trntbl_rate		= 6000
mo_trntbl_file 			= FALSE
mo_temp_trntbl_file		= FALSE

/* windows->default  options */
mo_windef 		= MO_WINDEF_USER
mo_temp_windef 	= MO_WINDEF_USER

/* newwin options */

mo_newwin			= MO_FRONT
mo_temp_newwin		= MO_FRONT

/* show layer option */
/* note: mo_[temp_]paramlayer only appears at ANIM level */

mo_prompthist		= FALSE
mo_statslayer		= TRUE
mo_temp_statslayer	= TRUE
mo_infolayer		= TRUE
mo_temp_infolayer	= TRUE
mo_paramlayer		= TRUE
mo_temp_parmlayer	= TRUE
mo_applayer			= TRUE
mo_temp_applayer	= TRUE
mo_applicons		= TRUE
mo_temp_applicons	= TRUE

/* reopen option */

mo_windreopen		= MO_ALLAYERS
mo_temp_windreopen	= MO_ALLAYERS

/*  visible options */

mo_visible_scope			= MO_VISIBLE_ALL
mo_temp_visible_scope 		= MO_VISIBLE_ALL

/*  xsection options */

mo_xsection_usage_x			= TRUE
mo_temp_xsection_usage_x	= TRUE
mo_xsection_usage_y			= TRUE
mo_temp_xsection_usage_y	= TRUE
mo_xsection_usage_z			= TRUE
mo_temp_xsection_usage_z	= TRUE

mo_xsection_start_x			= -10000
mo_temp_xsection_start_x	= -10000
mo_xsection_start_y			= -10000
mo_temp_xsection_start_y	= -10000
mo_xsection_start_z			= -10000
mo_temp_xsection_start_z	= -10000

mo_xsection_end_x			= 10000
mo_temp_xsection_end_x		= 10000
mo_xsection_end_y			= 10000
mo_temp_xsection_end_y		= 10000
mo_xsection_end_z			= 10000
mo_temp_xsection_end_z		= 10000

mo_xsection_step_x			= 10000
mo_temp_xsection_step_x		= 10000
mo_xsection_step_y			= 10000
mo_temp_xsection_step_y		= 10000
mo_xsection_step_z			= 10000
mo_temp_xsection_step_z		= 10000

mo_xsection_tolerance		= 100
mo_temp_xsection_tolerance	= 100
mo_xsection_subdivision		= 3
mo_temp_xsection_subdivision= 3

/* patch precision option */

mo_patch_precision		= MO_PREC_BOTH
mo_temp_patch_precision	= MO_PREC_BOTH

/* display objects options for subdivision*/

mo_sbdv_funct			= MO_SBDV_LOADVARS

mo_sbdv_edit			= MO_SBDV_ACTOBJ
mo_temp_sbdv_edit		= MO_SBDV_ACTOBJ

mo_gsbdv_type			= MO_SBDV_NONADAPT
mo_temp_gsbdv_type		= MO_SBDV_NONADAPT
mo_gsbdv_min			= 2
mo_temp_gsbdv_min		= 2
mo_gsbdv_max			= 16
mo_temp_gsbdv_max		= 16
mo_gsbdv_thresh			= 00960
mo_temp_gsbdv_thresh	= 00960
mo_gsbdv_u				= 4
mo_temp_gsbdv_u			= 4
mo_gsbdv_v				= 4
mo_temp_gsbdv_v			= 4

mo_osbdv_type			= MO_SBDV_NONADAPT
mo_temp_osbdv_type		= MO_SBDV_NONADAPT
mo_osbdv_min			= 2
mo_temp_osbdv_min		= 2
mo_osbdv_max			= 16
mo_temp_osbdv_max		= 16
mo_osbdv_thresh			= 00960
mo_temp_osbdv_thresh	= 00960
mo_osbdv_u				= 4
mo_temp_osbdv_u			= 4
mo_osbdv_v				= 4
mo_temp_osbdv_v			= 4

/* display modes options */

mo_tgl_options				= MO_ALL_WIND
mo_temp_tgl_options			= MO_ALL_WIND

mo_tgl_model_options		= MO_ALL_WIND
mo_temp_tgl_model_options	= MO_ALL_WIND

mo_tgl_camera_options		= MO_ALL_WIND
mo_temp_tgl_camera_options	= MO_ALL_WIND

mo_disp_frustrum_options		= MO_FRUSTRUM_HALF
mo_temp_disp_frustrum_options	= MO_FRUSTRUM_HALF

mo_disp_hull			= TRUE
mo_temp_disp_hull		= TRUE
mo_disp_edit			= TRUE
mo_temp_disp_edit		= TRUE
mo_disp_cv				= TRUE
mo_temp_disp_cv			= TRUE
mo_disp_trim_cv			= TRUE
mo_temp_disp_trim_cv	= TRUE

mo_disp_object		= MO_ALL_OBJECTS
mo_temp_disp_object	= MO_ALL_OBJECTS

mo_tgl_shade_display		= MO_TGL_SHADE_CONT
mo_temp_tgl_shade_display	= MO_TGL_SHADE_CONT
mo_tgl_shade_options		= MO_ALL_WIND
mo_temp_tgl_shade_options	= MO_ALL_WIND

/* smooth line options */

mo_smooth_quality			= MO_SMOOTH_QUALITY_BETTER
mo_temp_smooth_quality		= mo_smooth_quality
mo_smooth_grids             = MO_SMOOTH_GRIDS_PERSP
mo_temp_smooth_grids        = mo_smooth_grids

/* quick wire options */

mo_qkwire_ret 				= FALSE
mo_temp_qkwire_ret			= FALSE
mo_qkwire_quality 			= 300
mo_temp_qkwire_quality		= 300
mo_qkwire_all 				= FALSE
mo_temp_qkwire_all			= FALSE

/* swept surface options */

mo_swept_concrvs 		= MO_SWEPT_CONCRVS_ON 
mo_temp_swept_concrvs	= MO_SWEPT_CONCRVS_ON 
mo_swept_sweepmode  	= MO_SWEPT_SWPMODE_PARA
mo_temp_swept_sweepmode	= MO_SWEPT_SWPMODE_PARA
mo_swept_swproj	 		= MO_SWEPT_SWPROJ_ACTIVEWIN
mo_temp_swept_swproj 	= MO_SWEPT_SWPROJ_ACTIVEWIN
mo_swept_thin 			= MO_SWEPT_THIN_ON
mo_temp_swept_thin  	= MO_SWEPT_THIN_ON
mo_swept_surfeval 	 	= MO_SWEPT_SURFEVAL_OFF
mo_temp_swept_surfeval 	= MO_SWEPT_SURFEVAL_OFF
mo_sweep_pivots 		= MO_SWEPT_PIVOTS_AUTO
mo_temp_sweep_pivots  	= MO_SWEPT_PIVOTS_AUTO
mo_swept_fixedcrv		= MO_SWEPT_FIXEDCRV_GEN
mo_temp_swept_fixedcrv	= MO_SWEPT_FIXEDCRV_GEN
mo_scale_xform 		 	= 10000
mo_temp_scale_xform  	= 10000
mo_rotate_xform 	 	= 0
mo_temp_rotate_xform  	= 0
mo_swept_crvseg 	   	= MO_SWEPT_CRVSEG_OFF
mo_temp_swept_crvseg  	= MO_SWEPT_CRVSEG_OFF

/* birail options */

mo_gencrvs 				= MO_GENCRVS_ONE
mo_temp_gencrvs 		= MO_GENCRVS_ONE
mo_concrvs 				= MO_CONCRVS_ON
mo_temp_concrvs 		= MO_CONCRVS_ON
mo_sweepmode 			= MO_SWPMODE_PROP
mo_temp_sweepmode 		= MO_SWPMODE_PROP
mo_birail_swproj	 	= MO_BIRAIL_SWPROJ_ACTIVEWIN
mo_temp_birail_swproj 	= MO_BIRAIL_SWPROJ_ACTIVEWIN
mo_birail_thin 			= MO_BIRAIL_THIN_ON
mo_temp_birail_thin  	= MO_BIRAIL_THIN_ON
mo_surfeval 			= MO_SURFEVAL_OFF
mo_temp_surfeval 		= MO_SURFEVAL_OFF
mo_contsgc 				= MO_CONTSGC_OFF
mo_temp_contsgc 		= MO_CONTSGC_OFF
mo_contegc 				= MO_CONTEGC_OFF
mo_temp_contegc 		= MO_CONTEGC_OFF
mo_transform 			= MO_TRANSFORM_SCALE
mo_temp_transform 		= MO_TRANSFORM_SCALE
mo_blend 				= MO_BLEND_ON
mo_temp_blend 			= MO_BLEND_ON
mo_crvseg 				= MO_CRVSEG_OFF
mo_temp_crvseg 			= MO_CRVSEG_OFF

/* square surface options */

mo_square_concrvs 		= MO_SQUARE_CONCRVS_ON 
mo_temp_square_concrvs	= MO_SQUARE_CONCRVS_ON 

mo_square_blendmode 		= MO_SQUARE_BLENDMODE_LINEAR 
mo_temp_square_blendmode	= MO_SQUARE_BLENDMODE_LINEAR

mo_square_contin_b1			= MO_SQUARE_CONTINB1_OFF
mo_temp_square_contin_b1 	= MO_SQUARE_CONTINB1_OFF

mo_square_contin_b2			= MO_SQUARE_CONTINB2_OFF
mo_temp_square_contin_b2 	= MO_SQUARE_CONTINB2_OFF

mo_square_contin_b3			= MO_SQUARE_CONTINB3_OFF
mo_temp_square_contin_b3 	= MO_SQUARE_CONTINB3_OFF

mo_square_contin_b4			= MO_SQUARE_CONTINB4_OFF
mo_temp_square_contin_b4 	= MO_SQUARE_CONTINB4_OFF

mo_square_surfeval 	 		= MO_SQUARE_SURFEVAL_OFF
mo_temp_square_surfeval 	= MO_SQUARE_SURFEVAL_OFF

mo_square_dataredn 			= MO_SQUARE_DATAREDN_OFF
mo_temp_square_dataredn 	= MO_SQUARE_DATAREDN_OFF

mo_square_blend				= MO_SQUARE_BLEND_ON
mo_temp_square_blend		= MO_SQUARE_BLEND_ON

mo_square_tanscale_u		= 100	/* these 4 values are really 1.00 */
mo_temp_square_tanscale_u	= 100

mo_square_tanscale_v		= 100
mo_temp_square_tanscale_v	= 100

/* n-sided surface default options */

mo_nsided_blendmode = MO_NSIDED_BLENDMODE_CUBIC
mo_temp_nsided_blendmode = MO_NSIDED_BLENDMODE_CUBIC

mo_nsided_num_sides = MO_NSIDED_N_SIDES
mo_temp_nsided_num_sides = MO_NSIDED_N_SIDES

mo_nsided_continuity = MO_NSIDED_CONTINUITY_ON
mo_temp_nsided_continuity = MO_NSIDED_CONTINUITY_ON

mo_nsided_rebuild = MO_NSIDED_REBUILD_ON
mo_temp_nsided_rebuild = MO_NSIDED_REBUILD_ON

mo_nsided_keeporig = MO_NSIDED_KEEPORIG_ON
mo_temp_nsided_keeporig = MO_NSIDED_KEEPORIG_ON

/* curve curvature options */

mo_dispmode 			= MO_DISPMODE_CONTINUOUS
mo_temp_dispmode 		= MO_DISPMODE_CONTINUOUS

mo_windows 			= MO_WINDOWS_ALL
mo_temp_windows 		= MO_WINDOWS_ALL

mo_plotvalue 			= MO_PLOTVAL_CRV
mo_temp_plotvalue 		= MO_PLOTVAL_CRV

mo_plotscale 			= 10000
mo_temp_plotscale		= 10000

mo_scaletype 			= MO_SCALETYPE_LINEAR
mo_temp_scaletype		= MO_SCALETYPE_LINEAR

mo_crvdentype 			= MO_CRVDEN_PERSPAN
mo_temp_crvdentype 		= MO_CRVDEN_PERSPAN

mo_crvdisplay 			= MO_CRVDISPLAY_COMB
mo_temp_crvdisplay 		= MO_CRVDISPLAY_COMB

mo_maxcrvlength 		= 1000000
mo_temp_maxcrvlength 		= 1000000

mo_crvdenval 			= 10
mo_temp_crvdenval 		= 10

/* quick render options */

mo_qr_turbo_preproc		= FALSE
mo_qr_temp_turbo_preproc= FALSE
mo_qr_turbo_shade		= FALSE
mo_qr_temp_turbo_shade	= FALSE
mo_qr_mode				= RP_IRIS
mo_qr_temp_mode			= RP_IRIS
mo_qr_shading			= TRUE
mo_qr_temp_shading		= TRUE
mo_qr_quality			= QR_TEXTURE
mo_qr_temp_quality		= QR_TEXTURE
mo_qr_sun				= TRUE
mo_qr_temp_sun			= TRUE
mo_qr_active			= FALSE
mo_qr_temp_active		= FALSE
mo_qr_output			= FALSE
mo_qr_temp_output		= FALSE
mo_qr_subdivisions		= TRUE
mo_qr_temp_subdivisions	= TRUE
mo_qr_background		= FALSE
mo_qr_temp_background	= FALSE

mo_qr_background		= FALSE
mo_qr_temp_background	= FALSE

/* curvature rendering options */

mo_curv_active			= FALSE
mo_curv_temp_active		= FALSE
mo_curv_autorange		= FALSE
mo_curv_temp_autorange	= FALSE
mo_curv_windowup        = FALSE
mo_curv_temp_windowup   = FALSE

/* highlight rendering options */

mo_hl_active			= FALSE
mo_hl_temp_active		= FALSE
mo_hl_display			= TRUE
mo_hl_temp_display		= TRUE
mo_hl_range_set			= TRUE
mo_hl_temp_range_set	= TRUE
mo_hl_bycolour          = TRUE
mo_hl_temp_bycolour     = TRUE
mo_hl_adapt             = 1000000
mo_hl_temp_adapt        = 1000000
mo_hl_windowup          = FALSE
mo_hl_temp_windowup     = FALSE


/* min-max rendering options */

mo_mm_active			= FALSE
mo_mm_temp_active		= FALSE
mo_mm_curvtype			= AM_CRV_DEFAULT
mo_mm_temp_curvtype		= AM_CRV_DEFAULT

ro_pixar_shading		= TRUE
ro_temp_pixar_shading	= TRUE

/***
****  Background   	because thies values are tested in the modeling menu
****				before the rendering menu has been initialized.
***/
rp_background 	    = RP_COLOR
rp_background_str   = 'color'

ro_background_red   = 0
ro_background_green = 0
ro_background_blue  = 0
ro_temp_background_red   = 0
ro_temp_background_green = 0
ro_temp_background_blue  = 0

/* added by S.Garrett, Mar.22,1987 */
ro_temp_bg_file_by_frame	= 1
ro_temp_bg_file_start_frame	= 1
ro_temp_bg_file_end_frame	= 1
ro_temp_bg_file_appl 		= RO_SINGLE

ro_bg_file_by_frame	= 1
ro_bg_file_start_frame	= 1
ro_bg_file_end_frame	= 1
ro_bg_file_appl 		= RO_SINGLE



/* animate options */

mo_animate_comptype			= MO_COMPALL
mo_temp_animate_comptype	= MO_COMPALL

mo_animgrid					= TRUE
mo_temp_animgrid			= TRUE

mo_animplayback				= MO_ANIMNATURAL
mo_temp_animplayback		= MO_ANIMNATURAL

mo_animrangefrom			= MO_FROMDOPESHEET
mo_temp_animrangefrom		= MO_FROMDOPESHEET

mo_animstartframe			= 1
mo_animendframe				= 1
mo_animskipby				= 1
mo_temp_animstartframe		= 1
mo_temp_animendframe		= 1
mo_temp_animskipby			= 1

/* translation type options */

mo_transtype		= MO_PARAMCRVS
mo_temp_transtype	= MO_PARAMCRVS

/* DOPE SHEET variables */

dp_file				= DP_RETRIEVE
#dp_file_str			= 'retrv'
dp_file_str			= ''

dp_scroll			= DP_SCRFRM
dp_scroll_str			= 'frame'

dp_debug			= DP_COLUMNS
dp_debug_str		= 'clmn'

dp_sync				= DP_SYNCNEW
dp_sync_str			= 'new'

dp_pick				= DP_ANYTHING
dp_pick_str			= 'any'

dp_move				= DP_MOVEKEYSINGLE
dp_move_str			= 'single'

dp_copy				= DP_COPY_COLUMN
dp_copy_str			= 'object'

dp_delete			= DP_KEYFRAME
dp_delete_str		= 'keyfr'

dp_animate			= DP_ANIMATEOPTS
dp_animate_str		= 'do it'

do_animate			= DO_IRIS
dp_temp_animate		= DO_IRIS

do_animate_comptype		= DO_COMPALL
dp_temp_animate_comptype= DO_COMPALL

/* dope copy column options */

do_copy_group			= TRUE
do_temp_copy_group		= TRUE
do_copy_type			= DO_AS_COPY
do_temp_copy_type		= DO_AS_COPY
do_copy_hierarchy		= DO_HIER_BOTH
do_temp_copy_hierarchy	= DO_HIER_BOTH
do_colxlatex			= 0
do_temp_colxlatex		= 0
do_colxlatey			= 0
do_temp_colxlatey		= 0
do_colxlatez			= 0
do_temp_colxlatez		= 0
do_colrotatex			= 0
do_temp_colrotatex		= 0
do_colrotatey			= 0
do_temp_colrotatey		= 0
do_colrotatez			= 0
do_temp_colrotatez		= 0
do_colscalex			= 0
do_temp_colscalex		= 0
do_colscaley			= 0
do_temp_colscaley		= 0
do_colscalez			= 0
do_temp_colscalez		= 0
do_colcpynumber			= 1
do_temp_colcpynumber	= 1
do_colcpyname			= 'column'
do_temp_colcpyname		= 'column'

/* NOTE : if do_copy_type = DO_AS_INST, do_copy_group MUST be TRUE */

/* dope copy anim curves options */

do_cp_crvs_src				= DO_PICK_OBJS
do_temp_cp_crvs_src			= DO_PICK_OBJS
do_cp_crvs_dest				= DO_PICK_OBJS
do_temp_cp_crvs_dest		= DO_PICK_OBJS
do_copy_crv_hierarchy		= DO_HIER_BOTH
do_temp_copy_crv_hierarchy	= DO_HIER_BOTH
do_crvxlatex				= 0
do_temp_crvxlatex			= 0
do_crvxlatey				= 0
do_temp_crvxlatey			= 0
do_crvxlatez				= 0
do_temp_crvxlatez			= 0
do_crvrotatex				= 0
do_temp_crvrotatex			= 0
do_crvrotatey				= 0
do_temp_crvrotatey			= 0
do_crvrotatez				= 0
do_temp_crvrotatez			= 0
do_crvscalex				= 0
do_temp_crvscalex			= 0
do_crvscaley				= 0
do_temp_crvscaley			= 0
do_crvscalez				= 0
do_temp_crvscalez			= 0
do_crvcpyname				= 'column'
do_temp_crvcpyname			= 'column'

/* dope copy keyframe options */

do_keyxlatex			= 0
do_temp_keyxlatex		= 0
do_keyxlatey			= 0
do_temp_keyxlatey		= 0
do_keyxlatez			= 0
do_temp_keyxlatez		= 0
do_keyrotatex			= 0
do_temp_keyrotatex		= 0
do_keyrotatey			= 0
do_temp_keyrotatey		= 0
do_keyrotatez			= 0
do_temp_keyrotatez		= 0
do_keyscalex			= 0
do_temp_keyscalex		= 0
do_keyscaley			= 0
do_temp_keyscaley		= 0
do_keyscalez			= 0
do_temp_keyscalez		= 0

do_keyeyex				= 0
do_temp_keyeyex			= 0
do_keyeyey				= 0
do_temp_keyeyey			= 0
do_keyeyez				= 0
do_temp_keyeyez			= 0
do_keyviewx				= 0
do_temp_keyviewx		= 0
do_keyviewy				= 0
do_temp_keyviewy		= 0
do_keyviewz				= 0
do_temp_keyviewz		= 0
do_keyfov				= 0
do_temp_keyfov			= 0
do_keytwist				= 0
do_temp_keytwist		= 0

do_keyfirst				= 1
do_temp_keyfirst		= 1
do_keylast				= 1
do_temp_keylast			= 1
do_keyto				= 1
do_temp_keyto			= 1
do_keyoffset			= 1
do_temp_keyoffset		= 1
do_keycpynumber			= 1
do_temp_keycpynumber	= 1

/* PATH variables */

pthp_settan			= PTHP_KEYBRD
pthp_settan_str		= 'keybd'

pthp_display		= PTHP_BETWEENS
pthp_display_str	= 'btwns'

pthp_move			= PTHP_CV
pthp_move_str		= 'cv'

pthp_tgllock		= PTHP_TANLOCK
pthp_tgllock_str	= 'lock'

pthp_views			= PTHP_TUMBLE
pthp_views_str		= 'tumble'

pthp_animate		= PTHP_ANIMATEOPTS
pthp_animate_str	= 'do it'

ptho_animate		= PTHO_IRIS
pthp_temp_animate	= PTHO_IRIS

ptho_animate_comptype		= PTHO_COMPALL
pthp_temp_animate_comptype	= PTHO_COMPALL

/* PARAM variables */

parp_settan			= PARP_KEYBRD
parp_settan_str		= 'keybd'

parp_tgllock		= PARP_TANLOCK
parp_tgllock_str	= 'lock'

parp_views			= PARP_TUMBLE
parp_views_str		= 'tumble'

parp_animate		= PARP_ANIMATEOPTS
parp_animate_str	= 'do it'

paro_animate		= PARO_IRIS
parp_temp_animate	= PARO_IRIS

paro_animate_comptype		= PARO_COMPALL
parp_temp_animate_comptype	= PARO_COMPALL

/* TIME variables */

tp_settan			= TP_KEYBRD
tp_settan_str		= 'keybd'

tp_tgllock			= TP_TANLOCK
tp_tgllock_str		= 'lock'

tp_display		= TP_BETWEENS
tp_display_str	= 'btwns'

tp_views		= TP_TUMBLE
tp_views_str	= 'tumble'

tp_animate		= TP_ANIMATEOPTS
tp_animate_str	= 'do it'

to_animate		= TO_IRIS
tp_temp_animate	= TO_IRIS

to_animate_comptype		= TO_COMPALL
tp_temp_animate_comptype= TO_COMPALL

/*
 *  Trimming Variable Assignment
 */

trp_file			= TRP_RETRIEVE
trp_file_str		= 'retrieve'

trp_objtools		= TRP_ATTACH
trp_objtools_str	= 'attach'

trp_crvtools		= TRP_ADDCRV
trp_crvtools_str	= 'add'

trp_trim			= TRP_PROJECT
trp_trim_str		= 'project'

trp_pick			= TRP_OBJECT
trp_pick_str		= 'object'

trp_xform			= TRP_MOVE
trp_xform_str		= 'move'

trp_locator			= TRP_MOVE_LOCATOR
trp_locator_str		= 'move'

trp_delete			= TRP_DELACT
trp_delete_str		= 'del act'

trp_views			= TRP_TUMBLE
trp_views_str		= 'tumble'

trp_close_trim_level = 0

/* attach options */

tro_attach_mod_type				= TRO_ATTACH 
tro_temp_attach_mod_type		= TRO_ATTACH
tro_fillet_bias 				= 50
tro_temp_fillet_bias			= 50
tro_seam_weight 				= 10000
tro_temp_seam_weight			= 10000

/* detach options */

tro_detach_break				= TRUE
tro_temp_detach_break			= TRUE
tro_detach_break_type			= TRO_BREAK_AFTER
tro_temp_detach_break_type		= TRO_BREAK_AFTER
tro_detach_keep					= FALSE
tro_temp_detach_keep			= FALSE

/* curve options */

tro_sticky_mode			= FALSE
tro_temp_sticky_mode	= FALSE
tro_beep_mode  			= FALSE
tro_temp_beep_mode  	= FALSE

/* project options */

tro_proj_construct_subdivision		= 3
tro_temp_proj_construct_subdivision	= 3
tro_proj_target_subdivision			= 3
tro_temp_proj_target_subdivision	= 3
tro_proj_construct_tolerance		= 100
tro_temp_proj_construct_tolerance	= 100
tro_proj_target_tolerance			= 100
tro_temp_proj_target_tolerance		= 100

/* intersect options */

tro_isect_construct_subdivision			= 3
tro_temp_isect_construct_subdivision	= 3
tro_isect_target_subdivision			= 3
tro_temp_isect_target_subdivision		= 3
tro_isect_construct_tolerance			= 100
tro_temp_isect_construct_tolerance		= 100
tro_isect_target_tolerance				= 100
tro_temp_isect_target_tolerance			= 100

/* uvmapping options */
tro_uvmap_uaxis				= 0
tro_temp_uvmap_uaxis		= 0
tro_uvmap_vaxis				= 1
tro_temp_uvmap_vaxis		= 1
tro_uvmap_umin				= 0
tro_temp_uvmap_umin			= 0
tro_uvmap_umax				= 10000
tro_temp_uvmap_umax			= 10000
tro_uvmap_vmin				= 0
tro_temp_uvmap_vmin			= 0
tro_uvmap_vmax				= 10000
tro_temp_uvmap_vmax			= 10000
tro_uvmap_divisions			= 10
tro_temp_uvmap_divisions	= 10
tro_uvmap_type				= TRO_UVMAP_PARAM
tro_temp_uvmap_type			= TRO_UVMAP_PARAM

/* pivot options */

tro_rot_pivot			= TRUE
tro_temp_rot_pivot		= TRUE
tro_scale_pivot			= TRUE
tro_temp_scale_pivot	= TRUE

/* proportional modification options */

tro_pmod_type			= TRO_BOW
tro_temp_pmod_type		= TRO_BOW

tro_pmod_udegree		= 100
tro_temp_pmod_udegree	= 100
tro_pmod_vdegree		= 100
tro_temp_pmod_vdegree	= 100
tro_pmod_uprec			= 0
tro_temp_pmod_uprec		= 0
tro_pmod_vprec			= 0
tro_temp_pmod_vprec		= 0
tro_pmod_usucc			= 0
tro_temp_pmod_usucc		= 0
tro_pmod_vsucc			= 0
tro_temp_pmod_vsucc		= 0

/*
 * Variables used by new popup initialization function:
 */
popup_l = 0
popup_r = 0
popup_b = 0
popup_t = 0
n_popups		= 0
wider_popups	= 0
cell_offset		= 0
option_boxes	= 0

/*
 *	Menu customization stuff:
 */
custom_command	= ''
