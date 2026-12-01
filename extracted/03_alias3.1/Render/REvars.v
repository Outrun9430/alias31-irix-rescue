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
	File:		REvars.v
	Routines:	<none>
	Purpose:	WDL - Rendering level menu variables
*/

rp_file				= RP_STORE
rp_file_str			= 'storeSDL'

rp_render_str		= 'none'

rp_light			= RP_LIGHT_POINT
rp_light_str		= 'point'

rp_shader			= RP_SHADER_NEW
rp_shader_str		= 'new'

rp_background 	  	= RP_BACKGND_COLOR
rp_background_str 	= 'color'

rp_filter			= RP_CONVERT
rp_filter_str		= 'convert'

rp_goto				= RP_EXIT
rp_goto_str			= 'exit'



/*** File ***/

ro_store_mode		= RP_RAYCAST
ro_tmp_store_mode	= RP_RAYCAST

ro_store_active		= OFF
ro_tmp_store_active	= OFF

ro_sho_type		= RO_SHO_PIX
ro_tmp_sho_type	= RO_SHO_PIX

ro_sho_scale		= FALSE
ro_tmp_sho_scale	= FALSE

ro_sho_xoffset		= 0
ro_tmp_sho_xoffset	= 0
ro_sho_yoffset		= 0
ro_tmp_sho_yoffset	= 0


/*** Render ***/
ro_quality				= RO_MED
ro_tmp_quality			= RO_MED


ro_L_subdiv_adaptive		= ON
ro_tmp_L_subdiv_adaptive	= ON

ro_L_subdiv_min				= 1
ro_tmp_L_subdiv_min			= 1

ro_L_subdiv_max				= 2
ro_tmp_L_subdiv_max			= 2

ro_L_crv_thresh				= 9600
ro_tmp_L_crv_thresh			= 9600

ro_L_subdiv_u				= 2
ro_tmp_L_subdiv_u			= 2

ro_L_subdiv_v				= 2
ro_tmp_L_subdiv_v			= 2

ro_L_aa_minlevel			= 0
ro_tmp_L_aa_minlevel		= 0

ro_L_aa_maxlevel			= 0
ro_tmp_L_aa_maxlevel		= 0

ro_L_aa_thresh				= 1600000
ro_tmp_L_aa_thresh			= 1600000

ro_L_aa_width				= 1
ro_tmp_L_aa_width			= 1

ro_L_aa_jitter				= 0
ro_tmp_L_aa_jitter			= 0

ro_L_aa_smallobjs			= OFF
ro_tmp_L_aa_smallobjs		= OFF

ro_L_max_reflections		= 0
ro_tmp_L_max_reflections	= 0

ro_L_max_refractions		= 0
ro_tmp_L_max_refractions	= 0

ro_L_max_shadow_level		= -1
ro_tmp_L_max_shadow_level	= -1

ro_L_preview			= OFF
ro_tmp_L_preview		= OFF


ro_M_subdiv_adaptive		= ON
ro_tmp_M_subdiv_adaptive	= ON

ro_M_subdiv_min				= 2
ro_tmp_M_subdiv_min			= 2

ro_M_subdiv_max				= 4
ro_tmp_M_subdiv_max			= 4

ro_M_crv_thresh				= 9600
ro_tmp_M_crv_thresh			= 9600

ro_M_subdiv_u				= 4
ro_tmp_M_subdiv_u			= 4

ro_M_subdiv_v				= 4
ro_tmp_M_subdiv_v			= 4

ro_M_aa_minlevel			= 1
ro_tmp_M_aa_minlevel		= 1

ro_M_aa_maxlevel			= 2
ro_tmp_M_aa_maxlevel		= 2

ro_M_aa_thresh				= 1000000
ro_tmp_M_aa_thresh			= 1000000

ro_M_aa_width				= 1
ro_tmp_M_aa_width			= 1

ro_M_aa_jitter				= 10
ro_tmp_M_aa_jitter			= 10

ro_M_aa_smallobjs			= OFF
ro_tmp_M_aa_smallobjs		= OFF

ro_M_max_reflections		= 3
ro_tmp_M_max_reflections	= 3

