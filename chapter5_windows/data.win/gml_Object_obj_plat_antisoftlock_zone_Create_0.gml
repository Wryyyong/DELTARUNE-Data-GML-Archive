softlock_detected = false;

on_softlock_detected = function() {
	scr_debug_print("Softlock found. Override on_softlock_detected to handle it.");
};

on_exit_softlock_zone = function() {
};

CONVERSATION_FLAG = 1317;
CONVERSATION_FLAGBIT = 3;
CONVERSATION_END_FLAGBIT = 8;
conversation = 0;
conversation_progress = scr_flag_get_ext(CONVERSATION_FLAG, CONVERSATION_FLAGBIT, 2);

if (scr_flag_get_ext(CONVERSATION_FLAG, CONVERSATION_END_FLAGBIT))
	conversation_progress = -1;

visible = 0;
markerdelay = 0;

debugmarker = function(arg0, arg1, arg2 = 0) {
	markerdelay++;

	with (obj_plat_player) {
		scr_script_delayed(function(arg0, arg1, arg2) {
			with (instance_create(arg0, arg1, obj_marker)) {
				scr_doom(self, 30);
				scr_spritematch(other.id);
				sprite_index = other.mask_index;
				image_blend = arg2 ? c_white : make_color_hsv(arg0 * 0.2, 255, 255);
				x = xstart;
				y = ystart;
				x = bbox_left;
				y = bbox_top;
				image_xscale = bbox_right - bbox_left;
				image_yscale = bbox_bottom - bbox_top;
				sprite_index = spr_pxwhite;
				image_alpha = 0.5;
			}
		}, 4 * other.markerdelay, arg0, arg1, arg2);
	}
};
