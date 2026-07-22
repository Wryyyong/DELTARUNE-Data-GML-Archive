event_inherited();
bounce_timer = 0;
accel = 0;
hspeed = -random_range(6, 8) * sign(image_xscale);
slowing_down = 0;
sprite_index = spr_bullet_yellow_hat;
image_speed = 0.2;
image_xscale = 2;
scr_lerpvar("image_xscale", 2, 4, 15, -2, "out");
image_yscale = 2;
damage = 25;
yellow_spawned = true;
angle_buildup = 15;

do_contact_kill = function() {
	with (scr_plat_vfx(5555)) {
		die_animend = 1;
		depth -= 1;
	}
};
