var ps = pacespeed_start;
var pdr = pacedir;
var pds = pacedistance;
var tb = turnbehaviour;
event_inherited();
myencounter = 207;
__silhouette = 5450;
sprite_index = spr_terracotta_walk_down;
touchsprite = spr_terracotta_attack;
pacetype = 25;
pacespeed_start = ps;
pacespeed = pacespeed_start;

if (m_chasetype == 0) {
	chasetype = -2;
	radius = 20;
} else {
	chasetype = 3;
	radius = 0;
}

ignoresolid = 0;
offscreen_frozen = 0;
rsprite = spr_terracotta_walk_right;
usprite = spr_terracotta_walk_up;
lsprite = spr_terracotta_walk_left;
dsprite = spr_terracotta_walk_down;
pacedir = pdr;
pacedistance = pds;
turnbehaviour = tb;
specialspritecase = "4direction";
canAlertThroughWalls = 0;
lastdustframe = 0;
cancelwalk = 1;
contimer = 0;
falling = false;
