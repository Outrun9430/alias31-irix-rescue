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

                     #    #     #    #    #   ####
                     #    #     #    ##  ##  #
                     #    #     #    # ## #   ####
                     #    #     #    #    #       #
                     #    #     #    #    #  #    #
                      ####      #    #    #   ####

                    #     # ####### #     # #     #
                    ##   ## #       ##    # #     #
                    # # # # #       # #   # #     #
                    #  #  # #####   #  #  # #     #
                    #     # #       #   # # #     #
                    #     # #       #    ## #     #
                    #     # ####### #     #  #####


 	#    #    ##    #####      #      ##    #####   #       ######   ####
 	#    #   #  #   #    #     #     #  #   #    #  #       #       #
 	#    #  #    #  #    #     #    #    #  #####   #       #####    ####
 	#    #  ######  #####      #    ######  #    #  #       #            #
  	 #  #   #    #  #   #      #    #    #  #    #  #       #       #    #
      ##    #    #  #    #     #    #    #  #####   ######  ######   ####


*/

cur_menu_level			= CML_MAIN
last_menu_level			= CML_MAIN

film_disk_attribute		= RETRIEVE
print_disk_attribute	= RETRIEVE

render_disk_attribute	= RETRIEVE
render_backgrd_attribute= BLACKBACKGROUND
modeling_disk_attribute	= RETRIEVE
anim_disk_attribute		= RETRIEVE

anim_path_attribute		= PATHSMOOTH

quick_attribute			= DISPLAY_ALL


model_pick_attribute	= PICKOBJECT
anim_pick_attribute		= PICKOBJECT
edit_pick_attribute		= PICKOBJECT
extrude_pick_attribute	= PICKOBJECT
text_pick_attribute		= PICKOBJECT

model_xform_attribute	= MOVE
anim_xform_attribute	= MOVE
light_xform_attribute	= LIGHT_MOVE
edit_xform_attribute	= MOVE
text_xform_attribute	= MOVE
extrude_xform_attribute	= MOVE

copy_attribute			= MOVE
del_attribute			= DELETEATTR
cam_attribute			= EYECENTERMOVE
wind_attribute			= WINDFRONT
zoom_attribute			= INZOOM
grid_attribute			= GRIDSCALE

back_facing_attribute	= FALSE
group_attribute			= GROUPATTR
prim_attribute			= DRAWATTR
append_attribute		= CURVE
modify_attribute		= KNOTMAGNETISMOFF
join_attribute			= ATTACH
scan_scan_attribute		= SCANCOLOUR
setextrusion_attribute	= BESIDEWORLD
solid_attribute			= SOLIDATTR
singular_attribute		= SINGULARATTR
setform_attribute		= TEXT_ENTER
setjust_attribute		= TEXT_JLEFT
modbase_attribute		= TEXT_ADD
modmarg_attribute		= TEXT_ADD
newfont_attribute		= TEXT_SWISS721
anim_debug_attribute	= COLUMNS
anim_animate_attribute	= COMPUTEACTIVE
anim_video_attribute	= LYONLAMB_RECORD
anim_view_attribute		= VIEWACTIVE
dope_del_attribute		= COLUMN
dope_unpick_attribute	= KEYFRAME
dope_move_attribute		= MOVEKEYRANGE
dope_sync_attribute		= SYNCNEW
time_shape_attribute	= TIMELINEAR
time_pick_attribute	= TIMEKNOT

subdiv_attribute		= 1
shading_attribute		= AFLAT
clip_attribute			= OFF
wire_attribute			= OFF
sun_attribute			= 1

render_menuitem			= NOFUNC
paint_menuitem			= NOFUNC
fill_menuitem			= NOFUNC
scan_menuitem			= NOFUNC
model_menuitem			= NOFUNC
anim_menuitem			= NOFUNC
dope_menuitem			= NOFUNC
time_menuitem			= NOFUNC
light_menuitem			= NOFUNC
edit_menuitem			= NOFUNC
extrude_menuitem		= NOFUNC
surf_menuitem			= NOFUNC
text_menuitem			= NOFUNC
film_menuitem			= NOFUNC
print_menuitem			= NOFUNC

hit_extrude				= FALSE
hit_text				= FALSE

