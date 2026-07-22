hp -= 3;
snd_play(snd_punchmed);

with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
	sprite_index = spr_hit_vfx;
	image_speed = 1;
}

with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
	sprite_index = spr_smokepuff;
	image_speed = 2;
}

var i = 0;

while (i < 2) {
	var xx = x;
	var yy = random_range(bbox_top + 40, bbox_bottom - 40);
	var paperscraps = instance_create_depth(xx, yy, depth - 3, obj_marker_fancy);

	with (paperscraps) {
		sprite_index = choose(spr_plat_paperscraps_1, spr_plat_paperscraps_2, spr_plat_paperscraps_3, spr_plat_paperscraps_4, spr_plat_paperscraps_5);
		image_speed = random_range(0.2, 0.25);
		scr_darksize();
		timer = 0;
		scr_plat_make_pauseable(id);
		swaydirection = (i * 2) - 1;
		depth = other.depth;
		hspeed = random_range(-7, -25);
		vspeed = random_range(-5, 1);

		step_func = function() {
			if (!global.pause_plat) {
				timer++;
				hspeed = lerp(hspeed, sin(timer * 0.1) * swaydirection * 4, 0.03);
				hspeed *= 0.99;

				if (abs(hspeed) < 3)
					vspeed = max(vspeed - 0.1, 3);
				else
					vspeed = min(vspeed + 0.1, 6);
			}
		};

		var doomtime = 90;
		scr_lerpvar("image_alpha", 12, 0, doomtime);
		scr_doom(self, doomtime);
	}

	i += 0.25;
}

with (instance_create(x, y, obj_marker_fancy)) {
	scr_spritematch(other);
	scr_plat_make_pauseable(id);
	image_speed = 0.25;
	depth = other.depth;
	image_index = 1;

	step_func = function() {
		if (image_index >= 5)
			image_speed = 0;
	};

	scr_lerpvar("image_alpha", 2, 0, 60);
	scr_doom(self, 60);
}

image_index++;

with (other)
	instance_destroy();

if (hp <= 0)
	instance_destroy();
