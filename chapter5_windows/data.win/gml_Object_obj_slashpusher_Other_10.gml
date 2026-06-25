if (minigame_pos > 1)
	exit;

if (minigame_tag != 0 && minigame_pos <= 0)
	exit;

if (hitcooldown > 0)
	exit;

if (closed_state == 1)
	exit;

if (!visible)
	exit;

if (move_mode)
	hitcooldown = 5;
else
	hitcooldown = 15;

var played_impact_sound = false;
var att = 0;
var pitch = 1;

with (obj_plat_camera) {
	att = 1 - ((point_distance(other.x, other.y, x, y) - 300) / 200);

	for (var i = 0; i < (other.index % 7); i++)
		pitch *= 1.059;
}

if (!yellow_bouncer) {
	with (obj_plat_hbx) {
		snd_stop(snd_smallswing);
		snd_stop(snd_heavyswing);
		snd_stop(snd_ultraswing);
		played_impact_sound = true;
		impact_sfx = 421;
		impact_volume = 0.3 * att;
		do_hbx_hit(-4, 6, 1.5);
	}

	bulb_hitstop = 6;
}

if (att > 0) {
	if (!played_impact_sound) {
	}

	snd_stop(snd_glove_launch);
	var snd = snd_play(snd_glove_launch, att * 0.87, 1);
	snd_volume(snd, 0, 25);
	scr_script_delayed(snd_play, 4, 397, 0.8 * att, pitch).respect_plat_pause = false;
}

flash = 8;
var str = strength * 4;

if (autocloses || closed) {
	closed_state = 1;
	sprite_index = spr_plat_slashpusher_closed;
}

lerptimer = 1;

if (!directional)
	lerpdirection = 180 + angle;
else if (i_ex(obj_plat_player))
	lerpdirection = 180 + point_direction(x, y, obj_plat_player.x, obj_plat_player.y);

if (!directional && i_ex(obj_plat_player)) {
	var x_perp = lengthdir_x(1, lerpdirection);
	var y_perp = lengthdir_y(1, lerpdirection);
	var dp = dot_product(x_perp, y_perp, obj_plat_player.x - x, obj_plat_player.y - y);
	str += (0.025 * dp);
}

if (!yellow_bouncer) {
	obj_plat_player.paused = false;
	obj_plat_player.hspeed = lengthdir_x(str, 180 + lerpdirection);
	obj_plat_player.vspeed = min(obj_plat_player.vspeed, lengthdir_y(str, 180 + lerpdirection));
	obj_plat_player.jump_boost = true;
}

with (scr_plat_vfx(3352)) {
	image_xscale = choose(1, -1) * 2;
	image_yscale = choose(1, -1) * 2;
	image_angle = irandom(360);
}

with (scr_afterimage_grow()) {
	depth = other.depth + 1;
	image_blend = other.directional ? c_yellow : c_teal;
	image_angle = 0;
	image_index = other.image_index;
	direction = other.lerpdirection;
	speed = 2;
}

with (instance_create(x, y, obj_animation)) {
	sprite_index = spr_vfx_directional_hit;
	image_xscale = 2;
	image_yscale = 2;
	image_speed = 0.5;
	image_index = 1;
	depth = other.depth + 1;
	image_angle = other.lerpdirection;
}

if (minigame_pos == 1) {
	with (obj_slashpush_minigame)
		scr_update();
}
