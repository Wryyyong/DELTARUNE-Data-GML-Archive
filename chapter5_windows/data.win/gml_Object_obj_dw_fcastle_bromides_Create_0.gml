scr_musicer("dogroom.ogg");
con = 0;
timer = 0;
init = 0;
siner = 0;
roomphase = 0;
turnofflayers("NPC");
turnofflayers("DEBUG");
var loc0 = findsprite(spr_dw_fcastle_bromides_nerd_canvas, "NPCs", undefined, undefined);
var loc1 = findsprite(spr_dw_fcastle_bromides_nerd, "NPCs", undefined, undefined);
var loc2 = findsprite(spr_dw_fcastle_bromides_moa_canvas, "NPCs", undefined, undefined);
var loc3 = findsprite(spr_dw_fcastle_bromides_moa_lick, "NPCs", undefined, undefined);
var loc4 = findsprite(spr_dw_fcastle_bromides_yuka_canvas, "NPCs", undefined, undefined);
var loc5 = findsprite(spr_dw_fcastle_bromides_yuka_idle, "NPCs", undefined, undefined);
moa = scr_makenpc_fromasset(loc3);

with (moa) {
	markerstick = false;
	issolid = false;
	canvas = scr_marker_fromasset(loc2, marker.depth + 1);
	timer = 0;
	timetarg = random_range(30, 45);
	scr_sizeexact(132, 56);
	setxy(x - 20, y + 40);
}

nerd = scr_makenpc_fromasset(loc1);

with (nerd) {
	markerstick = false;
	issolid = false;
	canvas = scr_marker_fromasset(loc0, marker.depth + 1);
}

yuka = scr_makenpc_fromasset(loc5);

with (yuka) {
	markerstick = false;
	issolid = false;
	canvas = scr_marker_fromasset(loc4, marker.depth + 1);
	timer = 0;
	timetarg = random_range(30, 45);
	scr_sizeexact(120, 56);
	setxy(x, (y + 40) - 18);
}
