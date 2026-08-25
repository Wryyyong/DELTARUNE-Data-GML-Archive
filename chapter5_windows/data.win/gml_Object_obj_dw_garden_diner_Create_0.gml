instance_create(x, y, obj_musicer_garden);
minplot = 254;
plot1 = 255;
exitseenplot = 280;
aquaencounterplot = 290;
turnofflayers("CUT");
turnofflayers("HAT");
turnofflayers("DEBUG");
turnofflayers("NPCs");

if (global.plot <= minplot)
	global.plot = minplot;

con = 0;
timer = 0;
init = 0;
cutscene = 0;

if (global.plot >= plot1)
	cutscene = -1;

resumetrackpos = 0;
grouptable = -4;

makesavepoint = function(arg0 = false) {
	var loc = findspriteinfo(spr_savepoint);

	with (instance_create(loc.x, loc.y, obj_savepoint)) {
		if (arg0) {
			image_alpha = 0;
			scr_lerpvar("image_alpha", 0, 1, 15);
		}
	}
};

if (cutscene != -1)
	grouptable = scr_marker_fromasset(findsprite(spr_dw_garden_diner_roundtable, "NPCs"), undefined, true);
else
	makesavepoint();

roomphase = 1;

if (global.plot >= exitseenplot && global.plot <= aquaencounterplot)
	roomphase = 2;

if (global.plot > aquaencounterplot)
	roomphase = 3;

npc_floradinn = -4;
npc_floradinn2 = -4;
npc_yellow = -4;
npc_netskie = -4;
flas = -4;
moveourparty = false;
fakestack = [];

if (roomphase == 1) {
	npc_yellow = scr_makenpc_fromasset(findsprite(spr_yellow_sit_left_shakehead, "NPCs"));
	npc_yellow.marker.sprite_index = spr_yellow_sit_left;
	npc_yellow.stool = scr_marker_fromasset(findsprite(spr_facade_diner_stool, "NPCs"));
	npc_yellow.stool.depth = npc_yellow.marker.depth + 1;

	with (npc_yellow) {
		endConvo = function() {
			k_d();
			global.interact = 0;
			myinteract = 0;
			marker.sprite_index = spr_yellow_sit_left;
		};
	}

	npc_floradinn = scr_makenpc_fromasset(findsprite(spr_enemy_floradin, "NPCs", #1FAEC1));
	npc_floradinn.marker.image_blend = c_white;
	npc_floradinn.marker.depth -= 250;
}

stackx = 0;
stacky = 0;
backupstackx = 0;
backupstacky = 0;
green = -4;
greennpc = -4;
rbeer = -4;
endwaitcustom = false;
menu = instance_create(0, 0, obj_garden_diner_menu);
register = scr_makenpc_fromasset(findsprite(spr_pxwhite, "NPCs", #424344));
register.marker.visible = false;
sodafountain = scr_makenpc_fromasset(findsprite(spr_facade_diner_soda, "NPCs"));
sodafountain.issolid = false;
sodafountain.marker.depth += 500;
twowallpies = scr_makenpc_fromasset(findsprite(spr_pxwhite, "NPCs", #1B8D44));
twowallpies.marker.visible = false;
fourwallpies = scr_makenpc_fromasset(findsprite(spr_pxwhite, "NPCs", #4D7389));
fourwallpies.marker.visible = false;
panrack = scr_makenpc_fromasset(findsprite(spr_pxwhite, "NPCs", #8A8C13));
panrack.marker.visible = false;
show_debug_message_concat("roomphase=", roomphase);
shop = 0;
shopinit = false;

with (scr_marker_fromasset(findsprite(spr_dw_garden_diner_tableshadow))) {
	image_blend = #3F0B4F;
	image_alpha = 0.8;
}

drawshine = false;
siner = 0;

if (cutscene == -1)
	drawshine = true;

howmanyvals = 2;
bitvals = 2;
bitflag = 1414;
var bitarray = scr_bitmask_to_array(global.flag[bitflag], howmanyvals, bitvals);
yellowtalk = bitarray[0];
registercheck = bitarray[1];

updateflags = function() {
	var _bitarray = [yellowtalk, registercheck];
	global.flag[bitflag] = scr_array_to_bitmask(_bitarray, howmanyvals);
	show_debug_message_concat("flag updated: ", global.flag[bitflag], " | ", _bitarray);
	var bitarray = scr_bitmask_to_array(global.flag[bitflag], howmanyvals, bitvals);
	show_debug_message_concat(bitarray);
};

with (npc_yellow)
	talked = other.yellowtalk;

makegreen = function() {
	if (!instance_exists(greennpc)) {
		greennpc = scr_makenpc_fromasset(findsprite(spr_enemy_green_walk, "CUTSCENE1", #FFFF87));
		greennpc.issolid = false;
		greennpc.marker.image_blend = c_white;
		greennpc.marker.image_index = 0;
		greennpc.image_yscale = 7;
		greennpc.canwave = true;
	}
};

if (roomphase == 2) {
	npc_floradinn2 = scr_makenpc_fromasset(findsprite(spr_enemy_floradin, "NPCs", #FFB2B2));
	npc_floradinn2.issolid = false;
	npc_floradinn2.marker.image_blend = c_white;
	var blok = findspriteinfo(spr_block_sized_pattern, "DEBUG_ASSETS");

	with (instance_create(blok.x, blok.y, obj_solidblocksized))
		scr_sizeexact(blok.sprite_width, blok.sprite_height);
}

makepetals = function() {
	var loc = findsprite(spr_dw_garden_diner_petalguide);
	scr_marker_fromasset(loc, layer_get_depth("Tiles_3") - 100);
};

facadedoor = scr_marker_fromasset(findsprite(spr_facade_diner_wall_2, "NPCs"));
facadedoor.image_speed = 0;
facadedoor.image_index = 0;
facadedoor.depth = layer_get_depth("BrickWall") - 1;

if (roomphase >= 2) {
	facadedoor.image_index = 1;

	with (twowallpies)
		x = room_width * 4;

	makepetals();
}
