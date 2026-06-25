scr_platswap_init();
image_speed = 0;
far_background = false;
barrier_plat = instance_create(x - 8, y + 40, obj_plat_block);

if (collision_align < 0)
	barrier_plat.x = x - 40;
else if (collision_align > 0)
	barrier_plat.x = (x + 40) - 16;

barrier_plat.image_xscale = 0.4;
barrier_plat.image_yscale = image_yscale - 1;
barrier_plat.visible = 0;
barrier_ow = instance_create(x - 8, y + 40, obj_solidblocksized);
barrier_ow.image_xscale = 0.4;
barrier_ow.image_yscale = image_yscale - 1;
is_broken = false;
fusurface = -4;
break_timer = 0;
impact_y = 160;
impact_dir = 0;
wobbler = 0;
break_time = 10;
front_marker = instance_create(x, y, obj_marker_fancy);

with (front_marker) {
	target = other;

	draw_func = function() {
		with (target) {
			var xx = x;
			var plata = 0;
			var platb = 1;
			var yy = y + (40 * plata);
			var xs = image_xscale;
			var ys = 2 * platb;

			if (is_broken) {
				xs = image_xscale;
				ys = 2 * platb;
				draw_sprite_ext(spr_plat_orangewall_broken, 0, xx, (yy + 40) - (40 * (1 - plata)), xs, ys, image_angle, image_blend, image_alpha);
				xx += (lengthdir_y(ys + plata, image_angle) * 40);
				yy += (lengthdir_x(ys + plata, image_angle) * 40);
				xs = image_xscale;
				ys = image_yscale - (4 * platb);
				draw_sprite_ext(spr_plat_orangewall_broken_loop, 1, xx, yy, xs, (ys * 0.5) - (2 * plata), image_angle, image_blend, image_alpha);
				xx += (lengthdir_y(ys, image_angle) * 40);
				yy += ((lengthdir_x(ys, image_angle) * 40) - (80 * plata));
				xs = image_xscale;
				ys = 2 * platb;
				draw_sprite_ext(spr_plat_orangewall_broken, 1, xx, yy, xs, ys, image_angle, image_blend, image_alpha);
			}
		}
	};
}

depth_set = false;

break_wall = function(arg0 = 160, arg1 = 0) {
	impact_y = arg0;
	is_broken = true;
	impact_dir = arg1;
	snd_play(snd_paperbreak);

	with (barrier_plat)
		instance_destroy();

	with (barrier_ow)
		instance_destroy();

	if (disappearflag > 0)
		scr_flag_set_ext(disappearflag, disappearflagbit, 1);
};

if (disappearflag > 0) {
	if (scr_flag_get_ext(disappearflag, disappearflagbit) == 1) {
		is_broken = true;
		break_timer = 6;

		with (barrier_ow)
			instance_destroy();

		with (barrier_plat)
			instance_destroy();

		exit;
	}
}
