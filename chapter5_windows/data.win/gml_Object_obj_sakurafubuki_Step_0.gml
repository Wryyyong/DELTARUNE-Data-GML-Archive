var _cx = camerax();
var _cy = cameray();
var _mcx = obj_mainchara.x;
var _random = random(spread_range);

if (stage == 0) {
	if (_mcx > 320)
		stage = 1;

	if (global.flag[1410] != 0 || !instance_exists(obj_dw_garden_floradinnencounter))
		stage = 4;
}

if (stage == 1) {
	tick++;

	if (tick >= stage1_tickrate) {
		tick = 0;

		if (stage1_tickrate > 1)
			stage1_tickrate -= 1.4;
		else if (alarm[0] == -1)
			alarm[0] = 45;

		drop_petal(((_cx + 640) - (spread_range * 0.5)) + _random, (_cy - (spread_range * 0.5)) + _random, false, -2);
	}
}

if (stage == 2) {
	stage2_overwhelm = min(1, stage2_overwhelm + 0.016666666666666666);

	repeat (2) {
		_random = random(spread_range);
		drop_petal(((_cx + 640) - (spread_range * 0.5)) + _random, (_cy - (spread_range * 0.5)) + _random, random(1) < stage2_overwhelm, -2, undefined, random(1) < 0.1);
	}

	if (pink_alpha > 2)
		stage = 3;
}

if (stage2_overwhelm >= 1)
	pink_alpha += 0.022222222222222223;

if (stage == 3) {
	with (obj_marker) {
		if (sprite_index == spr_blocktree_block)
			instance_destroy();
	}

	var krmarker = scr_heromarker("kr", "return");
	var krmarker2 = scr_heromarker("kr", "prereturn");
	var diffx = krmarker[0] - obj_mainchara.x;
	var diffy = krmarker[1] - krmarker2[1];
	scr_caterpillar_interpolate("all");

	with (obj_grassanim_new)
		instance_destroy();

	instance_create_depth(0, 0, 0, obj_grassanim_new, {
		layername: "TILES_GRASS_PINK"
	});
	stage = 4;
	global.flag[1410] = 1;
}

if (stage == 4) {
	tick++;

	if (tick >= 4) {
		tick = 0;

		if (stage1_tickrate < 20)
			stage1_tickrate += 0.4;

		drop_petal(((_cx + 640) - (spread_range * 0.5)) + _random, (_cy - (spread_range * 0.5)) + _random, true, -2);
	}
}

if (view_visible[1] && pink_alpha > 2) {
	view_visible[1] = false;
	show_debug_message_concat("view 1 made invisible");
}
