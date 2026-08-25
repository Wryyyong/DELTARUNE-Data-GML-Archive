con = -1;
customcon = 0;
scr_delay_var("con", 0, 30);
global.interact = 1;
scr_flag_set(1324, 2);
snd_free_all();
blackall = scr_dark_marker(-10, -10, spr_pixel_white);
blackall.image_xscale = 999;
blackall.image_yscale = 999;
blackall.depth = 6000;
blackall.image_blend = c_black;
blackall.visible = 1;
drip_marker = scr_marker(camerax() - 100, cameray() - 100, spr_whitepixel);
drip_marker.depth = blackall.depth - 10;
drip_marker.image_blend = c_red;
drip_marker.image_xscale = 2;
drip_marker.image_yscale = 2;
drip_marker.image_alpha = 0;
drip_move = false;
drip_siner = 0;
var _id = id;
_convo_controller = instance_create(0, 0, obj_ch5_LW01W_convo);

with (_convo_controller)
	init_parent(_id);

_kris_escape = instance_create(210, 97, obj_ch5_LW01W_escape);

with (_kris_escape) {
	init_parent(_id);
	image_speed = 0;
	visible = 0;
	scr_depth();
}

var bed_cover_marker = scr_marker(245, 96, spr_krisroom_bed_blanket);

with (bed_cover_marker)
	scr_depth();

var wagon_marker = scr_marker(235, 165, spr_redwagon);

with (wagon_marker)
	scr_depth();

_escape_finished = false;

trigger_event = function(arg0) {
	switch (arg0) {
		case "convo_tree_finished":
			snd_play(snd_escaped);
			break;

		case "kris_escape":
			_escape_finished = true;

			with (_convo_controller)
				stop_convo();

			break;
	}
};
