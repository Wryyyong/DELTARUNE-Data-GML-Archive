layer_set_visible("DEBUG_ASSETS", 0);
con = 0;
timer = 0;
init = 0;
book_con = 0;
book_timer = 0;
ambient_book_con = 0;
ambient_book_timer = 0;
made_tempsave = 0;

if (instance_exists(obj_mainchara) && obj_mainchara.x > (0.5 * room_width)) {
	global.start_in_platmode = 1;

	with (obj_torigate) {
		if (x > (0.5 * room_width))
			instance_destroy();
	}

	global.hp[global.char[0]] = max(global.hp[global.char[0]], ceil(global.maxhp[global.char[0]] * 0.5));
}

npc_leafling = scr_plat_makeactor_fromasset(findspriteinfo(spr_leafling_spin, undefined, c_red));

with (npc_leafling) {
	entity_gravity = 0;
	image_blend = c_white;
	depth = 1000000;
	image_xscale = -2;
	con = 0;
	timer = 0;
	spintimer = 0;
	bubble = -4;
	petalstorm = instance_create(x, y, obj_leaf_storm_generator);
	petalstorm.active = true;
	petalstorm.style = 2;
	petalstorm.lifetime = 6;
	petalstorm.rate = 3;
}

layer_set_visible("NPCs", 0);
scr_setup_wind(-1, 0);
