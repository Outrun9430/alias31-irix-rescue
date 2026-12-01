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

/* ANIM variables */

ap_file				= AP_MRETRIEVE
ap_file_str			= 'retrieve'

ap_param_tan		= AP_PARAM_TAN_SET
ap_param_tan_str	= 'set'

ap_set				= AP_SETPARAM
ap_set_str			= 'param'

ap_pick				= AP_OBJECT
ap_pick_str			= 'object'

ap_animate			= AP_PLAYBACK
ap_animate_str		= 'playback'

ap_copy				= AP_COPY_OBJECT
ap_copy_str			= 'object'

ap_delete			= AP_DELACT
ap_delete_str		= 'act obj'

ap_animwinds		= AP_GRAPHS
ap_animwinds_str	= 'graphs'

ap_timetools		= AP_NEW_LEVEL
ap_timetools_str	= 'warp'

/* AP_STORE parameters */

ao_store_objects				= AO_STORE_ACTIVE
ao_temp_store_objects			= AO_STORE_ACTIVE
ao_store_param					= AO_STORE_ALL
ao_temp_store_param				= AO_STORE_ALL
ao_store_hierarchy				= AO_HIER_NONE
ao_temp_store_hierarchy			= AO_HIER_NONE
ao_store_data_per_frame			= FALSE
ao_temp_store_data_per_frame	= FALSE
ao_store_range					= AO_TIME_ALL
ao_temp_store_range				= AO_TIME_ALL

ao_store_start					= 1000
ao_temp_store_start				= 1000
ao_store_end					= 30000
ao_temp_store_end				= 30000
ao_store_by						= 1000
ao_temp_store_by				= 1000

/* AP_PARAM_TAN_LOCK or MP_DIGITIZE_MODE option */
ao_lock_type = AO_PARAM_TAN_LOCK
ao_temp_lock_type = AO_PARAM_TAN_LOCK

/* AP_PARAM_TAN_SET	parameters */

ao_param_tan_set_method				= AO_PARAM_TAN_SET_SLIDER
ao_temp_param_tan_set_method		= AO_PARAM_TAN_SET_SLIDER

/* AP_SETPARAM parameters */

ao_set_param			= AO_SET_LOCAL_PARAM_CTRL
ao_temp_set_param		= AO_SET_LOCAL_PARAM_CTRL

ao_set_obj				= AO_SET_ACTIVE
ao_temp_set_obj			= AO_SET_ACTIVE

/* AP_SET_APPLY_PARAM parameters */

ao_set_apply_obj		= AO_SET_APPLY_ACTIVE
ao_temp_set_apply_obj	= AO_SET_APPLY_ACTIVE

/* AP_SET_UP_MDL_PATH parameters */

ao_set_up_hier			= AO_SET_UP_HIER_ABOVE
ao_temp_set_up_hier		= AO_SET_UP_HIER_ABOVE
ao_set_up_bank			= AO_SET_UP_BANK_IN
ao_temp_set_up_bank		= AO_SET_UP_BANK_IN
ao_set_up_degrees		= 000
ao_temp_set_up_degrees	= 000
ao_set_up_by			= 100
ao_temp_set_up_by		= 100

/* AP_SETMODELPATH parameters */

ao_set_path_range		= AO_TIME_ALL
ao_temp_set_path_range	= AO_TIME_ALL
ao_set_time				= TRUE
ao_temp_set_time		= TRUE
ao_set_start			= 100
ao_temp_set_start		= 100
ao_set_end				= 3000
ao_temp_set_end			= 3000

/* AP_SET_TANGENT parameters */

ao_set_tan_type			= AO_TAN_AVG
ao_temp_set_tan_type	= AO_TAN_AVG

#ifdef OLD
/* AP_SETANIMPIVOTS parameters */

ao_rot_pivot			= TRUE
ao_temp_rot_pivot		= TRUE
ao_scale_pivot			= TRUE
ao_temp_scale_pivot		= TRUE
#endif

/* AP_ANIM_PLAYBACK parameters */

ao_playback_mode			= AO_PLAYNATURAL
ao_temp_playback_mode		= AO_PLAYNATURAL
ao_playback_objecttype		= AO_PLAYBACK_ALL
ao_temp_playback_objecttype	= AO_PLAYBACK_ALL
ao_playback_paramtype		= AO_PLAYBACK_ALL
ao_temp_playback_paramtype	= AO_PLAYBACK_ALL
ao_playback_hierarchy		= AO_HIER_BELOW
ao_temp_playback_hierarchy	= AO_HIER_BELOW
ao_playback_fast			= FALSE
ao_temp_playback_fast		= FALSE
ao_playback_rangefrom		= AO_FROMALL
ao_temp_playback_rangefrom	= AO_FROMALL

