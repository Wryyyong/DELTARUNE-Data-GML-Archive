event_inherited();
hp = 100;
dronesnd = -4;
hsvslider = 0;
physics = false;
entity_gravity = 0;
con = 6;
subcon = 0;
contimer = 0;
subcontimer = 0;
u_alpha = shader_get_uniform(shd_chromatic_reflection, "iAlpha");
u_patternangle = shader_get_uniform(shd_chromatic_reflection, "iPatternAngle");
u_patterncount = shader_get_uniform(shd_chromatic_reflection, "iPatternCount");
u_holoangle = shader_get_uniform(shd_chromatic_reflection, "iHoloAngle");
u_time = shader_get_uniform(shd_chromatic_reflection, "iTime");
ghost_offset_x = 0;
ghost_offset_y = 0;
press_ui = instance_create(0, 0, obj_marker_fancy);

with (press_ui) {
	depth = -10;

	draw_func = function() {
		with (obj_plat_finalflowery) {
			if (qte_alpha > 0) {
				var white_alpha = 1;
				border_color = 16711680;

				if (subcon >= 2) {
					if (subcon == 2)
						border_color = merge_color(c_blue, c_yellow, qte_alpha);
					else
						border_color = 255;

					qte_alpha -= 0.05;
					white_alpha = 0;
				}

				var xx = camerax() + 140;
				var yy = cameray() + obj_plat_player.y + 40;
				draw_sprite_ext(spr_pxwhite, 0, xx, yy, 360, 80, 0, c_black, ceil(qte_alpha));
				draw_set_color(border_color);
				draw_set_alpha(ceil(qte_alpha));

				if (pressbuffer > 0)
					draw_set_color(merge_color(border_color, c_white, pressbuffer / 5));

				d_rectangle(xx - 1, yy - 1, (xx + 360) - 2, (yy + 80) - 2, true);
				d_rectangle(xx, yy, (xx + 360) - 1, (yy + 80) - 1, true);
				draw_sprite_ext(spr_pressfront, 0, xx, yy, 2, 2, 0, c_white, ceil(qte_alpha));
				draw_sprite_ext(spr_pressfront_b, 0, xx, yy, 2, 2, 0, c_white, ceil(qte_alpha));
				draw_sprite_ext(spr_pressspot, 0, xx + 338, yy + 2, 2, 2, 0, c_white, ceil(qte_alpha));

				if (boltframe > 180) {
					boltalpha = 1 + ((boltframe - boltx) / 3);
				} else if (imagetimer == 0 && boltalive == 1) {
					var img = instance_create((xx + 160 + (2 * boltframe * boltspeed)) - (boltx * boltspeed * 2), yy + 2, obj_afterimage);

					with (img) {
						sprite_index = spr_attackspot;
						image_alpha = 0.4;
						depth = -11;
					}
				}

				if (boltalive == 1)
					draw_sprite_ext(spr_attackspot, 0, (xx + 160 + (2 * boltframe * boltspeed)) - (boltx * boltspeed * 2), yy + 2, 2, 2, 0, c_white, boltalpha * ceil(qte_alpha));

				if (qte_alpha < 1 && white_alpha > 0)
					draw_sprite_ext(spr_pxwhite, 0, xx, yy, 360, 80, 0, c_white, cos(ceil(qte_alpha)));

				draw_set_color(c_white);
				draw_set_alpha(1);
			}
		}
	};
}

only_jarona = true;

for (i = 0; i < 5; i += 1) {
	if (global.hp[i] < global.maxhp[i])
		global.hp[i] = global.maxhp[i];
}

chargesnd = -4;
sunset_index = 0;
sunset_cycle = [2, 3, 4, 5, 6];
thrash_slash_particle_system = instance_create_depth(0, 0, depth + 60, obj_custom_particle_system);
thrash_slash_particle_system.default_particle_data.sprite_index = spr_thrash_slash;
thrash_slash_particle_system.default_particle_data.image_speed = 0;
thrash_slash_particle_system.default_particle_data.image_alpha = 0.8;
thrash_slash_particle_system.default_particle_data.image_xscale = 0.65;
thrash_slash_particle_system.default_particle_data.image_yscale = 6;
thrash_slash_particle_system.default_particle_data.fadeout_speed = -0.05;
thrash_slash_particle_system.default_particle_data.lifetime = 6;

thrash_slash_particle_system.particle_step_func = function(arg0) {
	arg0.image_yscale -= 1;
};

thrash_slash_struct = {
	image_angle: 0
};
falling_petal_particle_system = instance_create_depth(0, 0, depth - 1, obj_custom_particle_system);
falling_petal_particle_system.default_particle_data.sprite_index = spr_falling_petal;
falling_petal_particle_system.default_particle_data.image_speed = 1;
falling_petal_particle_system.default_particle_data.image_alpha = 0.8;
falling_petal_particle_system.default_particle_data.fadeout_speed = -0.05;
falling_petal_particle_system.default_particle_data.lifetime = 180;