active_dope_columns		= FALSE
qcr_there				= FALSE
eikonix_there			= FALSE
show_stats				= FALSE
picklist_empty			= TRUE

vers_no					= ''
user_name				= ''
serial_number			= ''

/****************************************
 * Initial attribute strings for models.m
 ****************************************/

modeling_disk_str 	= 'retrv' 
anim_disk_str	 	= 'retrv'
render_disk_str 	= 'retrv'
render_backgrd_str 	= 'black'
display_str 		= 'all'
model_pick_str		= 'obj'
model_xform_str 	= 'move'
wind_str 			= 'front'
grid_str 			= 'scale'
copy_str 			= 'move'
group_str 			= 'grp'
cam_str 			= 'track'
zoom_str 			= 'in'

prim_str 			= 'poly'
append_str 			= 'curve'
edit_pick_str		= 'obj'
edit_xform_str		= 'move'
join_str			= 'attch'
modify_str			= 'mag -'

extrude_pick_str	= 'obj'
extrude_xform_str	= 'move'
set_str				= 'beside'

anim_pick_str		= 'obj'
anim_xform_str		= 'move'
anim_video_str		= 'Lyon'
anim_path_str		= 'smth'
anim_debug_str		= 'cols'
animate_str 		= 'active'
view_str			= 'active'

dope_unpick_str		= 'key'
dope_move_str		= 'single'
dope_sync_str		= 'new'
dope_del_str		= 'col'

time_pick_str		= 'knot'
time_shape_str		= 'line'
time_tangent_str	= 'both'
light_xform_str		= 'move'

setform_str			= 'new'
text_xform_str		= 'move'
modbase_str			= 'add'
setjust_str			= 'left'
text_pick_str		= 'obj'
newfont_str			= 'helv'

/*
 *	 PAINT MENU variable initialization
*/

pt_pat				= 0
pt_pick				= 0
pt_drop				= 0
pt_pat_state		= PT_LITE_OFF
pt_pick_state		= PT_LITE_OFF
pt_drop_state		= PT_LITE_OFF
pt_pal				= 0
pt_r_h				= 0
pt_g_s				= 0
pt_b_l				= 0

colour_model_str	= 'RGB'
pt_brush_str		= 'solid'
pt_air_str			= 'med'
pt_splat_str		= 'hi bld'
pt_pat_str			= 'brush'
pt_stroke_str		= 'stamp'
pt_wash_str			= 'off'
pt_disk_str			= 'retrv'
pt_zoom_str			= 'in'
pt_fill_bound_str 	= 'rect'
pt_fill_f_type_str	= 'brush'
pt_fill_inter_str	= 'draw'
pt_fill_region_str	= 'bndry'

pt_wash_attrib  	= PT_BLEND_OFF
pt_brush_attrib 	= PT_SOLID_BRUSH
pt_air_attrib		= PT_AIR_MED
pt_splat_attrib 	= PT_SPLAT_HI_BLEND
pt_pat_attrib		= PT_DO_PAT
pt_stroke_attrib	= PT_STROKE_CONTSTAMP
pt_blend_attrib 	= PT_BLEND_OFF
pt_disk_attrib		= RETRIEVE
colour_model_attrib = PT_RGB
pt_zoom_attrib		= PT_ZOOM_IN

/* PAINT FILL ATTRIBUTES */

pt_fill_bound_attrib 	= 	PT_BOUND_RECT
pt_fill_f_type_attrib	=	PT_F_TYPE_BRUSH
pt_fill_inter_attrib	=	PT_INTER_DRAW
pt_fill_region_attrib	=	PT_REGION_BOUNDARY

qr_menu_on = FALSE

/* for current device */
curdev = MOUSE
device_str = 'bitpad'

/*	Initial state for double sided for doublesided.pop.m	*/

ro_doublesided			= TRUE
ro_temp_doublesided		= TRUE

rp_doublesided			= S_DOUBLESIDED
rp_doublesided_str		= 'On'

/*  Now some variables for the surface texture popup  */

rp_texture				= MP_SURF_TEXTURE
rp_texture_str			= 'texture'

mp_surf_maptype		= MP_SURF_COLOUR
mp_surf_temp_maptype= MP_SURF_COLOUR
mp_surf_action		= MP_SURF_CRVNONE
mp_surf_temp_action	= MP_SURF_CRVNONE
