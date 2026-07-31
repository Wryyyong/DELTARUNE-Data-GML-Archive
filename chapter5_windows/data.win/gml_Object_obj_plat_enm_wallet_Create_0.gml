event_inherited();
scr_platswap_init(self, true);
physics = 0;
entity_gravity = 0;
rideable = 0;
can_ride_entities = 0;
image_xscale = 2;
image_yscale = 2;
set_bbox_relative();
image_speed = 0;
hit = 0;
bullets = 0;
hp = 9999;
hits = 0;
con = 0;
timer = 0;
rotation_speed = choose(-3, 3);
windimmune = true;
su_act.blocked = true;
petal_color = 16711935;

get_hurt = function(arg0) {
	if (paused || custom_paused)
		exit;

	if (hit > 0)
		exit;

	hit = 10;

	with (arg0) {
		if (!hit_check(other.id))
			exit;
	}

	with (arg0)
		do_hbx_hit(-4, -1, 1.5 - ((0.5 * other.hp) / other.__max_hp));

	spawn_hit_petals(3, point_direction(arg0.x, arg0.y, x, y), 1);
	con = 1;
	timer = 0;
	gravity = 0;
	gravity_direction = 270;
	vspeed = -12 + obj_plat_player.vspeed;
	hspeed = random_range(3, 6) * -sign(obj_plat_player.x - x);
	rotation_speed = random_range(55, 75) * sign(hspeed);
	scr_plat_vfx(3359);
	hits++;

	with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
		sprite_index = spr_hit_vfx;
		image_speed = 1;
	}

	with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
		sprite_index = spr_smokepuff;
		image_speed = 2;
	}

	if (hits == 2) {
		scr_plat_makecoins(x, y, -20, 90, 45, 8, 4);

		with (instance_create_depth(x, y, depth, obj_flowerdie))
			speed = 5;

		instance_destroy();
	}
};
