var cf = ds_list_find_value(flower_list, 0);
grazepoints = 6;

with (instance_create_depth(x, y, depth - 1, obj_yellow_beam)) {
	if (instance_exists(other.last_beam)) {
		other.last_beam.r = 255;
		other.last_beam.g = 255;
		other.last_beam.b = 255;
		other.last_beam.circle_width += other.last_beam.circle_reduce * 2;
		other.last_beam.alarm[0] += 2;
	}

	setup(other.beam_x, other.beam_y, cf.x, cf.y, 12 * cf.image_xscale, 0, 16 * cf.image_xscale, 8, 32);
	other.last_beam = id;
}

beam_x = cf.x;
beam_y = cf.y;
var randangle = choose(0, 11.25, 22.5, 33.75, -11.25, -22.5, -33.75);

for (a = 0; a < 8; a++) {
	with (scr_fire_bullet(cf.x, cf.y, obj_regularbullet, (45 * a) + randangle, 9, spr_enemy_blue_bullet_petal, 0, true)) {
		speed -= ((other.a % 2) * 3);
		image_xscale = 1;
		image_yscale = 4;
		image_angle = direction;
		gravity_direction = direction;
		friction = -0.3;
		scr_lerpvar("speed", speed, 1, 8);
		scr_lerpvar("image_xscale", 1, 2, 8);
		scr_lerpvar("image_yscale", 4, 2, 8);
	}
}

instance_destroy(cf);
snd_play(snd_bomb);
ds_list_delete(flower_list, 0);

if (ds_list_size(flower_list)) {
	alarm[1] = 5;
} else {
	beam_x = obj_yellow_enemy.x;
	beam_y = obj_yellow_enemy.y + 46;
}
