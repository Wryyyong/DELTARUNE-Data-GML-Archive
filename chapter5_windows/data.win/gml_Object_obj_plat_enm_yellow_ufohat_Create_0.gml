event_inherited();
throwsign = 1;
knives = 0;
hp = 13;
aim = 0;
aim_error = 0;
x_home = xstart;
y_home = ystart;
coindrops = 25;
damage_multiplier = 1;
ring_scale = 3;
bullet_speed = 4;
bullet_index = 0;
attacking = false;
last_bullet = -4;
targx = 0;
con = 0;
contimer = 0;
help_bullet_lines = true;
remx = 0;
remy = 0;
hit = 0;
image_speed = 0.25;
gtime = 10;
windimmune = true;
evadecon = 0;
evadetimer = 0;
evadedirection = 0;
petal_color = 65535;
bouncestring = -4;
effecttimer = 0;
auraalph = 1;
u_alpha = shader_get_uniform(shd_chromatic_reflection, "iAlpha");
u_patternangle = shader_get_uniform(shd_chromatic_reflection, "iPatternAngle");
u_patterncount = shader_get_uniform(shd_chromatic_reflection, "iPatternCount");
u_holoangle = shader_get_uniform(shd_chromatic_reflection, "iHoloAngle");
u_time = shader_get_uniform(shd_chromatic_reflection, "iTime");

get_hurt = function(arg0) {
	if (paused || custom_paused)
		exit;

	with (arg0) {
		if (!hit_check(other.id))
			exit;
	}

	hp -= damage_multiplier;
	hit = 1;

	with (arg0)
		do_hbx_hit(-4, -1, 1.5 - ((0.5 * other.hp) / other.__max_hp));

	spawn_hit_petals(3, point_direction(arg0.x, arg0.y, x, y), 1);

	if (hp <= 0) {
		instance_destroy();
	} else {
		flash_hurt(255);

		with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
			sprite_index = spr_hit_vfx;
			image_speed = 1;
		}

		with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
			sprite_index = spr_smokepuff;
			image_speed = 2;
		}

		if (hp <= 0)
			instance_destroy();
	}
};

pattern = 0;
bullet_surface_left = -4;
bullet_surface_right = -4;
