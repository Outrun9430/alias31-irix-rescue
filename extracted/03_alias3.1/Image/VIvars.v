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
	File:		VIvars.v
	Routines:	<none>
	Purpose:	WDL - Video level menu variables
	Date:		Mon Dec  4 12:23:36 EST 1989
	Author:		rjanzen
	Directory:	
	Known Limitations:
*/

vp_file  			= VP_RETRIEVE
vp_file_str			= 'show pix'

vp_out_setup		= VP_OUT_SYSTEM
vp_out_setup_str	= 'system'

/* Output Setup->Stripe-O */
vo_stripe_src		= VO_COLOR
vo_temp_stripe_src	= VO_COLOR
vo_stripe_red		= 0
vo_temp_stripe_red	= 0
vo_stripe_grn		= 0
vo_temp_stripe_grn	= 0
vo_stripe_blu		= 0
vo_temp_stripe_blu	= 0
vo_stripe_len		= 0
vo_temp_stripe_len	= 0
vo_stripe_bkgnd		= FALSE
vo_temp_stripe_bkgnd= FALSE

/* Output Setup->Record Setup-O */
vo_verbose_rec		= FALSE
vo_temp_verbose_rec	= FALSE
vo_cbars			= 0
vo_temp_cbars		= 0
vo_leader_src		= VO_COLOR
vo_temp_leader_src	= VO_COLOR
vo_leader_red		= 0
vo_temp_leader_red	= 0
vo_leader_grn		= 0
vo_temp_leader_grn	= 0
vo_leader_blu		= 0
vo_temp_leader_blu	= 0
vo_leader			= 0
vo_temp_leader		= 0
vo_leader_file		= ''
vo_temp_leader_file = ''
vo_start_hold		= 0
vo_temp_start_hold	= 0
vo_end_hold			= 0
vo_temp_end_hold	= 0
vo_trailer_src		= VO_COLOR
vo_temp_trailer_src	= VO_COLOR
vo_trailer_red		= 0
vo_temp_trailer_red	= 0
vo_trailer_grn		= 0
vo_temp_trailer_grn	= 0
vo_trailer_blu		= 0
vo_temp_trailer_blu	= 0
vo_trailer			= 0
vo_temp_trailer		= 0
vo_trailer_file		= ''
vo_temp_trailer_file= ''
vo_frames			= 1
vo_temp_frames		= 1
vo_get_file			= VO_LEADER_FILE

/* Output Setup->Select System-O */
vo_o_description	= ' '
vo_o_video_device	= 'none'
vo_o_record_device	= 'none'
vo_o_host_machine	= 'none'
vo_o_select_system	= VO_DEFAULT_SYSTEM

vp_record			= VP_REC_PIX
vp_record_str		= 'pix'

/* Record->PIX-O */
vo_p_start			= VO_FIRST_FRAME
vo_temp_p_start		= VO_FIRST_FRAME
vo_p_start_fr		= 0
vo_temp_p_start_fr	= 0
vo_p_end			= VO_LAST_FRAME
vo_temp_p_end		= VO_LAST_FRAME
vo_p_end_fr			= 0
vo_temp_p_end_fr	= 0
vo_p_by				= 1
vo_temp_p_by		= 1
vo_p_bkgnd			= FALSE
vo_temp_p_bkgnd		= FALSE

/* Record->MASK-O */
vo_m_start			= VO_FIRST_FRAME
vo_temp_m_start		= VO_FIRST_FRAME
vo_m_start_fr		= 0
vo_temp_m_start_fr	= 0
vo_m_end			= VO_LAST_FRAME
vo_temp_m_end		= VO_LAST_FRAME
vo_m_end_fr			= 0
vo_temp_m_end_fr	= 0
vo_m_by				= 1
vo_temp_m_by		= 1
vo_m_bkgnd			= FALSE
vo_temp_m_bkgnd		= FALSE

/* Record->WIRE-O */
vo_w_start_fr		= 1
vo_temp_w_start_fr	= 1
vo_w_end_fr			= 1
vo_temp_w_end_fr	= 1
vo_w_by				= 1
vo_temp_w_by		= 1
vo_anti_alias		= FALSE
vo_temp_anti_alias	= FALSE
vo_preview			= FALSE
vo_temp_preview		= FALSE

vp_in_setup			= VP_IN_SYSTEM
vp_in_setup_str		= 'system'

/* Input Setup->Select System-O */
vo_i_description	= ' '
vo_i_grab_device	= 'none'
vo_i_control_device	= 'none'
vo_i_host_machine	= 'none'
vo_i_select_system	= VO_DEFAULT_SYSTEM

/* Inout Setup->Acquire Setup-O */
vo_verbose_acq		= FALSE
vo_temp_verbose_acq	= FALSE

vp_acquire			= VP_ACQ_SINGLE
vp_acquire_str		= 'single'

/* Acquire->Single-O */
vo_single_src		= VO_CURRENT
vo_temp_single_src	= VO_CURRENT
vo_single_dest		= VO_SAVE_TO_FILE
vo_temp_single_dest	= VO_SAVE_TO_FILE

/* Acquire->Seq-O */
vo_seq_start		= 1
vo_temp_seq_start	= 1
vo_seq_end			= 1
vo_temp_seq_end		= 1
vo_seq_by			= 1
vo_temp_seq_by		= 1
vo_seq_skip			= 1
vo_temp_seq_skip	= 1
vo_seq_bkgnd		= FALSE
vo_temp_seq_bkgnd	= FALSE
