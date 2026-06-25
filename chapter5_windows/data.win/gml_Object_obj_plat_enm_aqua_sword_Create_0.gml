event_inherited();
throwsign = 1;
knives = 0;
hp = 6;
aim = 0;
aim_error = 0;
x_home = xstart;
y_home = ystart;
attacking = false;
con = 0;
contimer = 0;
knife_angle = 0;
aim_direction = 0;
knife_smear = false;
parried = false;
remx = 0;
remy = 0;
coindrops = 20;
attacktimer = -1;
nextknife = 0;
knifecount = 6;
throwdir = 1;
hit = 0;
image_speed = 0.25;
gtime = 10;
windimmune = true;
stunner = 2.5;
evadecon = 0;
evadetimer = 0;
evadedirection = 0;
priority = irandom(9);
standby = false;
petal_color = 16776960;
protective_bullet = instance_create(x, y, obj_plat_bulletyellow);

with (protective_bullet) {
	owner = other;
	damage = 0;
	parry = false;

	on_collide = function(arg0) {
		with (arg0.owner)
			hitstop = 12;

		if (instance_exists(owner)) {
			with (owner)
				try_clang();
		}
	};
}

hassword = true;

try_clang = function() {
	scr_debug_print("clang!");

	if (con == 1 && contact_damage > 0)
		parried = true;

	aim_direction = point_direction(x, y, obj_plat_player.x, obj_plat_player.y);

	if (parried) {
		with (obj_plat_enm_aqua_sword)
			hitstop += 12;
	} else {
		hitstop = 12;
	}

	knife_smear = true;
	knife_angle = aim_direction;
	con = 3;
	contimer = 0;
	flash_hurt(65535);
	depth = obj_plat_player.depth - 1;
};

get_hurt = function(arg0) {
	if (paused || custom_paused)
		exit;

	with (arg0) {
		if (!hit_check(other.id))
			exit;
	}

	hp--;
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

lose_sword = function() {
	if (!hassword)
		exit;

	hassword = false;
	var hbx = other;

	with (instance_create(x, y, obj_plat_friendly_bullet)) {
		scr_plat_make_pauseable(self);
		direction = point_direction(obj_plat_player.x, obj_plat_player.y, x, y);
		var _sign = sign(lengthdir_x(1, direction));
		sprite_index = spr_faqua_yellowknife_center;
		image_angle = other.knife_angle;
		speed = 16;
		scr_darksize();
		gravity = 1;
		creator = other.id;
		ignore_creator = true;
		hurt_delay = 5;
		friction = 0.5;
		plat_pause = true;
		depth = other.depth + 100;
		vspeed -= 14;
		image_xscale *= _sign;
		rotation = (other.parried ? -50 : -35) * _sign;
		image_index = other.parried ? 1 : 0;
		image_speed = 0;
		scr_doom(self, 60);
	}
};