ao_playback_startframe		= 1000
ao_temp_playback_startframe	= 1000
ao_playback_endframe		= 30000
ao_temp_playback_endframe	= 30000
ao_playback_skipby			= 1000
ao_temp_playback_skipby		= 1000

/* AP_VIEW_FRAME parameters */

ao_view_objects				= AO_PLAYBACK_ALL
ao_temp_view_objects		= AO_PLAYBACK_ALL
ao_view_param				= AO_PLAYBACK_ALL
ao_temp_view_param			= AO_PLAYBACK_ALL
ao_view_hierarchy			= AO_HIER_BELOW
ao_temp_view_hierarchy		= AO_HIER_BELOW

/* AP_COPY_OBJECT parameters*/

ao_copy_params			= AO_COPY_ALL
ao_temp_copy_params		= AO_COPY_ALL
ao_copy_group			= TRUE
ao_temp_copy_group		= TRUE
ao_copy_type			= AO_AS_COPY
ao_temp_copy_type		= AO_AS_COPY
ao_copy_hierarchy		= AO_HIER_NONE
ao_temp_copy_hierarchy	= AO_HIER_NONE

ao_cpobjxlatex			= 0
ao_temp_cpobjxlatex		= 0
ao_cpobjxlatey			= 0
ao_temp_cpobjxlatey		= 0
ao_cpobjxlatez			= 0
ao_temp_cpobjxlatez		= 0
ao_cpobjscalex			= 0
ao_temp_cpobjscalex		= 0
ao_cpobjscaley			= 0
ao_temp_cpobjscaley		= 0
ao_cpobjscalez			= 0
ao_temp_cpobjscalez		= 0
ao_cpobjrotatex			= 0
ao_temp_cpobjrotatex	= 0
ao_cpobjrotatey			= 0
ao_temp_cpobjrotatey	= 0
ao_cpobjrotatez			= 0
ao_temp_cpobjrotatez	= 0
ao_cpobjnumber			= 1
ao_temp_cpobjnumber		= 1
ao_cpobjoffset			= 0
ao_temp_cpobjoffset		= 0

/* AP_COPY_ANIMCURVES parameters */

ao_cp_crvs_src				= AO_PICK_OBJS
ao_temp_cp_crvs_src			= AO_PICK_OBJS
ao_cp_crvs_dest				= AO_PICK_OBJS
ao_temp_cp_crvs_dest		= AO_PICK_OBJS
ao_copy_crvs_hierarchy		= AO_HIER_NONE
ao_temp_copy_crvs_hierarchy	= AO_HIER_NONE
ao_copy_crvs_params			= AO_COPY_ALL
ao_temp_copy_crvs_params	= AO_COPY_ALL

ao_cpcrvxlatex			= 0
ao_temp_cpcrvxlatex		= 0
ao_cpcrvxlatey			= 0
ao_temp_cpcrvxlatey		= 0
ao_cpcrvxlatez			= 0
ao_temp_cpcrvxlatez		= 0
ao_cpcrvscalex			= 0
ao_temp_cpcrvscalex		= 0
ao_cpcrvscaley			= 0
ao_temp_cpcrvscaley		= 0
ao_cpcrvscalez			= 0
ao_temp_cpcrvscalez		= 0
ao_cpcrvrotatex			= 0
ao_temp_cpcrvrotatex	= 0
ao_cpcrvrotatey			= 0
ao_temp_cpcrvrotatey	= 0
ao_cpcrvrotatez			= 0
ao_temp_cpcrvrotatez	= 0
ao_cpcrvoffset			= 0
ao_temp_cpcrvoffset		= 0

/* AP_COPY_SINGLECRV parameters */

ao_copy_use_param_offset		= AO_COPY_OPT_MENU
ao_temp_copy_use_param_offset	= AO_COPY_OPT_MENU

ao_cpsngcrvparam_offset			= 0
ao_temp_cpsngcrvparam_offset	= 0
ao_cpsngcrvtime_offset			= 0
ao_temp_cpsngcrvtime_offset		= 0

/* AP_DELANIMCRVS parameters */

ao_del_objects				= AO_DEL_ACTIVE
ao_temp_del_objects			= AO_DEL_ACTIVE
ao_del_params				= AO_DEL_ALL
ao_temp_del_params			= AO_DEL_ALL
ao_del_hier					= AO_HIER_NONE
ao_temp_del_hier			= AO_HIER_NONE

/* AP_DELWIN parameters */

ao_delwind = MO_STATS_LAYER
ao_temp_delwind = MO_STATS_LAYER

/* AP_GRAPHS parameters */