ro_M_max_refractions		= 4
ro_tmp_M_max_refractions	= 4

ro_M_max_shadow_level		= 3
ro_tmp_M_max_shadow_level	= 3

ro_M_preview			= OFF
ro_tmp_M_preview		= OFF


ro_H_subdiv_adaptive		= ON
ro_tmp_H_subdiv_adaptive	= ON

ro_H_subdiv_min				= 2
ro_tmp_H_subdiv_min			= 2

ro_H_subdiv_max				= 8
ro_tmp_H_subdiv_max			= 8

ro_H_crv_thresh				= 9600
ro_tmp_H_crv_thresh			= 9600

ro_H_subdiv_u				= 6
ro_tmp_H_subdiv_u			= 6

ro_H_subdiv_v				= 6
ro_tmp_H_subdiv_v			= 6

ro_H_aa_minlevel			= 2
ro_tmp_H_aa_minlevel		= 2

ro_H_aa_maxlevel			= 4
ro_tmp_H_aa_maxlevel		= 4

ro_H_aa_thresh				= 300000
ro_tmp_H_aa_thresh			= 300000

ro_H_aa_width				= 2
ro_tmp_H_aa_width			= 2

ro_H_aa_jitter				= 10
ro_tmp_H_aa_jitter			= 10

ro_H_aa_smallobjs			= ON
ro_tmp_H_aa_smallobjs		= ON

ro_H_max_reflections		= 7
ro_tmp_H_max_reflections	= 7

ro_H_max_refractions		= 7
ro_tmp_H_max_refractions	= 7

ro_H_max_shadow_level		= 7
ro_tmp_H_max_shadow_level	= 7

ro_H_preview			= ON
ro_tmp_H_preview		= ON

ro_restype				= RO_NTSC
ro_tmp_restype			= RO_NTSC
ro_xres					= NTSC_WIDTH
ro_tmp_xres				= NTSC_WIDTH
ro_yres					= NTSC_HEIGHT
ro_tmp_yres				= NTSC_HEIGHT

ro_animate				= OFF
ro_tmp_animate			= OFF
ro_anim_objects			= AO_PLAYBACK_ALL
ro_tmp_anim_objects		= AO_PLAYBACK_ALL
ro_params				= AO_PLAYBACK_ALL
ro_tmp_params			= AO_PLAYBACK_ALL
ro_hierarchy			= AO_HIER_BOTH
ro_tmp_hierarchy		= AO_HIER_BOTH
ro_fields				= OFF
ro_tmp_fields			= OFF
ro_startframe			= 1000
ro_tmp_startframe		= 1000
ro_endframe				= 1000
ro_tmp_endframe			= 1000
ro_byframe				= 1000
ro_tmp_byframe			= 1000

ro_frequency			= 0
ro_tmp_frequency		= 0

ro_default_sun			= ON
ro_tmp_default_sun		= ON
ro_default_ambient		= ON
ro_tmp_default_ambient	= ON
ro_lights				= ON
ro_tmp_lights			= ON

ro_geomsrc				= RO_GEOMSRC_MODELER
ro_tmp_geomsrc			= RO_GEOMSRC_MODELER
ro_qrpixout				= OFF
ro_tmp_qrpixout			= OFF
ro_pixout				= ON
ro_tmp_pixout			= ON
ro_matteout				= OFF
ro_tmp_matteout			= OFF
ro_record				= OFF
ro_tmp_record			= OFF
ro_quality				= RO_MED
ro_tmp_quality			= RO_MED
ro_active				= OFF
ro_tmp_active			= OFF
ro_savegeom				= OFF
ro_tmp_savegeom			= OFF
ro_textures				= ON
ro_tmp_textures			= ON
ro_subdiv				= RO_OBJECTS_SUBDIV
ro_tmp_subdiv			= RO_OBJECTS_SUBDIV
ro_usebackgnd			= OFF
ro_tmp_usebackgnd		= OFF
ro_flat					= OFF
ro_tmp_flat				= OFF

/*** Render Modeler ***/
ro_mdl_doubleline 		= OFF
ro_tmp_mdl_doubleline 	= OFF

/*** Light ***/

