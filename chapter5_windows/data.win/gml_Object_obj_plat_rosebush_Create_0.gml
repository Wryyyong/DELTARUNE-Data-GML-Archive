bullets = [];
scr_platswap_init(self, 2);
bullet_slots = [];

generate_bullets = function() {
	var yy = 10;
	var to = 0;

	while (yy < (sprite_height - 40)) {
		var sway = random_range(-10, 10);

		if (array_length(typeorder) > 0) {
			red = typeorder[to];
			to++;

			if (to >= array_length(typeorder))
				to = 0;
		}

		if (red >= 0) {
			var xxx = x + lengthdir_x(sway, image_angle) + lengthdir_y(yy, image_angle);
			var yyy = (y + lengthdir_y(sway, image_angle)) - lengthdir_x(yy, image_angle);

			with (instance_create(xxx, yyy, red ? obj_plat_bulletred_rose : obj_plat_bulletblue_rose)) {
				despawn_in_ow_mode = false;
				xoffset = x - other.x;
				yoffset = y - other.y;
				neutralizable = other.regenerate_bullets;
				h_amp = irandom_range(4, 7);
				v_amp = irandom_range(4, 7);
				h_freq = random_range(1.1, 1.3) * choose(-1, 1);
				v_freq = random_range(1.1, 1.3) * choose(-1, 1);
				h_offset = random_range(0, 1);
				v_offset = random_range(0, 1);
				array_push(other.bullets, self);
				array_push(other.bullet_slots, {
					x: x,
					y: y
				});
				lastx = 0;
				lasty = 0;
			}
		}

		yy += 60;
	}
};

if (generate_on_start)
	generate_bullets();
