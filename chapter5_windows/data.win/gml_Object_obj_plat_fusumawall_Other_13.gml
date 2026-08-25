if (con != 0)
	exit;

if (destroyed)
	exit;

if (!can_hit)
	exit;

if (parallax > 0.1)
	exit;

con = 1;
var li = ds_list_create();
instance_place_list(x, y, 708, li, false);

if (ds_list_size(li) > 0) {
	var i = ds_list_size(li) - 1;

	while (i >= 0) {
		if (ds_list_find_value(li, i).extflag == "shadowplatform")
			instance_destroy(ds_list_find_value(li, i));

		i--;
	}
}

ds_list_destroy(li);
scr_delay_var("mask_index", 5045, 2);
var cx = bbox_left + (0.5 * (bbox_right - bbox_left));
var cy = bbox_top + (0.5 * (bbox_bottom - bbox_top));

with (instance_create(cx, cy, obj_animation)) {
	sprite_index = spr_attack_cut1;
	image_speed = 0.5;
	scr_darksize();
}

snd_stop(snd_swing);
snd_play(snd_paperbreak);
var num = 4;

if (reduced_effects)
	num = 1;

var paperscraps_particle_system = instance_create(0, 0, obj_custom_particle_system);
paperscraps_particle_system.auto_cleanup = true;
paperscraps_particle_system.depth = depth - 3;
paperscraps_particle_system.default_particle_data.image_alpha = 4;
paperscraps_particle_system.default_particle_data.image_xscale = 1;
paperscraps_particle_system.default_particle_data.image_yscale = 1;

paperscraps_particle_system.particle_step_func = function(arg0) {
	arg0.hspeed = arg0.hspeed * 0.92;

	if (abs(arg0.hspeed) < 6)
		arg0.vspeed = min(arg0.vspeed + 0.2, 2);
};

var paperscraps_particle_struct = {
	sprite_index: spr_pxwhite,
	image_speed: 0,
	hspeed: 0,
	vspeed: 0,
	lifetime: 0,
	fadeout_speed: 0
};

for (var i = 0; i < (num * image_xscale * image_yscale * 0.1); i++) {
	var xx = x;
	var yy = y;
	var lr = random_range(bbox_left, bbox_right);
	var tb = random_range(bbox_top, bbox_bottom);
	paperscraps_particle_system.x = lr;
	paperscraps_particle_system.y = tb;
	var dir = point_direction(cx, cy, paperscraps_particle_system.x, paperscraps_particle_system.y);
	var len = random_range(6, 16);
	var life = random_range(60 - (30 * reduced_effects), 90 - (40 * reduced_effects));
	paperscraps_particle_struct.hspeed = lengthdir_x(len, dir);
	paperscraps_particle_struct.vspeed = lengthdir_y(len, dir);
	paperscraps_particle_struct.image_speed = random_range(0.2, 0.25);
	paperscraps_particle_struct.fadeout_speed = 4 / life;
	paperscraps_particle_struct.lifetime = life;
	paperscraps_particle_struct.sprite_index = choose(spr_plat_paperscraps_1, spr_plat_paperscraps_2, spr_plat_paperscraps_3, spr_plat_paperscraps_4, spr_plat_paperscraps_5);
	paperscraps_particle_system.emit(paperscraps_particle_struct);
}

destroyed = true;

with (block)
	instance_destroy();
