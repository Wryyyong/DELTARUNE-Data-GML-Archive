scr_musicer("flower_castle.ogg", 1);
con = 0;
timer = 0;
init = 0;
siner = 0;
phase = 0;
turnofflayers("ASSETS_REF");
turnofflayers("DEBUG");
turnofflayers("CUT");
plotphase0 = 0;
plotphase1 = 10;
plotphase1a = 25;
plotphase2 = 51;
plotphase2a = 52;

maketheseonesfade = function() {
	with (obj_doorAny) {
		if (y > 458)
			doorFadeMusic = 1;
	}
};

cutmusic = -4;
cutsnd = -4;
leftplot = 1454;
bluedoor = {
	npc: noone,
	asset: noone,
	open: false,

	makenpc: function() {
		var spr = findsprite(spr_fcastle_left_twodoors_bluedoor, "ASSETS_REF");
		npc = scr_makenpc_fromasset(spr);
		asset = npc.marker;
		asset.image_index = open;
		asset.depth += 10000;
	},

	makeasset: function() {
		var spr = findsprite(spr_fcastle_left_twodoors_bluedoor, "ASSETS_REF");
		asset = scr_marker_fromasset(spr, 0, 1);
		asset.image_index = open;
		asset.depth += 10000;
	}
};
yellowdoor = {
	npc: noone,
	asset: noone,
	open: false,

	makenpc: function() {
		var spr = findsprite(spr_fcastle_left_twodoors_yellowdoor, "ASSETS_REF");
		npc = scr_makenpc_fromasset(spr);
		asset = npc.marker;
		asset.image_index = open;
		asset.depth += 10000;
	},

	makeasset: function() {
		var spr = findsprite(spr_fcastle_left_twodoors_yellowdoor, "ASSETS_REF");
		asset = scr_marker_fromasset(spr, 0, 1);
		asset.image_index = open;
		asset.depth += 10000;
		doortop = scr_marker_ext(asset.x, asset.y, spr_fcastle_left_twodoors_yellowdoor_top, 2, 2, undefined, undefined, undefined, 10000);
	}
};
yellow = -4;
blue = -4;
trig = -4;
kris = -4;
susie = -4;
ralsei = -4;

if (global.flag[leftplot] >= plotphase1)
	phase = 1;

if (global.flag[leftplot] >= plotphase1a)
	phase = 1.1;

if (global.flag[leftplot] >= plotphase2)
	phase = 2;

if (global.flag[leftplot] >= plotphase2a)
	phase = 2.1;

scr_debug_print(phase);

makesave = function(arg0 = false) {
	var loc = findspriteinfo(spr_savepoint);

	with (instance_create(loc.x, loc.y, obj_savepoint)) {
		if (arg0)
			scr_lerpvar("image_alpha", 0, 1, 30);
	}
};

makesave(0);

switch (phase) {
	case 0:
		with (yellowdoor)
			makenpc();

		with (bluedoor)
			makenpc();

		break;

	case 1:
		with (yellowdoor)
			makeasset();

		with (bluedoor)
			makenpc();

		con = 10;
		break;

	case 1.1:
		with (yellowdoor) {
			open = true;
			makeasset();
		}

		with (bluedoor)
			makenpc();

		break;

	case 2:
		with (yellowdoor) {
			open = true;
			makeasset();
		}

		with (bluedoor)
			makeasset();

		con = 20;
		break;

	case 2.1:
		with (yellowdoor) {
			open = true;
			makeasset();
		}

		with (bluedoor) {
			open = true;
			makeasset();
		}

		break;
}

leftsign = scr_marker_fromasset(findsprite(spr_fcastle_left_twodoors_label_blue_en, "ASSETS_REF"), undefined, 1);
rightsign = scr_marker_fromasset(findsprite(spr_fcastle_left_twodoors_label_yellow_en, "ASSETS_REF"), undefined, 1);

if (global.lang == "ja") {
	leftsign.sprite_index = spr_fcastle_left_twodoors_label_blue_ja;
	rightsign.sprite_index = spr_fcastle_left_twodoors_label_yellow_ja;
}
