con = 0;
bcon = 0;
btime = 0;
timer = 0;
init = 0;
siner = 0;
cutscene = 0;
getpausesong = 0;
fakebouncingflowery = -4;
stayinteract = false;
minplot = 251;
plot1 = 252;
global.pre_hospital_room = 129;
global.pre_hospital_entrance = 2;

if (global.plot < minplot)
	global.plot = minplot;

turnofflayers("CUT");
turnofflayers("DEBUG");
turnofflayers("NPCs");
door = scr_marker_fromasset(findsprite(spr_dw_garden_enemyrush_topBG));

with (door) {
	scr_depth();
	depth += 50000;
	image_speed = 0;
	image_index = 0;
}

plaque = scr_makenpc_fromasset(findsprite(spr_dw_garden_enemyrush_plaque));

with (plaque) {
	marker.visible = false;
	scr_sizeexact(120, 54);
	setxy(x - 49, y + 6);
	markerstick = false;
	issolid = true;
	sparkle = -2;
	siner = 0;
}

if (global.plot >= plot1) {
	door.image_index = 1;

	with (plaque) {
		safe_delete(marker);
		instance_destroy();
	}
}

lcon = 0;
ltimer = 0;
rcon = 0;
rtimer = 0;
leftEnemy = -4;
rightEnemy = -4;
flowerycaterpillar = -4;
flowerybattle = -4;
rahatnpc = -4;
grumbleflower = -4;
grumble = -4;
hatcon = 0;
hattimer = 0;
endbattlecam = [];
instance_create(0, 0, obj_musicer_garden);

if (global.plot >= plot1)
	cutscene = 99999;

leftfl = -4;
rightfl = -4;
makenpc = false;

if (global.plot >= plot1)
	makenpc = 2;

kissedfloradinn = -4;
kissedfloradinn2 = -4;
kissingenthusiast = -4;
maketreasure = false;
treasure = -4;
lay = "CUT_AFTERBATTLE2";

if (global.plot >= 252)
	lay = "CUT_AFTERBATTLE2_RETURN";

if (global.plot >= 252 && global.plot < 280 && global.flag[1412] < 2)
	maketreasure = true;

if (global.plot == minplot) {
	var len = findspriteinfo(spr_enemy_floradin_spared, undefined, c_yellow);
	leftEnemy = instance_create(len.x, len.y, obj_chaseenemy);

	with (leftEnemy) {
		alerttype = -1;
		encounterflag = 1471;
		myencounter = 227;
		sprite_index = spr_enemy_floradin;
		touchsprite = sprite_index;
	}

	var ren = findspriteinfo(spr_enemy_floradin_spared, undefined, c_aqua);

	with (rightEnemy)
		instance_destroy();

	rightEnemy = instance_create(ren.x, ren.y, obj_chaseenemy);

	with (rightEnemy) {
		alerttype = -1;
		encounterflag = 1472;
		myencounter = 227;
		sprite_index = spr_enemy_floradin;
		touchsprite = sprite_index;
	}
}

if (global.plot >= 252) {
	var loc = findspriteinfo(spr_savepoint);
	instance_create(loc.x, loc.y, obj_savepoint);
}

water_left = function() {
	with (kissedfloradinn) {
		if (!watered) {
			watered = true;

			with (marker) {
				flowermarker = instance_create(x + (30 * image_xscale), y - 12, obj_marker);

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

water_right = function() {
	with (kissedfloradinn2) {
		if (!watered) {
			watered = true;

			with (marker) {
				flowermarker = instance_create(x + (10 * image_xscale), y - 12, obj_marker);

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
