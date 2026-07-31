image_speed = 0;
event_inherited();
con = 0;
xstart = x;
ystart = y;
drawoffscreen = 0;
facing = 0;
dodraw = 1;
specialspritecase = 0;
drawsiner = 0;
shake = 0;
chain_y = ystart;
chain_sway_timer = 0;
myinteract = 0;
timer = 0;
init = 0;
draw_height = 56;
draw_width = 56;

if (index == 0) {
	draw_height = 150;
	draw_width = 16;
	sprite_index = spr_fcastle_foyer_scissor_by;
}

shadowcast = -4;
interactzone = -4;
leafsprites = [8428, 5273, 3462];
x_history = [];
y_history = [];

catch_up_surface_mask = function(arg0) {
	if (con == 2) {
		var len = array_length(x_history);
		surface_set_target(arg0);
		var pos = obj_dw_fcastle_foyer.surface_position_marker;

		for (var i = 0; i < len; i++)
			draw_sprite_ext(spr_pxwhite, 0, x_history[i] - (0.5 * draw_width) - (pos.x / 2), y_history[i] - (0.5 * draw_height) - (pos.y / 2), draw_width, draw_height, 0, c_white, 1);

		surface_reset_target();
	}
};

draw_surface_mask = function() {
	var surf = obj_dw_fcastle_foyer.draw_surface_mask;

	if (!surface_exists(surf)) {
		obj_dw_fcastle_foyer.draw_surface_mask = surface_create(240, 140);
		surf = obj_dw_fcastle_foyer.draw_surface_mask;
		catch_up_surface_mask(surf);
	}

	surface_set_target(surf);
	var lena = array_length(x_history);
	var lenb = array_length(y_history);
	var xx = floor(x / 2);
	var yy = floor(y / 2);

	if ((lena == 0 && lenb == 0) || (xx != x_history[lena - 1] || yy != y_history[lenb - 1])) {
		array_push(x_history, xx);
		array_push(y_history, yy);
	}

	var pos = obj_dw_fcastle_foyer.surface_position_marker;
	draw_sprite_ext(spr_pxwhite, 0, xx - 10 - (pos.x / 2), yy - (0.5 * draw_height) - (pos.y / 2), 20, draw_height, 0, c_white, 1);
	surface_reset_target();
};

spawn_leafs = function(arg0, arg1, arg2) {
	for (i = 0; i < arg2; i += 1) {
		var marker = instance_create(arg0 + random_range(-8, 8), arg1 + random_range(-8, 8), obj_marker);

		with (marker) {
			sprite_index = other.leafsprites[floor(random_range(0, array_length(other.leafsprites) - 0.01))];
			vspeed = random_range(-12, 2);
			hspeed = random_range(-6, 6);
			scr_lerpvar("vspeed", vspeed, vspeed * 0.2, 30, 1, "out");
			image_speed = random_range(0.2, 0.35);
			depth = 0;
			scr_doom(self, 45);
			scr_lerpvar("image_alpha", 1, 0, 45);
		}
	}
};

spawn_flower_destroy_effect = function(arg0, arg1, arg2) {
	var count = 8;
	var ang = random(33);

	for (var i = 0; i < count; i++) {
		with (scr_marker_ext(arg0, arg1, spr_dw_garden_cuttableflowerpetals)) {
			image_blend = arg2;
			var life = 14;
			speed = 8;
			direction = ((i / count) * 360) + ang;
			friction = 1;
			scr_doom(id, life);
			image_speed = 0;
			scr_size(2, 2);
			image_index = random(4);
			vspeed *= 0.95;
			scr_lerpvar("image_alpha", 4, 0, life);
		}
	}
};

has_new_flowers = function() {
	var ok = function(arg0) {
		if (arg0 == 1810)
			return true;

		if (arg0 == 1812 && global.flag[1812] && global.flag[672] == -1)
			return -2;

		if (arg0 == 1811 && global.flag[1811] && (global.flag[672] == -1 || global.flag[673] == -1 || global.flag[1906] == -1))
			return -2;

		if (arg0 == 1814 && global.flag[1814] && global.flag[675] == -1)
			return -2;

		if (arg0 == 1813 && global.flag[1813] && global.flag[677] == -1)
			return -2;

		if (arg0 == 1815 && global.flag[1815] && (global.flag[672] == -1 || global.flag[676] == -1))
			return -2;

		if (global.flag[arg0] == 1)
			return 1;
		else
			return -1;
	};

	var previousresult = [];

	for (var i = 0; i < 7; i++)
		array_push(previousresult, scr_flag_get_ext(1856, i, 2));

	var flowerlegend = [1811, 1812, 1813, 1810, 1814, 1815, 1816];
	var currentresult = [];

	for (var i = 0; i < array_length(flowerlegend); i++) {
		var check = ok(flowerlegend[i]);

		if (check == 1)
			array_push(currentresult, 1);
		else
			array_push(currentresult, 0);
	}

	for (var i = 0; i < array_length(currentresult); i++) {
		if (previousresult[i] != currentresult[i]) {
			if (currentresult[i] == 1)
				return true;
		}
	}
};
