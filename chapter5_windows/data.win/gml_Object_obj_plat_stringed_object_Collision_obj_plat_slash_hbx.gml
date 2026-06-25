if (broken)
	exit;

if (hit_cooldown > 0)
	exit;

scr_delay_var("hit_cooldown", 0, 4);
hit_cooldown = 1;

if (attached_object_index == 293) {
	snd_play(snd_punchmed, 1, 0.9);

	if (instance_exists(obj_dw_fcastle_orange_gauntlet)) {
		with (obj_dw_fcastle_orange_gauntlet)
			timer = max(timer, 94);
	}
} else if (attached_object_index == 1238) {
	snd_play(snd_punchmed);
}

var xx = x + lengthdir_x(0.5 * sprite_height, direction - 90);
var yy = y + lengthdir_y(0.5 * sprite_height, direction - 90);
scr_make_ripple(xx, yy, 8, 16777215, 50, 15, 20, depth - 1, undefined, undefined, undefined, 0, undefined, undefined, 2, false);

if (was_hit < 3) {
	was_hit += 1;
	image_blend = merge_color(c_white, c_red, was_hit / 3);
}

rope_active = true;
on_hit(true);
var dir = point_direction(obj_plat_player.x, obj_plat_player.y, x, y);
var force = 8 / weight;
add_force(lengthdir_x(force, dir), lengthdir_y(force, dir) - (5 / weight));
