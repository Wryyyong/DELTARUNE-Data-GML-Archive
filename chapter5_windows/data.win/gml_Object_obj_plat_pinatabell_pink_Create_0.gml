event_inherited();
was_hit = false;
scr_depth();

ringbell = function() {
	scr_plat_susie_attack_fast(self, true);

	if (!was_hit) {
	}
};

hit_cooldown = 0;
image_speed = 0.1;

explode = function() {
	for (var i = 0; i < 20; i++) {
		var dir = (i / 20) * 360;
		var marker = instance_create(x + lengthdir_x(0.5 * sprite_height, direction - 90), y + lengthdir_y(0.5 * sprite_height, direction - 90), obj_marker);

		with (marker) {
			sprite_index = spr_tinysparkle_x;
			image_speed = 0.5;
			scr_lerpvar("image_alpha", 1, 0, 60);
			direction = dir;
			speed = 6;
			friction = 0.05;
			gravity = random_range(0.3, 0.6);
			scr_doom(self, 60);
		}
	}

	for (var i = 0; i < 6; i++) {
		var dir = random_range(-25, 25) * 90;
		var marker = instance_create(x + lengthdir_x(0.5 * sprite_height, direction - 90), y + lengthdir_y(0.5 * sprite_height, direction - 90), obj_marker_fancy);

		with (marker) {
			sprite_index = spr_bell_shard;
			image_index = random(3);
			image_speed = 0;
			image_angle = random_range(0, 300);

			step_func = function() {
				image_angle += 16;
			};

			direction = dir;
			speed = random_range(7, 12);
			friction = 0.05;
			gravity = random_range(0.8, 1);
			scr_doom(self, 180);
		}
	}

	snd_play(snd_glassbreak);
	scr_plat_makecoins(x, y, coincount, 90, 45, 8, 4, undefined, true, true);
	broken = true;
};

on_hit = function(arg0) {
};

force_angle = 0;

if (flag > 0) {
	var bust = scr_get_bitmask_value(global.flag[flag], flagbit, 1);

	if (bust)
		instance_destroy(self);
}