falling_petal_particle_system.particle_step_func = function(arg0) {
	arg0.image_speed -= 0.013333333333333334;
	arg0.hspeed += arg0.custom_data[0];
	arg0.vspeed += arg0.custom_data[1];
};

falling_petal_struct = {
	hspeed: 0,
	vspeed: 0,
	image_blend: c_white,
	custom_data: 0
};

repeat (2) {
	with (instance_create(x + random_range(20, 160), random_range(60, 360), obj_animation)) {
		sprite_index = choose(spr_omegaflowery_explosion_a, spr_omegaflowery_explosion_b, spr_omegaflowery_explosion_c);
		image_xscale = lerp(0.25, 1, (x - other.x) / 160);
		image_yscale = image_xscale;
		scr_delay_var("image_blend", make_color_hsv((irandom_range(1, 6) / 7) * 255, 255, 255), choose(2, 4));
		image_speed = 0.5;
	}
}

explosions_particle_system = instance_create_depth(0, 0, depth - 1, obj_custom_particle_system);
explosions_particle_system.default_particle_data.sprite_index = spr_falling_petal;
explosions_particle_system.default_particle_data.animation_mode = true;
explosions_particle_system.default_particle_data.image_speed = 0.5;

explosions_particle_system.particle_step_func = function(arg0) {
	var custom_data;
	arg0.custom_data--;

	if (arg0.custom_data == 1)
		arg0.image_blend = make_color_hsv((irandom_range(1, 6) / 7) * 255, 255, 255);
};

explosions_struct = {
	image_xscale: 2,
	image_yscale: 2,
	custom_data: 0,
	sprite_index: spr_nothing
};

make_bwoosh = function(arg0, arg1, arg2, arg3 = false) {
	scr_make_ripple(mean(bbox_left, bbox_right), mean(bbox_top, bbox_bottom), arg1, arg0, arg2, 0, 16, other.depth + 1, undefined, undefined, undefined, arg3 ? 7 : 0, undefined, 1, 2);
};

ghost_aqua_offset = 0;
ghost_seth_offset = 0;
ghost_green_offset = 0;
ghost_yellow_offset = 0;
ghost_blue_offset = 0;
ghost_orange_offset = 0;

