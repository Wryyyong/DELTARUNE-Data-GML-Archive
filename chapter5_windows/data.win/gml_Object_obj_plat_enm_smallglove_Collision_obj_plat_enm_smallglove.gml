if (standby)
	exit;

if (other.con != 2)
	exit;

if (parallax_depth > 0 || other.parallax_depth > 0)
	exit;

if (movepattern == 5 && !(!standby && (sinetimer % 360) >= 90 && (sinetimer % 360) <= 270))
	exit;

if (other.movepattern == 5 && !(!other.standby && (other.sinetimer % 360) >= 90 && (other.sinetimer % 360) <= 270))
	exit;

if (con == 2)
	exit;

timer = 0;
con = 2;
xscale_mod = 0.5;
yscale_mod = 1.5;
hit_angle = point_direction(other.xprevious, other.yprevious, x, y);
flash_hurt(4235519);
direction = hit_angle;
snd_stop(snd_smallswing);
snd_stop(snd_heavyswing);
snd_stop(snd_ultraswing);
snd_stop(snd_punchmed);
snd_play(snd_whack_absurdlyloud, 0.1, 1.5);
queue_sound = true;

if (place_meeting(x, y, obj_plat_block) || fusuma_bounce) {
	event_user(9);
	hit_angle = direction;
}

image_angle = hit_angle;

with (instance_create(x, y, obj_animation)) {
	sprite_index = spr_vfx_directional_hit;
	image_xscale = 2;
	image_yscale = 2;
	image_speed = 0.5;
	depth = other.depth + 1;
	image_angle = other.hit_angle;
}

var lx = lengthdir_x(1, hit_angle);
var ly = lengthdir_y(1, hit_angle);
var inc = 6;

for (var i = 0; i < inc; i++) {
	with (instance_create(x + (lx * ((20 * i) + 2)), y + (ly * ((20 * i) + 2)), obj_marker_fancy)) {
		sprite_index = spr_plat_targetmode_arrow;
		image_angle = other.hit_angle;
		image_speed = 0;
		image_xscale = 0;
		image_yscale = 0;
		depth = other.depth - 1;
		scr_script_delayed(scr_lerpvar, i + 1, "image_xscale", 0, 1, 3, 1, "out");
		scr_script_delayed(scr_lerpvar, i + 1, "image_yscale", 0, 1, 3, 1, "out");
		timer = -i;
		image_blend = c_orange;

		step_func = function() {
			timer++;
			image_alpha = (sin(timer * 0.2) * 0.7) + 0.4;

			if (timer > 6 && image_alpha <= 0)
				instance_destroy();
		};
	}
}

with (other) {
	timer = 0;
	con = 2;
	xscale_mod = 0.5;
	yscale_mod = 1.5;
	var surf_norm = other.hit_angle - 90;
	var angle_incidence = angle_difference(hit_angle, surf_norm);
	hit_angle += (2 * angle_incidence);

	if (place_meeting(x, y, obj_plat_block) || fusuma_bounce) {
		event_user(9);
		hit_angle = direction;
	}

	flash_hurt(4235519);
	image_angle = hit_angle;

	with (instance_create(x, y, obj_animation)) {
		sprite_index = spr_vfx_directional_hit;
		image_xscale = 2;
		image_yscale = 2;
		image_speed = 0.5;
		depth = other.depth + 1;
		image_angle = other.hit_angle;
	}

	lx = lengthdir_x(1, hit_angle);
	ly = lengthdir_y(1, hit_angle);
	inc = 6;

	for (var i = 0; i < inc; i++) {
		with (instance_create(x + (lx * ((20 * i) + 2)), y + (ly * ((20 * i) + 2)), obj_marker_fancy)) {
			sprite_index = spr_plat_targetmode_arrow;
			image_angle = other.hit_angle;
			image_speed = 0;
			image_xscale = 0;
			image_yscale = 0;
			depth = other.depth - 1;
			scr_script_delayed(scr_lerpvar, i + 1, "image_xscale", 0, 1, 3, 1, "out");
			scr_script_delayed(scr_lerpvar, i + 1, "image_yscale", 0, 1, 3, 1, "out");
			timer = -i;
			image_blend = c_orange;

			step_func = function() {
				timer++;
				image_alpha = (sin(timer * 0.2) * 0.7) + 0.4;

				if (timer > 6 && image_alpha <= 0)
					instance_destroy();
			};
		}
	}
}
