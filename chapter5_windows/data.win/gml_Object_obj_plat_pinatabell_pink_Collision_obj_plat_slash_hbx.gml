if (broken)
	exit;

if (was_hit > 0)
	exit;

if (hit_cooldown > 0)
	exit;

scr_delay_var("hit_cooldown", 0, 4);
hit_cooldown = 1;
snd = snd_play(snd_playablebell, 1, 1.2);
snd_pitch_time(snd, 0.3, 15);
snd = snd_play(snd_playablebell, 1, 0.2);
snd_pitch_time(snd, 1.5, 60);
var xx = x + lengthdir_x(0.5 * sprite_height, direction - 90);
var yy = y + lengthdir_y(0.5 * sprite_height, direction - 90);
scr_make_ripple(xx, yy, 8, 16777215, 50, 15, 20, depth - 1, undefined, undefined, undefined, 0, undefined, undefined, 2, false);

if (was_hit < 3) {
	was_hit += 1;
	image_blend = merge_color(c_white, c_red, was_hit / 3);
}

if (was_hit == 3)
	explode();

rope_active = true;
force_simulate = true;
on_hit(true);
var dir = point_direction(obj_plat_player.x, obj_plat_player.y, x, y);
add_force(lengthdir_x(15, dir), lengthdir_y(15, dir) - 5);
force_angle = dir;
scr_plat_makecoins(x, y, 1, 90, 45, 8, 4, undefined, true, true);

if (flag > 0)
	global.flag[flag] = scr_set_bitmask_value(global.flag[flag], flagbit, 1, 1);
