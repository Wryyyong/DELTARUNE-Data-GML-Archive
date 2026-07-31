turnofflayers("CUT");
turnofflayers("HAT");
turnofflayers("DEBUG");
turnofflayers("NPCs");
con = 0;
timer = 0;
init = 0;
first_spikes_pressed = global.flag[1842];
fakestack = [];
foxcon = 0;
foxtimer = 0;
npc_tail = -4;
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
mushnpcs = [];
shroomstack = [];
backupstack = [];
stackmaxsize = 6;
obj_dw_garden_mushrooms.addshroom = scr_shroomstack_addshroom;
event_user(0);
global.flag[20] = 0;
shroomtalked = 0;
currentmsg = 0;
last_tail_message = 0;
cutscenecon = 0;
cutscene_master = noone;
puzzle_solved = global.flag[1362];
netskiecon = 0;

makearrayfromStack = function(arg0) {
	var arr = array_create(32, 0);

	with (arg0) {
		for (var i = 0; i < array_length(stack); i++) {
			if (stack[i] == 6853)
				arr[i] = 2;
			else if (stack[i] == 8116)
				arr[i] = 1;
		}
	}

	return arr;
};

stackfromarray = function(arg0, arg1) {
	for (var i = 0; i < array_length(arg0); i++) {
		if (arg0[i] != 0) {
			var thissprite = spr_facade_diner_stool;

			if (arg0[i] == 2)
				thissprite = spr_facade_diner_register;

			array_push(arg1.stack, thissprite);
			array_push(arg1.xdist, 0);
			array_push(arg1.ydist, 0);
			array_push(arg1.size, 1);
		}
	}
};

savestackbitmask = function(arg0) {
	var bitmask = 0;
	var size = array_length(arg0);

	for (var i = 0; i < size; i++)
		bitmask |= ((arg0[i] & 3) << (i * 2));

	return bitmask;
};

loadstackbitmask = function(arg0, arg1 = 32) {
	var arr = [];

	for (var i = 0; i < arg1; i++)
		arr[i] = (arg0 >> (i * 2)) & 3;

	return arr;
};

var _theatersprite = findspriteinfo(spr_cowboytheater, "DEBUG_ASSETS");
marker_theater = scr_dark_marker(_theatersprite.x, _theatersprite.y, spr_cowboytheater);
marker_curtain = scr_dark_marker_fancy(_theatersprite.x, _theatersprite.y, spr_cowboytheater_curtain);

with (marker_theater)
	scr_depth();

cutoffdraw = function() {
	gpu_set_blendenable(false);
	gpu_set_colorwriteenable(false, false, false, true);
	draw_set_alpha(0);
	draw_rectangle(bbox_left - 4, bbox_top - 4, bbox_right + 4, bbox_bottom + 4, false);
	draw_set_alpha(1);
	draw_rectangle(marker_theater.bbox_left + 30, marker_theater.bbox_top, marker_theater.bbox_right, marker_theater.bbox_top + 220, false);
	gpu_set_blendenable(true);
	gpu_set_colorwriteenable(true, true, true, true);
	gpu_set_blendmode_ext(bm_dest_alpha, bm_inv_dest_alpha);
	gpu_set_alphatestenable(true);
	draw_self();
	gpu_set_alphatestenable(false);
	gpu_set_blendmode(bm_normal);
};

marker_curtain.depth = marker_theater.depth + 5;
marker_curtain.marker_theater = marker_theater;
marker_curtain.draw_func = method(marker_curtain.id, cutoffdraw);
released_foxes = false;

water_floradinn = function() {
	with (npc_floradinn) {
		if (!watered) {
			watered = true;

			with (marker) {
				flowermarker = instance_create(mean(bbox_left, bbox_right) - 20, y - 12, obj_marker);

				with (flowermarker) {
					sprite_index = spr_ralsei_flower_only;
					scr_darksize();
					depth = other.depth - 1;
					image_speed = 0;
					scr_lerpvar("image_index", 0, 6, 12);
					snd_play(snd_harp_strum, 1, 1.1);
				}
			}
		}
	}
};
