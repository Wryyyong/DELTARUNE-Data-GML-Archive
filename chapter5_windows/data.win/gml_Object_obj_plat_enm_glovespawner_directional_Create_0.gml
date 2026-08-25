event_inherited();
con = 0;
timer = 0;
hit = 0;
hp = 1;
h_knockback = image_xscale * -8;
v_knockback = -6;
damage = 3;
kb_strength = 12;
spawn_effect = false;
knockback_on_death = false;
deathmarker_lifetime = 1;
active_glove = -4;
init = 0;
image_speed = 0;
back_marker = instance_create(x, y, obj_marker);

with (back_marker) {
	sprite_index = spr_forange_glove_spawner_back;
	image_speed = 0;
	image_angle = other.image_angle;
}

try_spawn_glove = function(arg0) {
	var gloves = 0;

	with (obj_plat_enm_smallglove) {
		if (con < 2)
			gloves++;
	}

	timer = 0;

	if (arg0) {
		image_index = 1;
		scr_delay_var("image_index", 0, 20);
	}

	if (gloves < glove_limit) {
		if (!arg0) {
			image_index = 1;
			scr_delay_var("image_index", 0, 20);
		}

		var glove = instance_create(x, y, obj_plat_enm_smallglove);
		active_glove = glove;

		with (glove) {
			con = 0;
			breaks_on_wall_contact = true;
			depth = other.depth + 1;
			image_angle = other.image_angle - 90;
			hspeed = lengthdir_x(-5, image_angle);
			vspeed = lengthdir_y(-5, image_angle);
			su_act.blocked = true;
			movepattern = other.movepattern;
		}
	} else if (arg0) {
		for (var i = 0; i < 3; i++) {
			var marker = instance_create(x, y, obj_marker);

			with (marker) {
				depth = other.depth + 1;
				sprite_index = spr_cakesmoke_white;
				image_angle = random_range(0, 360);
				direction = random_range(70, 110) + other.image_angle;
				speed = random_range(6, 8);
				scr_lerpvar("speed", speed, speed * 0.1, 30, 2, "out");
				scr_doom(self, 30);
				image_blend = c_orange;
				scr_lerpvar("image_alpha", 1, 0, 30);
			}
		}
	}
};

get_hurt = function(arg0) {
	if (con < 2) {
		with (arg0) {
			if (!hit_check(other.id))
				exit;
		}

		hit = 1;

		with (arg0)
			do_hbx_hit(-4, -1, 1.5 - ((0.5 * other.hp) / other.__max_hp));

		with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
			sprite_index = spr_smokepuff;
			image_speed = 2;
		}

		try_spawn_glove(true);
		scr_shakeobj();
	}
};