/* spot */
	ro_spot_intensity		= 10000
	ro_tmp_spot_intensity	= 10000

	ro_spot_red		= 2550000
	ro_tmp_spot_red	= 2550000

	ro_spot_green		= 2550000
	ro_tmp_spot_green	= 2550000

	ro_spot_blue		= 2550000
	ro_tmp_spot_blue	= 2550000

	ro_spot_dirx		= 0
	ro_tmp_spot_dirx	= 0

	ro_spot_diry		= 0
	ro_tmp_spot_diry	= 0

	ro_spot_dirz		= -10000
	ro_tmp_spot_dirz	= -10000

	ro_spot_spread		= 900000
	ro_tmp_spot_spread	= 900000

	ro_spot_dropoff		= 0
	ro_tmp_spot_dropoff	= 0

	ro_spot_shadows		= OFF
	ro_tmp_spot_shadows	= OFF

	ro_spot_size		= 512
	ro_tmp_spot_size	= 512

	ro_spot_mult		= 10000
	ro_tmp_spot_mult	= 10000

	ro_spot_offset		= 0
	ro_tmp_spot_offset	= 0

	ro_spot_minbias		= 3000
	ro_tmp_spot_minbias	= 3000

	ro_spot_maxbias		= 4000
	ro_tmp_spot_maxbias	= 4000

	ro_spot_decay		= 1
	ro_tmp_spot_decay	= 1

	ro_spot_exclusive		= FALSE
	ro_tmp_spot_exclusive	= FALSE


/* linear */
	ro_linear_intensity		= 10000
	ro_tmp_linear_intensity	= 10000

	ro_linear_red		= 2550000
	ro_tmp_linear_red	= 2550000

	ro_linear_green		= 2550000
	ro_tmp_linear_green	= 2550000

	ro_linear_blue		= 2550000
	ro_tmp_linear_blue	= 2550000

	ro_linear_shadows		= OFF
	ro_tmp_linear_shadows	= OFF

	ro_linear_decay		= 1
	ro_tmp_linear_decay	= 1

	ro_linear_exclusive		= FALSE
	ro_tmp_linear_exclusive	= FALSE

/* ambient */
	ro_ambient_red		= 1000000
	ro_tmp_ambient_red	= 1000000

	ro_ambient_green		= 1000000
	ro_tmp_ambient_green	= 1000000

	ro_ambient_blue		= 1000000
	ro_tmp_ambient_blue	= 1000000

	ro_ambient_ambientshade		= 5000
	ro_tmp_ambient_ambientshade	= 5000

	ro_ambient_exclusive		= FALSE
	ro_tmp_ambient_exclusive	= FALSE

/* directional */
	ro_direct_intensity		= 10000
	ro_tmp_direct_intensity	= 10000

	ro_direct_red		= 2550000
	ro_tmp_direct_red	= 2550000

	ro_direct_green		= 2550000
	ro_tmp_direct_green	= 2550000

	ro_direct_blue		= 2550000
	ro_tmp_direct_blue	= 2550000

	ro_direct_dirx		= 0
	ro_tmp_direct_dirx	= 0

	ro_direct_diry		= 0
	ro_tmp_direct_diry	= 0

	ro_direct_dirz		= -10000
	ro_tmp_direct_dirz	= -10000

	ro_direct_shadows		= OFF
	ro_tmp_direct_shadows	= OFF

	ro_direct_exclusive		= FALSE
	ro_tmp_direct_exclusive	= FALSE

/* area */
	ro_area_intensity		= 10000
	ro_tmp_area_intensity	= 10000

	ro_area_red		= 2550000
	ro_tmp_area_red	= 2550000

	ro_area_green		= 2550000
	ro_tmp_area_green	= 2550000

	ro_area_blue		= 2550000
	ro_tmp_area_blue	= 2550000

	ro_area_shadows		= OFF
	ro_tmp_area_shadows	= OFF

	ro_area_decay		= 1
	ro_tmp_area_decay	= 1

	ro_area_exclusive		= FALSE
	ro_tmp_area_exclusive	= FALSE

