enum UnknownEnum {
	Value_m1 = -1
}

lifetime = -1;
damage = 1;
knockback = false;
event_inherited();
paused = 0;
paused_dir = direction;
paused_spd = speed;
paused_spr = sprite_index;
paused_img = image_index;
paused_imgspd = image_speed;
paused_grav = gravity;
movement_type = 0;
t = 0;
image_xscale = 1;
image_yscale = 1;
hitstop = 0;
lerpinst[0] = -4;
align_to_direction = false;
align_to_direction_offset = 0;
neutralized = 0;
neutralize_effect = true;
step_func = -4;
turn_timer = -1;
turn_amount = 0;
turn_duration = 30;
timer_multiplier = 1;
startdirection = direction;
scr_plat_set_group(UnknownEnum.Value_m1);

create_trajectory_preview = function() {
	trajectory_preview = instance_create(x, y, obj_plat_bullet_path_preview);
	trajectory_preview.neutralizable = 0;

	with (trajectory_preview) {
		premult_speed = other.speed;
		speed = other.speed;
		direction = other.direction;
		turn_timer = other.turn_timer;
		turn_amount = other.turn_amount;
		turn_duration = other.turn_duration;
		timer_multiplier = 4;
		lifetime = other.lifetime;
		damage = 0;
		trail = true;
		sprite_index = spr_enemy_blue_flower_reticle;
		depth = other.depth + 10;
		image_speed = 0;
		image_blend = c_blue;
	}
};

custom_paused = 0;
on_pause = scr_pause_plat_bullet;
on_unpause = scr_unpause_plat_bullet;
