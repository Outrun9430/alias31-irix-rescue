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
	File:		VImenu.d
	Routines:	<none>
	Purpose:	WDL - Video level menu constants
	Date:		Mon Dec  4 12:28:00 EST 1989
	Author:		rjanzen
	Mod Date:	
	Mod Author:	
	Directory:	
	Known Limitations:
*/

VO_EDITCELL_BASE			= 800000

/*
 * following used when deciding between a pix file and a single color image
 */
VO_COLOR					= 0
VO_FILE						= 1

/*
 * File popup
 */
V_FILE						= 0

/*
 * File popup attributes
 */
	VP_FILE_LIST			= 0
	VP_SAVE_ALL				= 1
	VP_SAVE_TEXTURE_256		= 2
	VP_SAVE_TEXTURE_512		= 3
	VP_SAVE_PAL				= 4
	VP_SAVE_NTSC			= 5
	VP_SAVE_PREV			= 6
	VP_RETRIEVE				= 7

/*
 * Output Setup popup
 */
V_OUT_SETUP					= 4

/*
 * Output Setup Attributes
 */
	VP_STRIPE				= 0
		VO_STRIPE_RED		= VO_EDITCELL_BASE + 0
		VO_STRIPE_GRN		= VO_EDITCELL_BASE + 1
		VO_STRIPE_BLU		= VO_EDITCELL_BASE + 2
		VO_STRIPE_LENGTH	= VO_EDITCELL_BASE + 3

	VP_REC_SETUP			= 1
		/*
		 * these are all the editable cells in the record setup option box
		 */
		VO_CBARS			= VO_EDITCELL_BASE + 4
		VO_LEADER			= VO_EDITCELL_BASE + 6
		VO_LEADER_RED		= VO_EDITCELL_BASE + 7
		VO_LEADER_GRN		= VO_EDITCELL_BASE + 8
		VO_LEADER_BLU		= VO_EDITCELL_BASE + 9
		VO_START_HOLD		= VO_EDITCELL_BASE + 11
		VO_END_HOLD			= VO_EDITCELL_BASE + 12
		VO_TRAILER			= VO_EDITCELL_BASE + 13
		VO_TRAILER_RED		= VO_EDITCELL_BASE + 14
		VO_TRAILER_GRN		= VO_EDITCELL_BASE + 15
		VO_TRAILER_BLU		= VO_EDITCELL_BASE + 16
		VO_FRAMES			= VO_EDITCELL_BASE + 18
		VO_LEADER_FILE		= 0
		VO_TRAILER_FILE		= 1

	VP_OUT_SYSTEM			= 2
		VO_CURRENT_SYSTEM		= 0
		VO_DEFAULT_SYSTEM		= 1
		VO_NEXT_SYSTEM			= 2
		VO_SAVE_SYSTEM			= 3
		VO_EXIT_SYSTEM			= 4

/*
 * Record popup
 */
V_RECORD					= 5

/*
 * Record attributes
 */
	VP_REC_WIRE				= 0
		VO_WIRE_START		= VO_EDITCELL_BASE + 19
		VO_WIRE_END			= VO_EDITCELL_BASE + 20
		VO_WIRE_BY			= VO_EDITCELL_BASE + 21

	VP_REC_MASK				= 1
		VO_MASK_START		= VO_EDITCELL_BASE + 22
		VO_MASK_END			= VO_EDITCELL_BASE + 23
		VO_MASK_BY			= VO_EDITCELL_BASE + 24

	VP_REC_PIX				= 2
		VO_PIX_START		= VO_EDITCELL_BASE + 25
		VO_PIX_END			= VO_EDITCELL_BASE + 26
		VO_PIX_BY			= VO_EDITCELL_BASE + 27

		VO_FIRST_FRAME		= 0
		VO_LAST_FRAME		= 1
		VO_FRAME_NUM		= 2

	VP_REC_ABORT			= 3

/*
 * Input Setup popup
 */
V_IN_SETUP					= 8

/*
 * Input Setup attributes
 */
	VP_IN_SYSTEM			= 0
	VP_ACQ_SETUP			= 1

/*
 * toggle between live and freeze mode
 */
V_TGL_LIVE 					= 9

/*
 * Acquire popup
 */
V_ACQUIRE					= 10

/*
 * Acquire attributes
 */
	VP_ACQ_SEQ				= 0
		VO_SEQ_START		= VO_EDITCELL_BASE + 28
		VO_SEQ_END			= VO_EDITCELL_BASE + 29
		VO_SEQ_BY			= VO_EDITCELL_BASE + 30
		VO_SEQ_SKIP			= VO_EDITCELL_BASE + 31

	VP_ACQ_SINGLE			= 1
		VO_CURRENT			= 0
		VO_GRAB				= 1
		VO_FRAME_ACCURATE	= 2
		VO_SCRN_FIXED		= 0
		VO_SCRN_MOVABLE		= 1
		VO_SAVE_TO_FILE		= 2

	VP_ACQ_ABORT			= 2

/*
 * button to go to old Targa level
 */
V_TARGA						= 14

/*
 * goto other levels
 */
V_GOTO						= 15
