if (!i_ex(obj_ch5_LWF02_bg))
	var bg = instance_create(0, 0, obj_ch5_LWF02_bg);

customcon = 0;
auto_mode = scr_flag_get(1804) == 2;
con = 0;
blackall = scr_dark_marker(-10, -10, spr_pixel_white);
blackall.image_xscale = 999;
blackall.image_yscale = 999;
blackall.depth = 100;
blackall.image_blend = c_black;
blackall.visible = 1;
bgm_track[0] = -4;
bgm_track[1] = -4;
global.interact = 1;

if (!snd_is_playing(global.currentsong[1])) {
	global.currentsong[0] = snd_init("festival_night.ogg");
	global.currentsong[1] = mus_loop(global.currentsong[0]);
}

_door_marker = instance_create(288, 62, obj_marker_palette);

with (_door_marker) {
	sprite_index = spr_darkdoor;
	current_palette = 8;
	palette_index = 1;
	image_speed = 0;
	scr_depth();
}

_door_susie_marker = instance_create(275, 62, obj_marker_palette);

with (_door_susie_marker) {
	sprite_index = spr_susie_close_door_start;
	current_palette = 8;
	palette_index = 1;
	image_speed = 0;
	visible = 0;
	scr_depth();
}

_trigger = instance_create(190, 160, obj_trigger);

with (_trigger) {
	image_yscale = 2;
	image_xscale = 30;
}

lose_control = function() {
	global.interact = 1;
};
