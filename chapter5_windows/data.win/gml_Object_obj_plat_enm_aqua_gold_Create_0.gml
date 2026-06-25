event_inherited();
throwsign = 1;
knives = 0;
hp = 999;
aim = 0;
aim_error = 0;
x_home = xstart;
y_home = ystart;
coindrops = 1;
attacking = false;
lerpinst[0] = -4;
_yellow = 5623039;
nextlerp = 0;
targetlerp = [[0, 0, 15], [0, 1, 15], [1, 0, 15], [1, 1, 15]];
con = 0;
contimer = 0;

if (x < (camerax() + (0.5 * camerawidth()))) {
	nextlerp = 2;
	con = 1;
}

remx = 0;
remy = 0;
attacktimer = -1;
hit = 0;
image_speed = 0.25;
gtime = 10;
evadecon = 0;
evadetimer = 0;
evadedirection = 0;
reteleport_timer = 50;
petal_color = _yellow;
phase_offset = random_range(0, 3);

get_hurt = function(arg0) {
	if (paused || custom_paused)
		exit;

	with (arg0) {
		if (!hit_check(other.id))
			exit;
	}

	scr_plat_makecoins(x, y, 5, 90, 90, 8, 4, depth);
	hit = 1;
	hp--;
	cancel_stun();

	with (arg0)
		do_hbx_hit(-4, -1, 1.5 - ((0.5 * other.hp) / other.__max_hp));

	spawn_hit_petals(3, point_direction(arg0.x, arg0.y, x, y), 1);

	if (hp > 0)
		scr_afterimage_monochrome(_yellow, true);

	instance_destroy();
};
