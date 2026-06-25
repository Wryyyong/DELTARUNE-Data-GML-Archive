slashes++;

if (slashes >= 1 && image_index == 0) {
	event_user(1);
	exit;
}

if (image_index == 2) {
	snd_play(snd_metal_hit_strong);
	var xx = mean(other.x, x) + random_range(-20, 20);
	var yy = y + random_range(20, 60);
	var dmg = instance_create(xx, yy, obj_dmgwriter);
	dmg.damage = 0;
	dmg.showzeroes = 1;
	dmg.noextend = 1;
	scr_make_ripple(xx, yy, 4, 16777215, 30, 30, 20, depth - 1, undefined, undefined, undefined, 0, undefined, undefined, 2, false);

	with (other)
		instance_destroy();

	exit;
}

for (var i = 0; i < 4; i++) {
	var splash = instance_create_depth(x + (0.5 * sprite_width), y + (0.5 * sprite_height), depth - 600, obj_marker_fancy);

	with (splash) {
		sprite_index = spr_bread_chunk;
		image_speed = 0;
		image_xscale = random_range(1, 3);
		image_yscale = random_range(1, 3);
		image_index = choose(0, 1);
		direction = random_range(0, 360);
		speed = random_range(5, 12);
		gravity = 0.5;
		image_angle = direction;
		var doom = random_range(30, 90);
		scr_doom(self, doom);
		scr_lerpvar("image_alpha", 1 + random_range(0, 3), 0, doom);

		step_func = function() {
			image_angle = direction;
		};
	}
}

with (other)
	instance_destroy();

snd_play(snd_splat, 0.1, 3);
