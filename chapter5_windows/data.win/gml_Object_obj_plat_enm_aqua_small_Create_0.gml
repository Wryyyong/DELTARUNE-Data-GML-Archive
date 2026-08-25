event_inherited();
throwsign = 1;
knives = 0;
su_act.blocked = true;
hp = 9;
aim = 0;
aim_error = 0;
x_home = xstart;
y_home = ystart;

if (regular_enemy)
	hp = 5;

attacking = false;
lerpinst[0] = -4;
con = 0;
contimer = 0;

if (anchor_x != -1) {
	xstart = anchor_x;
	ystart = anchor_y;
}

remx = 0;
remy = 0;
attacktimer = -1;
nextknife = 0;
knifecount = 6;
throwdir = 1;
hit = 0;
image_speed = 0.25;
gtime = 10;
windimmune = true;
evadecon = 0;
evadetimer = 0;
evadedirection = 0;
reteleport_timer = 50;
petal_color = 16776960;

flatten = function() {
	con = 1;
	contimer = 0;
	scr_lerpvar("image_yscale", image_yscale, image_yscale * 3, 12, -1, "out");
	scr_lerpvar("y", y, y + 49, 12, -1, "out");
	scr_var_delay("entity_gravity", 1, 20);
	vspeed = 0.2;
	entity_gravity = 0;
	physics = true;
	wallcollision = true;
};

get_hurt = function(arg0) {
	if (con != 0)
		exit;

	exit;

	with (arg0) {
		if (!hit_check(other.id))
			exit;
	}

	hp--;
	hit = 1;
	cancel_stun();

	with (arg0)
		do_hbx_hit(-4, -1, 1.5 - ((0.5 * other.hp) / other.__max_hp));

	spawn_hit_petals(3, point_direction(arg0.x, arg0.y, x, y), 1);
	instance_destroy();
};
