if (hp > 0)
	exit;

audio_stop_sound(snd_punchweak);
snd_play_pitch(snd_punchweak, 1.1);
var _y = (bbox_bottom + bbox_top) / 2;

with (instance_create_depth(x, _y, depth, obj_plat_vfx)) {
	sprite_index = spr_hit_vfx;
	image_speed = 1;
}

with (instance_create_depth(x, _y, depth, obj_flowerdie)) {
	if (other.big_grass)
		sprite_index = spr_papergrass_pieces_big;
	else
		sprite_index = spr_papergrass_pieces;

	scale = other.image_xscale;
	speed = 5;
	image_blend = other.image_blend;
}

scr_plat_makecoins(x, _y, -coincount, 90, 35, 6, 3, depth);

if (flag > 0)
	global.flag[flag] = scr_set_bitmask_value(global.flag[flag], flagbit, 1, 1);
