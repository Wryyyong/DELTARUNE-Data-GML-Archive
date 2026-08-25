layer_set_visible("DEBUG_ASSETS", 0);
scr_setup_wind(-1, 180);
con = 0;
timer = 0;
init = 0;
cutscenecon = 0;
susie_scene_con = 0;
room_changed = false;
room_flag = 1314;
FOX_STAIRS_FLAGBIT = 1;
FOX_FLEE_FLAGBIT = 2;
ledge_layer = layer_get_id("Front_Of_Climb");

if (global.plot >= 330)
	cutscenecon = -1;

if (global.plot >= 329)
	susie_scene_con = -1;

layer_set_visible("NPCs", 0);
lastcon = con;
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
stackmaxsize = 6;
congaline = [];
addshroom = scr_shroomstack_addshroom;
shroomtalked = 0;
npc_treasurebox = -4;
event_user(0);
global.flag[20] = 0;
lastflag20 = 0;
endcustom = false;

aquajumptoplace = function(arg0, arg1 = 0, arg2 = 8, arg3 = 1, arg4 = -12) {
	with (aqua_actor) {
		walk = 0;
		sprite_index = spr_aqua_spin;
		image_index = arg1;
		image_speed = 0;
		gravity = arg3;
		vspeed = arg4;
		var jumptime = scr_returnwait_gravity(id, y, arg0.y, gravity, vspeed);
		gravity = arg3 * 0.7;
		scr_delay_var("gravity", 0, jumptime - 1);
		scr_delay_var("vspeed", 0, jumptime - 1);
		scr_lerpvar("x", x, arg0.x, jumptime - 1);
		scr_lerpvar("image_index", arg1, arg2, jumptime);
		scr_delay_var("x", arg0.x, jumptime);
		scr_delay_var("y", arg0.y, jumptime);
		snd_play(snd_petal_recover, 0.7, 1);
		snd_play(snd_petal_recover, 0.7, 1.2);
		snd_play_delay(snd_wing, jumptime, 0.7, 1.4);

		with (obj_dw_cliff_netskieclimb)
			scr_delay_var("endcustom", 1, jumptime + 1);
	}
};

prevtrackpos = 0;
generate_scissors = -1;
scissor_speed = 0;
scissor_mode = 0;

on_fox_flee = function() {
	scr_flag_set_ext(room_flag, FOX_FLEE_FLAGBIT, 1);
};

make_stairs = function() {
	scr_flag_set_ext(room_flag, FOX_STAIRS_FLAGBIT, 1);
	var layid = layer_get_id("Tiles_Stairs");

	if (layer_exists(layid)) {
		layer_set_visible(layid, true);

		with (obj_solidblocksized_alt)
			instance_destroy();
	}
};