/* point */
	ro_point_intensity		= 10000
	ro_tmp_point_intensity	= 10000

	ro_point_red		= 2550000
	ro_tmp_point_red	= 2550000

	ro_point_green		= 2550000
	ro_tmp_point_green	= 2550000

	ro_point_blue		= 2550000
	ro_tmp_point_blue	= 2550000

	ro_point_shadows		= OFF
	ro_tmp_point_shadows	= OFF

	ro_point_decay		= 1
	ro_tmp_point_decay	= 1

	ro_point_exclusive		= FALSE
	ro_tmp_point_exclusive	= FALSE


/* default sun */
	ro_defdirect_intensity		= 10000
	ro_tmp_defdirect_intensity	= 10000

	ro_defdirect_red		= 2550000
	ro_tmp_defdirect_red	= 2550000

	ro_defdirect_green		= 2550000
	ro_tmp_defdirect_green	= 2550000

	ro_defdirect_blue		= 2550000
	ro_tmp_defdirect_blue	= 2550000

    /* This is right for z_up but wrong for y_up */
	ro_defdirect_dirx		= 6000
	ro_tmp_defdirect_dirx	= 6000

	ro_defdirect_diry		= -5290
	ro_tmp_defdirect_diry	= -5290

	ro_defdirect_dirz		= 6000
	ro_tmp_defdirect_dirz	= 6000

	ro_defdirect_shadows		= OFF
	ro_tmp_defdirect_shadows	= OFF

	ro_defdirect_exclusive		= FALSE
	ro_tmp_defdirect_exclusive	= FALSE


/* default ambient */
	ro_defambient_red		= 1000000
	ro_tmp_defambient_red	= 1000000

	ro_defambient_green		= 1000000
	ro_tmp_defambient_green	= 1000000

	ro_defambient_blue		= 1000000
	ro_tmp_defambient_blue	= 1000000

	ro_defambient_ambientshade		= 5000
	ro_tmp_defambient_ambientshade	= 5000

	ro_defambient_exclusive		= FALSE
	ro_tmp_defambient_exclusive	= FALSE


/*** Background ***/

ro_backgnd_r 				= 0
ro_tmp_backgnd_r 			= 0

ro_backgnd_g 				= 0
ro_tmp_backgnd_g 			= 0
ro_backgnd_b 				= 0

ro_backgnd_b 			= 0
ro_tmp_backgnd_b 			= 0

ro_backgnd_by				= 1
ro_tmp_backgnd_by			= 1

ro_backgnd_start			= 1
ro_tmp_backgnd_start		= 1


ro_backgnd_end				= 1
ro_tmp_backgnd_end			= 1


ro_backgnd_sequence			= FALSE
ro_tmp_backgnd_sequence	= FALSE



/*** Filter ***/

ro_application				= RO_SINGLE
ro_temp_application			= RO_SINGLE
ro_harry_mode				= RO_IRIS_TO_HARRY
ro_temp_harry_mode			= RO_IRIS_TO_HARRY
ro_resize_resolution		= RO_NTSC
ro_temp_resize_resolution	= RO_NTSC
ro_convert_mode				= RO_LIGHTNESS
ro_temp_convert_mode		= RO_LIGHTNESS
ro_convert_output			= RO_EIGHT_BITS
ro_temp_convert_output		= RO_EIGHT_BITS

ro_filter_start_frame		= 1
ro_temp_filter_start_frame	= 1

ro_filter_end_frame			= 1
ro_temp_filter_end_frame	= 1

ro_filter_by_frame			= 1
ro_temp_filter_by_frame		= 1

ro_resize_x_resolution		= NTSC_WIDTH
ro_temp_resize_x_resolution	= NTSC_WIDTH

ro_resize_y_resolution		= NTSC_HEIGHT
ro_temp_resize_y_resolution	= NTSC_HEIGHT

ro_rsz_type					= RP_RSZ_PIX
ro_tmp_rsz_type				= RP_RSZ_PIX

ro_filter_mult_red			= 1000
ro_temp_filter_mult_red		= 1000

ro_filter_mult_green		= 1000
ro_temp_filter_mult_green	= 1000

ro_filter_mult_blue			= 1000
ro_temp_filter_mult_blue	= 1000