ao_graphs_param				= AO_GRAPHS_GLOBAL_PARAM_CTRL
ao_temp_graphs_param		= AO_GRAPHS_GLOBAL_PARAM_CTRL
ao_graphs_result_crvs		= AO_GRAPHS_RESULT_ON
ao_temp_graphs_result_crvs  = AO_GRAPHS_RESULT_ON
ao_graphs_hierarchy			= AO_HIER_NONE
ao_temp_graphs_hierarchy	= AO_HIER_NONE
ao_graphs_graphs			= AO_GRAPHS_NEW
ao_temp_graphs_graphs		= AO_GRAPHS_NEW
ao_graphs_number			= AO_GRAPHS_ONE_PER_OBJECT
ao_temp_graphs_number		= AO_GRAPHS_ONE_PER_OBJECT
ao_graphs_xrange			= AO_GRAPHS_ALL
ao_temp_graphs_xrange		= AO_GRAPHS_ALL
ao_graphs_yrange			= AO_GRAPHS_ALL
ao_temp_graphs_yrange		= AO_GRAPHS_ALL

ao_graphs_xmin				= 100
ao_temp_graphs_xmin			= 100
ao_graphs_ymin				= -1000
ao_temp_graphs_ymin			= -1000
ao_graphs_xmax				= 3000
ao_temp_graphs_xmax			= 3000
ao_graphs_ymax				= 1000
ao_temp_graphs_ymax			= 1000
ao_graphs_xinc				= 100
ao_temp_graphs_xinc			= 100
ao_graphs_yinc				= 100
ao_temp_graphs_yinc			= 100

/* AP_STATS parameters */
ao_stats_param				= AO_PLAYBACK_ALL
ao_temp_stats_param			= AO_PLAYBACK_ALL

/* AP_TIME_LINE parameters */

ao_time_line_objects			= AO_TIME_ACTIVE	
ao_temp_time_line_objects		= AO_TIME_ACTIVE	
ao_time_line_params				= AO_TIME_ALL
ao_temp_time_line_params		= AO_TIME_ALL
ao_time_line_summary			= TRUE
ao_temp_time_line_summary		= TRUE

/* AP_NEW_LEVEL parameters */

ao_new_level_objects		= AO_TIME_ACTIVE
ao_temp_new_level_objects	= AO_TIME_ACTIVE
ao_new_level_params			= AO_TIME_ALL
ao_temp_new_level_params	= AO_TIME_ALL
ao_new_level_hier			= AO_HIER_NONE
ao_temp_new_level_hier		= AO_HIER_NONE
ao_new_level_range		= AO_TIME_ALL
ao_temp_new_level_range	= AO_TIME_ALL

ao_new_level_start		= 1000
ao_temp_new_level_start	= 1000
ao_new_level_end		= 30000
ao_temp_new_level_end	= 30000

/* AP_TIME_SCALE parameters */

ao_scale_objects		= AO_TIME_ACTIVE
ao_temp_scale_objects	= AO_TIME_ACTIVE
ao_scale_params			= AO_TIME_ALL
ao_temp_scale_params	= AO_TIME_ALL
ao_scale_hier			= AO_HIER_NONE
ao_temp_scale_hier		= AO_HIER_NONE
ao_scale_range			= AO_TIME_ALL
ao_temp_scale_range		= AO_TIME_ALL

ao_scale_start			= 1000
ao_temp_scale_start		= 1000
ao_scale_end			= 30000
ao_temp_scale_end		= 30000
ao_scale_time			= 1000
ao_temp_scale_time		= 1000

/* AP_TIME_CYCLE parameters */

ao_cycle_objects		= AO_TIME_ACTIVE
ao_temp_cycle_objects	= AO_TIME_ACTIVE
ao_cycle_params			= AO_TIME_ALL
ao_cycle_hier			= AO_HIER_NONE
ao_temp_cycle_params	= AO_TIME_ALL
ao_temp_cycle_hier		= AO_HIER_NONE
ao_cycle_oscillate		= FALSE
ao_temp_cycle_oscillate	= FALSE

ao_cycle_start			= 1000
ao_temp_cycle_start		= 1000
ao_cycle_end			= 30000
ao_temp_cycle_end		= 30000
ao_cycle_paste			= 1000
ao_temp_cycle_paste		= 1000
ao_cycle_btwn			= 0
ao_temp_cycle_btwn		= 0
ao_cycle_repeats		= 2
ao_temp_cycle_repeats	= 2


/* AP_TIME_USE_RES parameters */
ao_use_curves = AO_TIME_ACTIVE
ao_temp_use_curves = AO_TIME_ACTIVE

ao_use_start = 1000
ao_temp_use_start = 1000
ao_use_end = 30000
ao_temp_use_end = 30000
ao_use_by = 1000
ao_temp_use_by = 1000
