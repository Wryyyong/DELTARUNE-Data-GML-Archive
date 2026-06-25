leaves = [];
no_leafling = global.flag[1473] == 1;
is_weak_leafling = global.flag[1473] == 2 || global.flag[1473] == 3;
weak_leafling_petal = -4;
depth = 10000;
leafling_chase = true;
var _cx = camerax();
var _cy = cameray();
var _cw = camerawidth();
var _ch = cameraheight();
var i = _cx;

while (i < (_cx + _cw)) {
	var ii = _cy;

	while (ii < (_cy + _ch)) {
		var marker = instance_create(i + random_range(-40, 40), ii, obj_marker);
		marker.depth = 4400;
		marker.is_leafling = false;
		marker.idx = array_length(leaves);
		marker.con = 0;

		if (orange)
			marker.sprite_index = choose(spr_bush_leaf_orange, spr_bush_leaf2_orange, spr_bush_leaf3_orange);
		else
			marker.sprite_index = choose(spr_bush_leaf_pink, spr_bush_leaf2_pink, spr_bush_leaf3_pink);

		marker.image_speed = random_range(0.12, 0.23);

		with (marker)
			scr_darksize();

		marker.direction_offset = random_range(-5, 5);
		marker.direction = leaves_direction + marker.direction_offset;
		marker.speed = leaves_speed;
		marker.xoffset = 0;
		marker.yoffset = 0;
		scr_plat_make_pauseable(marker);
		array_push(leaves, marker);
		ii += random_range(80, 240);
	}

	i += random_range(80, 240);
}

con = 0;
leafling_petal = -4;
timer = 0;
init = false;
true_winddir = leaves_direction;
true_windspeed = 1;

turn_into_leaflings = function() {
	con = 99;
	scr_vfx_windboost(90);

	for (var i = 0; i < array_length(leaves); i++) {
		with (leaves[i]) {
			rand = random_range(-30, 30);
			timer = random_range(-30, 0);
			var r = random_range(12, 28);
			scr_lerpvar("y", y, y + (0.5 * sprite_height), r);
			target_scale = 0.2;
			direction = 90;
			scr_lerpvar("target_scale", 0.2, 2, r);
			speed = 0;
			hspeed = 0;
			vspeed = 0;
			image_speed *= 2;
			con = 99;
			sprite_index = spr_leafling_spin_spared;
			petalstorm = instance_create(x, y, obj_leaf_storm_generator);
			petalstorm.active = true;
			petalstorm.style = 1;
			petalstorm.lifetime = 10;
			petalstorm.rate = 4;
		}
	}
};

restore_normal_leaf = function(arg0) {
	arg0.sprite_index = choose(spr_bush_leaf_pink, spr_bush_leaf2_pink, spr_bush_leaf3_pink);
	arg0.image_speed = random_range(0.12, 0.23);
	arg0.image_xscale = 2;
	arg0.image_yscale = 2;
	arg0.visible = true;
	arg0.is_leafling = false;
	arg0.image_blend = c_white;
	weak_leafling_petal = -4;
};

make_weak_leafling = function(arg0) {
	arg0.sprite_index = spr_leafling_spin;
	weak_leafling_petal = arg0;
	arg0.drawoffscreen = 0;
	arg0.drawsiner = 0;
	arg0.dodraw = 1;
	arg0.con = 0;
	arg0.speedstoragex = 0;
	arg0.speedstoragey = 0;
	arg0.sprite_index = spr_leafling_spin;
	weak_leafling_petal = arg0;
};
