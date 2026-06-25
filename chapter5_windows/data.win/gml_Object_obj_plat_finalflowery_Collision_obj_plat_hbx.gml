with (other) {
	if (!hit_check(other.id))
		exit;
}

if (mean(bbox_left, bbox_right) < (obj_plat_player.x - 10))
	exit;

hp--;
hit = 1;

if (!instance_exists(dashbullet))
	exit;

instance_destroy(dashbullet);

if (hp <= 0) {
	instance_destroy();
	exit;
}

with (obj_plat_player)
	attacking = false;

snd_play(snd_ultraswing, 0.8, 2);
snd_play(snd_ultraswing, 0.6, 1.5);
snd_play(snd_ultraswing, 0.3, 1);

if (only_jarona) {
	attack_speed += 1.7;

	with (obj_dw_flowerydash) {
	}
} else {
	attack_speed += 2;
}

with (other)
	do_hbx_hit(-4);

if (is_final_jarona) {
	with (instance_create(0, 0, obj_marker)) {
		sprite_index = spr_pxwhite;
		image_xscale = 640;
		image_yscale = 480;
		snd_play(snd_explosion_mmx);
		image_alpha = 0.1;
		scr_lerpvar("image_alpha", 0.1, 0, 20);
		scr_doom(self, 10);
	}

	switch_con(3);
} else {
	var me = id;

	with (obj_parallax_cliffs)
		sun_colour = me.sunset_cycle[me.sunset_index];

	sunset_index++;

	if (sunset_index >= array_length(me.sunset_cycle))
		sunset_index = 0;

	switch_subcon(9);
	falling_petal_particle_system.depth = depth - 1;

	repeat (12) {
		falling_petal_particle_system.x = random_range(x, x + sprite_width);
		falling_petal_particle_system.y = random_range(y, y + sprite_height);
		falling_petal_struct.image_blend = make_color_hsv((irandom_range(1, 6) / 7) * 255, 255, 255);
		falling_petal_struct.hspeed = random_range(6, 20);
		falling_petal_struct.vspeed = random_range(-4, -6);
		falling_petal_struct.custom_data = [-30 / irandom_range(40, 65), 7 / irandom_range(40, 65)];
		falling_petal_particle_system.emit(falling_petal_struct);
	}

	for (var i = 1; i < 5; i++) {
		var ai = instance_create_depth(mean(x, other.x), mean(y, other.y), 100000, obj_afterimage_screen);

		with (ai) {
			xscale = 1;
			yscale = 1;
			alpha = 0.3;
			xrate = 0.03 * i;
			yrate = 0.03 * i;
			faderate = 0.025;
		}
	}

	do_hit_event();
	scr_plat_hitstop_global(8);
	shake = 4;
	flash_hurt(255);

	with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
		sprite_index = spr_hit_vfx;
		image_speed = 1;
	}

	with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
		sprite_index = spr_smokepuff;
		image_speed = 2;
	}
}

hspeed = 0;
vspeed = 0;
snd_play(snd_explosion_mmx);
sprite_index = spr_omegaflowery_hurt;
