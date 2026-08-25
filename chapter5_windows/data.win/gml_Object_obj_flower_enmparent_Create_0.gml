enum UnknownEnum {
	Value_5 = 5
}

initialized = false;

if (!appear_condition) {
	__checklist = -4;
	instance_destroy();
}

initialized = true;
use_image_speed = true;
__vars = variable_instance_get_names(id);

if (!variable_instance_exists(id, "plat_name"))
	plat_name = stringsetloc("Stunbuster", "obj_flower_enmparent_slash_Create_0_gml_6_0");

if (!variable_instance_exists(id, "plat_desc"))
	plat_desc = stringsetloc("This should stop it for a sec.", "obj_flower_enmparent_slash_Create_0_gml_9_0");

event_inherited();
deathflowercount = 6;
physics = 0;
entity_gravity = 0;
hit = 0;
extflag = "";
can_attack = false;
update_depth = true;
__spawner = -4;
is_stunned = false;
stun_timer = 0;
stun_duration = 90;
su_act_blocked_pre_stun = false;

cancel_stun = function() {
	if (is_stunned) {
		is_stunned = false;
		su_act.blocked = su_act_blocked_pre_stun;
	}
};

stun = function() {
	is_stunned = true;
	stun_timer = 0;
	su_act_blocked_pre_stun = su_act.blocked;
};

on_stun_recover = function() {
};

h_knockback = 4;
v_knockback = 4;
hp = 1;
shake = 0;
hurtflash = -4;
shakeremx = 0;
shakeremy = 0;
draw_offset_x = 0;
draw_offset_y = 0;

if (!variable_instance_exists(id, "_hp_init")) {
	_hp_init = false;
	__max_hp = 1;
}

flash_hurt = function(arg0 = 255) {
	with (hurtflash)
		instance_destroy();

	hurtflash = scr_oflash();
	hurtflash.flashcolor = arg0;
};

rude_buster_damage = 5;
protected = false;
parallax_depth = 0;
hit_other = -4;
knocked_back = false;
knockback_after_every_hit = false;
knockback_on_death = true;
deathmarker_lifetime = 8;
deathmarker_spin = 0;
wave_manager = -4;
group_id = 0;

sublast = function() {
	scr_plat_susie_attack_fast(self);
};

su_act = scr_configure_platmode_act(sublast, "su", plat_name, plat_desc);
scr_plat_set_depth_offset(20);
scr_plat_set_group(UnknownEnum.Value_5, true);
__grayscalefade = shader_get_uniform(shd_grayscale_fade, "fade");

if (enemy_wave != "")
	activate = false;

coindrops = 1;

spawn_death_coins = function() {
	if (coindrops == 0)
		exit;

	scr_plat_makecoins(x, y, -coindrops, 90, 90, 8, 4, depth);
	coindrops = 0;
};

petal_color = 16777215;
size = 2;

spawn_hit_petals = function(arg0, arg1, arg2) {
	var blend = get_tint_blend();

	with (instance_create_depth(x, y, depth + 1, obj_custom_particle_system)) {
		auto_cleanup = true;
		default_particle_data.sprite_index = spr_falling_petal;
		default_particle_data.image_blend = blend;
		default_particle_data.gravity = 0.4;
		default_particle_data.friction = 0.1;

		repeat (arg0) {
			var _len = 8 + (random_range(3, 8) * arg2);
			var _dir = arg1 + random_range(-15, 15);
			emit({
				gravity: 0.4,
				friction: 0.1,
				fadeout_speed: 1 / random_range(30, 60),
				image_index: random_range(0, 10),
				image_speed: random_range(0.2, 0.3),
				hspeed: lengthdir_x(_len, _dir),
				vspeed: lengthdir_y(_len, _dir)
			}, true);
		}
	}
};

get_tint_blend = function() {
	return merge_color(petal_color, c_gray, clamp01(1 - (hp / __max_hp)));
};

get_hurt = function(arg0) {
	if (paused || custom_paused)
		exit;

	if (parallax_depth != 0)
		exit;

	with (arg0) {
		if (!hit_check(other.id))
			exit;

		if (instance_exists(owner) && owner.id == other.id)
			exit;
	}

	if (hit <= 0 && arg0.is_player_hbx) {
		hit = 3;
		scr_make_ripple(x, y, 8, 16777215, 50, 15, 20, depth - 1, undefined, undefined, undefined, 0, undefined, undefined, 2, false);

		with (arg0)
			do_hbx_hit(-4, -1, 1.5 - ((0.5 * other.hp) / other.__max_hp));

		hp--;
		spawn_hit_petals(3, point_direction(arg0.x, arg0.y, x, y), 1);

		if (hp <= 0) {
			audio_stop_sound(snd_enemy_defeat_quick);
			snd_play(snd_enemy_defeat_quick);
			shake = 16;
			h_knockback = arg0.image_xscale * 5.5;
			v_knockback = -10;
			hspeed = 0;
			vspeed = 0;
			alarm[2] = 8;
			alarm[3] = 4;
		} else if (knockback_after_every_hit) {
			shake = 12;
			knocked_back = 1;
			h_knockback = arg0.image_xscale * 4.5;
			v_knockback = -5;
			hspeed = 0;
			vspeed = 0;
			alarm[2] = 8;

			with (instance_create_depth(x, y, depth, obj_plat_vfx)) {
				sprite_index = spr_hit_vfx;
				image_speed = 1;
			}
		}
	}
};
