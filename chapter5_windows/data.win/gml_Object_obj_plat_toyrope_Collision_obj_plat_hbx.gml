if (broken)
	exit;

if (hit_cooldown > 0)
	exit;

scr_delay_var("hit_cooldown", 0, 4);
hit_cooldown = 1;
on_hit(true);

if (!swaying) {
	scr_lerpvar("image_index", 0, 4 * image_number, 40, -1, "out");
	snd_play(snd_sparkle_glock, 0.7, choose(1.3, 1.5, 1.7));
} else {
	rope_active = true;
	var dir = point_direction(obj_plat_player.x, obj_plat_player.y, x, y);
	add_force(lengthdir_x(3, dir), 0);
}
