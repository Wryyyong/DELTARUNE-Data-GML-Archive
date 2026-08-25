enum UnknownEnum {
	Value_0
}

event_inherited();
con = 0;
timer = 40;
hit = 0;
hp = 1;
scr_plat_set_group(UnknownEnum.Value_0);
h_knockback = image_xscale * -8;
v_knockback = -6;
damage = 3;
kb_strength = 12;
spawn_effect = false;
knockback_on_death = false;
deathmarker_lifetime = 1;
parallax_depth = 0.1;
image_blend = merge_color(c_white, c_black, 0.4);

if (movepattern == 5) {
	depth = 1529000;
	parallax_depth = 0;
	image_blend = merge_color(c_white, c_black, 0.7);
	image_xscale = sign(image_xscale);
	image_yscale = 1;
}

active_glove = -4;
init = 0;
image_speed = 0;

try_spawn_glove = function(arg0) {
	var gloves = 0;

	with (obj_plat_enm_smallglove) {
		if (con < 2)
			gloves++;
	}

	timer = irandom_range(-10, 10);

	if (i_ex(active_glove))
		exit;

	if (arg0)
		scr_script_delayed(scr_lerpvar, 10, "image_index", image_index, 0, 9);

	if (gloves < glove_limit) {
		if (!arg0)
			scr_script_delayed(scr_lerpvar, 10, "image_index", image_index, 0, 9);

		var glove = instance_create(x, y, obj_plat_enm_smallglove);
		active_glove = glove;

		if (movepattern != 5 && collision_circle(x, y, 20, obj_plat_player, false, true)) {
			glove.standby = true;
			glove.su_act.blocked = true;
		}

		snd_stop(snd_flowerspwn1);
		snd_play(snd_flowerspwn1, 1 - ((movepattern == 5) * 0.3));

		with (glove) {
			con = 0;
			generated = true;
			movepattern = other.movepattern;
			home = other.id;
			siner = 1;
			flip = other.flip;
			depth = other.depth - 1;
			image_angle = other.image_angle - 90;

			if (movepattern == 5) {
				damage = 0;
				speedmultiplier = 0;
				spawn_direction = 0;
				freq_mult = other.freq_mult;
				depth = 1525000;
				image_alpha = -1;
			} else {
				image_blend = merge_color(c_white, c_gray, 0.3);
				image_angle = 90 - (45 * sign(other.image_xscale));
				damage = 0;
				spawn_direction = sign(other.image_xscale);
				parallax_depth = other.parallax_depth;
				xscale_mod = 0.3;
				yscale_mod = 0.3;
			}
		}
	} else if (arg0) {
		for (var i = 0; i < 3; i++) {
			var marker = instance_create(x, y, obj_marker);

			with (marker) {
				depth = other.depth + 1;
				sprite_index = spr_cakesmoke_white;
				image_angle = random_range(0, 360);
				direction = random_range(0, 360);
				speed = random_range(6, 8);
				scr_lerpvar("speed", speed, speed * 0.1, 30, 2, "out");
				scr_doom(self, 30);
				image_blend = c_orange;
				scr_lerpvar("image_alpha", 1, 0, 30);
			}
		}
	}
};

get_hurt = function() {
};
