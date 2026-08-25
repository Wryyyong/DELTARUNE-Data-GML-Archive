event_inherited();
hp = 3;
t = 0;
image_speed = 0;
anim_cooldown = 0;
performs_culling_checks = true;
cull_buffer = 20;

if (!variable_instance_exists(id, "targetindex"))
	targetindex = 0;

if (!variable_instance_exists(id, "generated"))
	generated = false;

rude_buster_damage = 999;
coindrops = 5;
flowertarget = -4;
yellow_shoot = false;
shottimer = shotdelay_start;
inactive_time = 0;
knockback_on_death = false;
deathmarker_lifetime = 1;
rapid = 0;
rotation_timer = 0;
ai_timer = 0;
state = 0;
windimmune = true;
homing_delay = 40;
_speed = 0;
target_angle = image_angle;
target_angle_memory = target_angle;
volley_index = 0;
bullet_index = 0;
anchorx = xstart;
anchory = ystart;
targetx = anchorx;
targety = anchory;
leaves = -4;
init2 = false;
image_speed = 0;
path_to_leaves = path_add();
var last_seg = self;
init = false;
lerper = 0;
con = 0;
contimer = 0;
timer = 0;
go_mode = false;
max_speed = 0;

if (!variable_instance_exists(id, "catchup_lerp"))
	catchup_lerp = 0;

su_act.blocked = true;
is_yellow_hat_gun = false;
ral_hook = -4;

if (!is_flower_gun && !no_act) {
	ral_hook = instance_create(x, y, obj_ralsei_hook);
	ral_hook.owner = self;

	with (ral_hook) {
		hookscale = 0;
		sprite_index = other.sprite_index;
		depth = other.depth + 1;
		image_index = 2;
		image_speed = 0;
		menu_name = stringsetloc("Trigger", "obj_plat_enm_gun_slash_Create_0_gml_82_0");
		image_angle = other.image_angle;
		image_xscale = other.image_xscale;
		image_yscale = other.image_yscale;
		can_cut_down = true;
	}
}

