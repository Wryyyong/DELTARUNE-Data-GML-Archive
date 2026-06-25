parallax_depth = 0;
platform_shoot_con = 0;
platform_shoot_timer = 0;
platform_target = -4;
parallax_x = x;
parallax_y = y;
shoot_timer = 0;
shoot_con = 0;
plat_shooting = false;
target_shooting = false;
depth = 15000000;
image_speed = 0;
anchoroffset_x = 560;
anchoroffset_y = 100;
reticle_x = 0;
reticle_y = 0;
finaltimer = 0;
bluex = 600;
bluey = -40;
begin_delay = 30;
scr_plat_make_pauseable(self);
movecon = -1;
remy = 0;
sinertimer = 0;

spawn_petals = function(arg0, arg1, arg2, arg3 = 1, arg4 = 0) {
	var _dir = 270 + irandom_range(-5, 5);
	var _len = irandom(50);

	with (instance_create(arg0 + lengthdir_x(_len, _dir), arg1 + 20 + lengthdir_y(_len * 0.5, _dir), obj_marker_parallax)) {
		sprite_index = spr_falling_petal;
		image_index = irandom(4);
		is = 0.125 * choose(1, 0.5, 0.75);
		image_blend = merge_color(c_yellow, c_red, arg4);
		scr_darksize();
		parallax_depth = other.parallax_depth;
		_p = other;

		if (variable_instance_exists(other.id, "_p_d"))
			depth = other._p_d + 1000;
		else
			depth = _p.depth + 1000;

		direction = _dir;
		gravity_direction = 270;
		ys = random_range(0.35, 0.5) * arg3 * 4;
		image_xscale = choose(2, -2);
		timer = 0;

		step_func = function() {
			if (!global.pause_plat) {
				timer++;
				image_speed = is;
				vspeed -= ys;
				x = xstart + (sin(timer * 0.22) * ((timer * 0.5) + 4) * image_xscale * 0.5);
				hspeed = scr_approach(hspeed, 0, 0.05);
				image_alpha -= 0.016666666666666666;

				if (image_alpha <= 0)
					instance_destroy(id);
			} else {
				vspeed = 0;
				image_speed = 0;
			}
		};
	}
};