draw_ghost = function(arg0, arg1, arg2, arg3, arg4, arg5, arg6) {
	if (subcon != 3)
		arg2 += choose(-1, 0, 1);

	var t = (current_time + arg4) * 0.035 * 2;
	draw_sprite_ext(arg1, image_index, arg2, arg3, 2, 2, 0, merge_color(arg4, c_black, 0.2), arg5);
	draw_sprite_ext(arg0, image_index, arg2, arg3, 2, 2, 0, merge_color(#EEEEEE, arg4, 0.5), arg5);
	shader_replace_simple_set_hook(18);
	shader_set_uniform_f(u_time, 0.033 * t, 0.333 + (0.333 * t), 0.666 + (0.333 * t));
	draw_set_blend_mode(bm_add);
	draw_sprite_ext(arg0, image_index, arg2, arg3, 2, 2, 0, c_white, arg5);
	draw_set_blend_mode(bm_normal);
	shader_replace_simple_reset_hook();
};

switch_subcon = function(arg0) {
	subcon = arg0;
	subcontimer = 0;
};

switch_con = function(arg0) {
	con = arg0;
	contimer = 0;
	subcon = 0;
	subcontimer = 0;
};

remx = 0;
remy = 0;
nextcon = 0;
is_final_jarona = false;
hit = 0;
image_speed = 0.25;
windimmune = true;
sinertimer = 0;
sineramp = 1;
predraw_x = 0;
predraw_y = 0;
bullet3d = [];
bullet3d_amp = 80;
bullet3d_angle_x = 0;
bullet3d_angle_y = 0;
bullet3d_angle_z = 0;
memory = 0;
zoomer = -4;
scr_plat_barrier_enable();

with (obj_plat_barrier) {
	leftlerp = 1;
	rightlerp = 1;
}

bullet_colors = [4235519, 65535, 65280, 16776960, 16711680, 16711935];

clear_bullets = function() {
	var i = array_length(bullet3d) - 1;

	while (i >= 0) {
		instance_destroy(bullet3d[i]);
		i--;
	}

	bullet3d = [];
};

spawn_3d_bullet = function(arg0) {
	with (instance_create(x, y, obj_plat_bulletred)) {
		blend = other.bullet_colors[arg0];
		variant = 3;
		image_blend = blend;
		scr_darksize();
		ampmult = 0;
		sprite_index = spr_omegaflowery_bullets;
		image_index = arg0;
		image_speed = 0;
		scr_lerpvar("ampmult", 0, 1, 12, -1, "out");
		phase = degtorad(array_length(other.bullet3d) * 60);
		phasetimer = other.subcontimer;
		con = 0;
		array_push(other.bullet3d, self);
	}
};

hurtflash = -4;
ronawait = 0;
waittime = 1;
attack_speed = 24;
jarona_repeat = 0;
jarona_repeat_target = 3;
dashbullet = -4;
_act = scr_configure_platmode_act(undefined, "su", "", "");
_act.blocked = 2;

flash_hurt = function(arg0 = 16777215) {
	hurtflash = scr_oflash();
	hurtflash.flashcolor = arg0;
};

last_hit_x = x;
last_hit_y = y;

do_hit_event = function() {
	last_hit_x = mean(x + 20, obj_plat_player.x + 10);
	last_hit_y = mean(y + 70, obj_plat_player.y + 10);
	thrash_slash_particle_system.x = last_hit_x;
	thrash_slash_particle_system.y = last_hit_y;
	thrash_slash_particle_system.depth = 5000;
	thrash_slash_struct.image_angle = choose(5 + random(25), -5 - random(25));
	thrash_slash_particle_system.emit(thrash_slash_struct);

	with (instance_create(last_hit_x, last_hit_y, obj_marker)) {
		sprite_index = spr_explosive_shockwave;
		image_speed = 0;
		image_angle = 0;
		image_alpha = 0.8;
		image_xscale = 2;
		image_yscale = 2;
		scr_lerpvar("image_xscale", 2, 0, 2);
		scr_lerpvar("image_yscale", 2, 0, 2);
		scr_doom(id, 2);
	}

	with (scr_afterimage()) {
		visible = false;

		with (obj_plat_camera)
			shake = 4;

		depth = other.depth - 1;
		sprite_index = spr_explosive_shockwave;
		image_index = 2;
		image_xscale = 2.5;
		image_yscale = 0.75;
		image_speed = 0;
		image_angle = choose(90, 270);
		x = mean(x + 20, obj_plat_player.x + 10);
		y = mean(y + 70, obj_plat_player.y + 10);
		image_alpha = 0.85;
		fadeSpeed = 0;
		daddy = other.id;
		scr_script_delayed(scr_lerpvar, 6, "image_alpha", 0.85, 0, 6);
		scr_script_delayed(scr_lerpvar, 6, "image_index", 2, 5, 6);
		scr_script_delayed(scr_lerpvar, 6, "image_xscale", 2.5, 6, 6);
		scr_script_delayed(scr_lerpvar, 6, "image_yscale", 0.75, 1.5, 6);
		scr_var_delayed("visible", true, 6);
	}

	with (scr_afterimage()) {
		visible = false;
		scr_shakescreen();
		depth = other.depth - 1;
		sprite_index = spr_explosive_shockwave;
		image_index = 2;
		image_xscale = 2.5;
		image_yscale = 0.75;
		image_speed = 0;
		image_angle = choose(90, 270);
		x = mean(x + 20, obj_plat_player.x + 10);
		y = mean(y + 70, obj_plat_player.y + 10);
		image_alpha = 0.85;
		fadeSpeed = 0;
		daddy = other.id;
		scr_script_delayed(scr_lerpvar, 6, "image_alpha", 0.85, 0, 12);
		scr_script_delayed(scr_lerpvar, 6, "image_index", 2, 5, 12);
		scr_script_delayed(scr_lerpvar, 6, "image_xscale", 2.5, 6, 12);
		scr_script_delayed(scr_lerpvar, 6, "image_yscale", 0.75, 1.5, 12);
		scr_var_delayed("hspeed", 12, 6);
		scr_var_delayed("visible", true, 6);
	}

	scr_script_delayed(function() {
		for (var a = 0; a < 6; a++) {
			with (instance_create(last_hit_x, last_hit_y, obj_marker)) {
				sprite_index = spr_whitepixel;

				if (irandom(2)) {
					image_yscale = 2;
					image_xscale = 2;
				} else {
					image_yscale = 4;
					image_xscale = 4;
				}

				direction = irandom(360);
				speed = 12 + random(12);
				hspeed *= 0.35;
				image_angle = direction;
				image_alpha = 0.85;
				x += (hspeed * 2);
				y += (vspeed * 2);
				hspeed += 6;
				my_time = 8 + irandom(16);

				if (image_xscale > 2)
					scr_lerpvar("image_xscale", image_xscale, 2, my_time - 2);

				scr_lerpvar("speed", speed, random(2), my_time - irandom(2), 2, "out");
				scr_lerpvar("image_alpha", 0.85, 0, my_time);
				scr_doom(id, my_time);
			}
		}
	}, 6);
};

final_jarona_offset = 0;
final_jarona_ghost_state = 0;
pressbuffer = 0;
boltspeed = 1;
qte_alpha = 0;
qte_prompt_state = 0;
boltalpha = 1;
boltx = 0;
boltframe = 1;
boltalive = 1;
imagetimer = 4;
heart_x = 0;
heart_y = 0;
bookcon = 0;
booktimer = 0;
flowerybubble = -4;
only_jarona = true;