shoot_bullet = function() {
	catchup_lerp = 0;
	var _len = 30;
	var _dir = image_angle;
	var _x = x + (lengthdir_x(_len, _dir) * sign(image_xscale));
	var _y = y + lengthdir_y(_len, _dir);

	if (instance_exists(obj_plat_player)) {
		var falloff = clamp01((point_distance(x, y, obj_plat_player.x, obj_plat_player.y) - 250) / 400);

		if (falloff < 0.9) {
			snd_stop(snd_gunshot_b);
			snd_play(snd_gunshot_b, 1 - falloff, 1.3);
		}
	}

	var bi = bullet_index;
	var type = volleys[volley_index][bullet_index];

	if (type > 0) {
		image_index = 1;
		anim_cooldown = 4;
	}

	var vol_len = array_length(volleys[volley_index]);

	if (bullet_index < (vol_len - 1)) {
		shottimer += rapiddelay;
		bullet_index++;
	} else {
		shottimer = shotdelay;
		bullet_index = 0;
		volley_index = (volley_index + 1) % array_length(volleys);
	}

	if (type > 0) {
		yellow_shoot = false;

		if (is_flower_gun) {
			var obj = 123;
			var bul = instance_create(_x, _y, obj);

			with (bul) {
				depth = other.depth + 1;
				image_xscale = 2;
				image_yscale = 2;
				direction = other.image_angle;
				speed = other.bullet_speed;
				image_angle = other.pusher_angle;
				strength = other.pusher_strength;
				move_mode = true;
				lifetime = other.bullet_lifetime;
			}
		} else {
			var obj = 38;

			if (type == 2)
				obj = 898;

			if (type == 3)
				obj = 696;

			if (type == 4)
				obj = 173;

			var bul = instance_create(_x, _y, obj);

			with (bul) {
				if (type == 3) {
					image_angle_offset = 0;
					direction = other.image_angle + image_angle_offset;
					image_angle = direction;
					anchor = other;
					stick = false;
					lifetime = 9;
					friendly = other.con == 2;
					mycolor = c_yellow;
					other.mycolor = mycolor;

					if (scr_onscreen_tolerance(other, 60))
						snd_play(snd_heavyswing);
				} else if (type == 4) {
					depth = 5100;
					lifetime = other.bullet_lifetime;
					direction = other.image_angle;
					speed = 8;
					image_angle = 90 - (90 * sign(other.image_xscale));
					image_xscale = 1;
					image_yscale = 2;
					scr_lerpvar("image_xscale", image_xscale, 2.5, 16, -1, "out");
					damage = 0;
					scr_delay_var("original_damage", 25, 5);
					image_speed = 0;
				} else {
					sprite_index = spr_bullet_red_bullet;
					depth = other.depth + 1;
					align_to_direction = object_index == obj_plat_bulletred;
					image_xscale = 2;
					image_yscale = 2;
					direction = other.image_angle;
					speed = 8;
					damage = 25;
					image_speed = 0.25;

					if (other.is_yellow_hat_gun) {
						sprite_index = spr_yellow_hat;
						speed = 16;
					}

					lifetime = other.bullet_lifetime + 1 + (other.rapiddelay * (vol_len - (bi + 1)));

					if (other.flowertarget != -4) {
						speed = point_distance(x, y, other.flowertarget.x, other.flowertarget.y) / 10;
						other.flowertarget.targeted = self;
						turn_duration = 0;
						turn_timer = 0;
						turn_amount = 0;
						damage = 0;
					} else if (other.aiming && !other.is_yellow_hat_gun) {
						turn_duration = 0;
						turn_timer = 0;
						turn_amount = 0;
						create_trajectory_preview();
					} else if (!other.is_yellow_hat_gun) {
						turn_duration = other.bullet_turn_speed;
						turn_timer = 1 + (other.rapiddelay * (vol_len - (bi + 1)));
						turn_amount = other.bullet_turn_amount;
						create_trajectory_preview();
					}
				}
			}
		}
	}
};

orig_get_hit = get_hurt;
petal_color = 65535;

get_hurt = function(arg0) {
	if (hp <= 0)
		exit;

	if (paused || custom_paused)
		exit;

	orig_get_hit(arg0);

	if (hp > 0) {
		flash_hurt(255);
	} else {
		with (ral_hook)
			image_alpha = 0;
	}

	if (con == 0) {
		shottimer = shotdelay;
		bullet_index = 0;
		volley_index = (volley_index + 1) % array_length(volleys);
		image_xscale = 2.5;
		image_yscale = 1.5;
	} else {
		shottimer = shotdelay;
		bullet_index = 0;
		volley_index = (volley_index + 1) % array_length(volleys);
		image_xscale = 2.5;
		image_yscale = 1.5;
	}
};

spawn_cakesmoke = function(arg0) {
	var xx = x + lengthdir_x(28, image_angle);
	var yy = y + lengthdir_y(28, image_angle);
	var amp = 1;

	repeat (arg0) {
		var dist = random_range(-10, 10);
		var xxx = xx + lengthdir_y(dist, image_angle);
		var yyy = yy + lengthdir_x(dist, image_angle);
		var smoke = instance_create(xxx, yyy, obj_marker);

		with (smoke) {
			depth = other.depth + 10;
			sprite_index = spr_cakesmoke;
			scr_darksize();
			direction = point_direction(other.x, other.y, x, y) + (random_range(-12, 12) * amp);
			speed = random_range(6, 12) * amp;
			friction = 0.3 + (0.2 * amp);
			gravity = -0.3;
			image_angle = random_range(0, 360);
			scr_lerpvar("image_alpha", 1, 0, random_range(30, 60));
			scr_doom(self, 60);
		}
	}
};
