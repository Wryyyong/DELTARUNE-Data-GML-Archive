layer_set_visible("DEBUG_ASSETS", 0);
con = 0;
timer = 0;
init = 0;
cutscenecon = 0;
room_changed = false;
green_layer = layer_get_id("Tiles_Grass_green");
green_layer_wall = layer_get_id("Tiles_Wall_green");
layer_set_visible("NPCs", 0);
lastcon = con;
dark = instance_create(0, 0, obj_marker);

with (dark) {
	sprite_index = spr_pxwhite;
	image_xscale = room_width;
	image_yscale = room_height;
	image_blend = c_black;
	image_alpha = 0;
	depth = 30000;
}

con = 0;
timer = 0;
init = 0;
fakestack = [];
foxcon = 0;
foxtimer = 0;
player_movement_history = [];
player_speedx_average = 0;
player_speedy_average = 0;
stackx = 0;
stacky = 0;
backupstackx = 0;
backupstacky = 0;
green = -4;
rbeer = -4;
endwaitcustom = false;
mushnpc = -4;
shroomstack = [];
backupstack = [];
stackmaxsize = 50;
congaline = [];
addshroom = scr_shroomstack_addshroom;
fox_queue = [];
shroomtalked = 0;
npc_treasurebox = -4;

pick_up_big_shroom = function(arg0) {
	var targ = -4;

	with (obj_dw_garden_shroomstack) {
		if (mytarget == "kris")
			targ = id;
	}

	if (!i_ex(targ))
		targ = instance_create(x, y, obj_dw_garden_shroomstack);

	with (mushnpc) {
		visible = 0;
		marker.visible = 0;
	}

	targ.sizemax = 4;
	array_push(targ.stack, 955);
	array_push(targ.xdist, 0);
	array_push(targ.ydist, 0);
	array_push(targ.size, 0.1);
	snd_stop(snd_chomp);
	snd_play_pitch(snd_chomp, min(1.4 + (0.05 * array_length(targ.stack)), 2.7));
};
