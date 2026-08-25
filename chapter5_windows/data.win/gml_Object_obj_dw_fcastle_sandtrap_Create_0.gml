scr_musicer("flower_castle.ogg", 1);
con = 0;
timer = 0;
init = 0;
binit = 0;
siner = 0;
phase = 0;
cowboy = -4;
pitch = 1;
targpitch = 1;
leftplot = 1454;
shiencounterflag = 1478;
turnofflayers("ASSETS_REF");
turnofflayers("DEBUG");
turnofflayers("CUT");
turnofflayers("NPCs");
layer_set_visible("TILES_BRIDGE", true);
layer_set_visible("TREES", false);
var tz = findsprite_layer("TREES");

for (var i = 0; i < array_length(tz); i++)
	scr_marker_fromasset(tz[i], undefined, 1);

removebridge = function() {
	layer_set_visible("TILES_BRIDGE", false);
	var loc = findspriteinfo(spr_40debug, "NPCs", #FFFF96, undefined);

	with (instance_create(loc.x, loc.y, obj_solidblock))
		scr_copy(loc);
};

plotphase0 = 25;
plotphase1 = 26;
plotphase1a = 27;
plotphase2 = 28;
plotphase2a = 30;
plotphase3 = 45;
plotphase3a = 51;
plotphase4 = 70;

if (global.flag[leftplot] >= plotphase1)
	phase = 1;

if (global.flag[leftplot] >= plotphase1a)
	phase = 1.1;

if (global.flag[leftplot] >= plotphase2)
	phase = 2;

if (global.flag[leftplot] >= plotphase2a)
	phase = 2.1;

if (global.flag[leftplot] >= plotphase3)
	phase = 3;

if (global.flag[leftplot] >= plotphase3a)
	phase = 3.1;

if (global.flag[leftplot] >= plotphase4)
	phase = 4;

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
		with (npc)
			setxy(room_width * 4);

		var spr = findsprite(spr_fcastle_left_twodoors_yellowdoor, "ASSETS_REF");
		asset = scr_marker_fromasset(spr, 0, 1);
		asset.image_index = open;
		asset.image_speed = 0;
		asset.depth += 10000;
	}
};
yellow = -4;
blue = -4;
trig = -4;
kris = -4;
susie = -4;
ralsei = -4;
su_actor = -4;
ra_actor = -4;
kr_actor = -4;
blue = -4;
sudig = false;
radig = false;
yedig = false;
sudigloc = {
	x: x,
	y: y
};
radigloc = {
	x: x,
	y: y
};
yedigloc = {
	x: x,
	y: y
};
sign1 = scr_makenpc_fromasset(findsprite(spr_npc_sign, "NPCs", #60FF75));
sign1.marker.image_blend = c_white;
sign2 = scr_makenpc_fromasset(findsprite(spr_npc_sign, "NPCs", #FF54F3));
sign2.marker.image_blend = c_white;
fadein = -4;
cut2trig = scr_marker_fromasset(findsprite(spr_pxwhite, "CUT2", #DE3DFF));
cut2trig.visible = false;
cut3trig = scr_marker_fromasset(findsprite(spr_pxwhite, "CUT3", #FF0CB2));
cut3trig.visible = false;
attachhat = false;
yellowhat = scr_marker_fromasset(findsprite(spr_yellow_hat, "NPCs"), undefined, 1);
unhappyinit = 0;
yellowhat_flyaway = -4;
var _hatimpression = findsprite(spr_dw_fcastle_sandtrap_hatimpression, "NPCs");
hatimpression = scr_marker_fromasset(_hatimpression, (layer_get_depth("TILES_SAND") - 1000) + 1);
hatimpression.image_blend = c_white;
hatimpression.image_alpha = 1;
var holeshape = findsprite(spr_yellow_holeshape, "CUT3", #936F67, undefined);
yellowhole = scr_marker_fromasset(holeshape, layer_get_depth("TILES_SAND") - 1000, undefined, true);

with (yellowhole) {
	image_alpha = 0;

	draw_func = function() {
		draw_sprite_ext(sprite_index, image_index, x - 2, y - 0, 2, 2, 0, #DAA99C, image_alpha);
		draw_sprite_ext(sprite_index, image_index, x + 2, y - 0, 2, 2, 0, #DAA99C, image_alpha);
		draw_sprite_ext(sprite_index, image_index, x + 0, y - 2, 2, 2, 0, #DAA99C, image_alpha);
		draw_sprite_ext(sprite_index, image_index, x + 0, y - 4, 2, 2, 0, #DAA99C, image_alpha);
		draw_sprite_ext(sprite_index, image_index, x + 0, y + 2, 2, 2, 0, #DAA99C, image_alpha);
		draw_sprite_ext(sprite_index, image_index, x, y - 2, 2, 2, 0, #C09186, image_alpha * 1.25);
		draw_sprite_ext(sprite_index, image_index, x, y, 2, 2, 0, #8C6A63, image_alpha * 1.5);
	};
}

redsplatter = -4;

makeredsplatter = function(arg0 = true) {
	var splat = findsprite(spr_dw_fcastle_sandtrap_redsplatter, "CUT_BLUE", undefined, undefined);
	redsplatter = scr_makenpc_fromasset(splat);

	with (redsplatter) {
		makeshine = true;
		issolid = false;
		marker.depth = obj_dw_fcastle_sandtrap.yellowhole.depth - 2;
		markerstick = false;

		with (instance_create(x + 2, y, obj_dw_fcastle_sandtrap_redsplatter_water)) {
			depth = other.marker.depth;
			sprite_index = spr_dw_fcastle_sandtrap_redsplatter_water;
		}

		scr_sizeexact(84, 30);
		setxy(x + 72, y + 24);

		if (scr_keyitemcheck(23) || obj_dw_fcastle_sandtrap.phase >= 4 || !arg0) {
			x = room_width * 4;
			myinteract = 9999;
			makeshine = false;
		}

		shine = -4;

		if (makeshine) {
			shine = scr_marker_fancy(x + 4, y + 6, 4635);

			with (shine) {
				image_alpha = 0;
				scr_darksize();
				image_blend = #FF8F93;
				scr_depth();
				siner = 0;

				step_func = function() {
					siner++;
					image_index += 0.2;
					var targ = instance_exists(obj_cutscene_master);

					if (obj_dw_fcastle_sandtrap.redsplatter.myinteract >= 999)
						targ = 1;

					if (global.flag[1454] < 51)
						targ = 1;

					var targalpha = lerp(image_alpha, !targ, 0.125);
					image_alpha = targalpha;
					image_blend = merge_color(c_white, #FF8F93, (sin(siner / 15) * 0.5) + 0.5);
				};
			}
		}
	}
};

var tempblockloc = findspriteinfo(spr_pxwhite, "ASSETS_REF", #991076, undefined);
tempblock = instance_create(tempblockloc.x, tempblockloc.y, obj_solidblock);

with (tempblock)
	scr_copy(tempblockloc);

doClouds = function(arg0 = false) {
	with (tempblock)
		instance_destroy();

	for (var i = 0; i < array_length(floatingclouds); i++) {
		with (floatingclouds[i]) {
			show = true;

			if (arg0) {
				y = ystart;
				image_alpha = 1;
			}
		}
	}
};

layer_set_visible("WALKABLE_CLOUDS", false);
var clouds = findsprite_layer("WALKABLE_CLOUDS");
floatingclouds = [];

for (var i = 0; i < array_length(clouds); i++) {
	var thiscloud = scr_marker_fromasset(clouds[i], undefined, 1, true);

	with (thiscloud) {
		xstart = scr_even(x);
		ystart = scr_even(y);
		x = xstart;
		y = ystart;
		count = i;
		depth += 10000;
		siner = i * 8;
		show = false;

		hide = function() {
			y = (ystart + 60) - (count * 10);
			image_alpha = 0;
		};

		hide();

		step_func = function() {
			siner++;

			if (show) {
				y = lerp(y, ystart, 1/15);
				image_alpha = lerp(image_alpha, 1, 0.16666666666666666);
			}
		};

		draw_func = function() {
			var yoff = round(sin(siner / 6) * 2);
			draw_sprite_ext(sprite_index, image_index, x, y + yoff, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
		};
	}

	array_push(floatingclouds, thiscloud);
}

bootoil = -4;
bootoil = scr_makenpc_fromasset(findsprite(spr_dw_fcastle_sandtrap_bootOil, "NPCs"), true);
bootoil.issolid = false;

with (bootoil.marker) {
	daddy = other.bootoil;
	shine_alpha = 1;
	col = 16777215;
	animindex = 0;
	siner = 0;

	step_func = function() {
		siner++;
		var yel = 42751;
		yel = 65535;
		col = merge_color(c_white, yel, (sin(siner / 15) * 0.25) + 0.75);
		var targ = 1;

		if (daddy.myinteract > 0)
			targ = 0;

		shine_alpha = lerp(shine_alpha, ((sin(siner / 15) * 0.45) + 0.65) * targ, 0.25);
	};

	draw_func = function() {
		animindex += 0.16666666666666666;
		draw_self();
		draw_sprite_ext(spr_shine_white, animindex, x - 2, y - 4, 2, 2, 0, col, shine_alpha);
	};
}

if (scr_keyitemcheck(22))
	bootoil.x = room_width * 4;

clothesline = scr_marker_fromasset(findsprite(spr_dw_fcastle_sandtrap_clothesline, "NPCs"), undefined, 1);
floradinn = scr_makenpc_fromasset(findsprite(spr_enemy_floradin, "NPCs"));
floradinn.markerstick = false;
doorlabel = scr_marker_fromasset(findsprite(spr_fcastle_sandtrap_doorlabel_en), undefined, 1);

if (global.lang == "ja") {
	doorlabel.sprite_index = spr_fcastle_sandtrap_doorlabel_ja;
	doorlabel.y -= 12;
}

firepit = scr_makenpc_fromasset(findsprite(spr_dw_fcastle_sandtrap_firepit, "NPCs"), true);
firepit.issolid = false;

with (firepit)
	smokeeffect = instance_create_depth(x + 42, y + 22, marker.depth - 1, obj_dw_fcastle_sandtrap_firepitsmoke);

spit = scr_marker_fromasset(findsprite(spr_dw_fcastle_sandtrap_firepitSpit, "NPCs"), undefined, 1);
sheary = scr_makenpc_fromasset(findsprite(spr_scissordancer, "NPCs"));
sheary.marker.sprite_index = spr_scissordancer_idle;
shiloc = findspriteinfo(spr_scarecrow_idle, "NPCs");
aquashine = scr_makenpc_fromasset(findsprite(spr_shine, "NPCs", undefined, undefined));
aquashine.marker.image_speed = 0.2;

if (phase > 2 || scr_keyitemcheck(20))
	aquashine.x = room_width * 4;

quicksand = [];
var qsloc = findsprite_all(5478, "DEBUG_ASSETS");

for (var i = 0; i < array_length(qsloc); i++) {
	array_push(quicksand, scr_marker_fromasset(qsloc[i]));
	quicksand[i].depth = layer_get_depth("TILES_WATER_DECO");
	quicksand[i].image_speed = 0.2;
}

yellowshred = -4;
yellowshred = scr_makenpc_fromasset(findsprite(spr_dw_fcastle_sandtrap_yellowshred, "NPCs"), true);
yellowshred.issolid = false;

with (yellowshred.marker) {
	daddy = other.yellowshred;
	shine_alpha = 1;
	col = 16777215;
	animindex = 0;
	siner = 0;

	step_func = function() {
		siner++;
		var yel = 42751;
		yel = 65535;
		col = merge_color(c_white, yel, (sin(siner / 15) * 0.25) + 0.75);
		var targ = 1;

		if (daddy.myinteract > 0)
			targ = 0;

		shine_alpha = lerp(shine_alpha, ((sin(siner / 15) * 0.45) + 0.65) * targ, 0.25);
	};

	draw_func = function() {
		animindex += 0.16666666666666666;
		draw_self();
		draw_sprite_ext(spr_shine_white, animindex, x, y, 2, 2, 0, col, shine_alpha);
	};
}

if (scr_keyitemcheck(21))
	yellowshred.x = room_width * 4;

var shiinobeetles = findspriteinfo_all(7258, "NPCs");

for (var i = 0; i < array_length(shiinobeetles); i++) {
	with (instance_create(shiinobeetles[i].x, shiinobeetles[i].y, obj_dw_fcastle_sandtrap_shijoke))
		scarecrow = false;
}

scarecrowcreatecon = 0;
shihat = -4;
shiscare = -4;

makescarecrow = function() {
	if (global.flag[shiencounterflag] == 1)
		exit;

	var scj = findspriteinfo(spr_scarecrow_idle, "NPCs", undefined, undefined);
	shiscare = instance_create(scj.x, scj.y, obj_dw_fcastle_sandtrap_shijoke);
	shiscare.scarecrow = true;
};

shihatinit = 0;

makeshihat = function() {
	if (global.flag[shiencounterflag] == 1)
		exit;

	if (!instance_exists(shihat)) {
		var sh = findspriteinfo(spr_scarecrow_hat_only, "NPCs");
		shihat = instance_create(sh.x, sh.y, obj_dw_fcastle_sandtrap_shihat);
	}
};

hotbath = scr_marker_fromasset(findsprite(spr_dw_fcastle_sandtrap_fence), undefined, 1);
hotbath.depth += 10000;

with (hotbath)
	bath = scr_marker_ext(x + 16, y + 64, spr_dw_fcastle_sandtrap_quicksand_fancy, 2, 2, 0.2, undefined, undefined, depth + 10);

aquasplash = -4;

makeaquasplash = function() {
	aquasplash = scr_makenpc_fromasset(findsprite(spr_enemy_aqua_redsplash));

	with (aquasplash) {
		markerstick = false;

		with (marker)
			instance_destroy();

		marker = instance_create(x - 20, y - 38, obj_dw_fcastle_sandtrap_aquasplash);
	}
};

switch (phase) {
	case 0:
		global.interact = 1;
		con = 10;
		fadein = scr_marker_ext(0, 0, spr_pxwhite, room_width, room_height, undefined, undefined, c_black, 0);

		with (yellowdoor)
			makenpc();

		break;

	case 1:
		con = 15;

		with (yellowdoor)
			makenpc();

		break;

	case 2:
		con = 20;

		with (yellowdoor)
			makenpc();

		break;

	case 2.1:
		with (yellowdoor) {
			open = true;
			makeasset();
		}

		yellowhole.image_alpha = 1;

		with (yellowhat)
			x = room_width * 4;

		break;

	case 3:
		with (yellowdoor) {
			open = true;
			makeasset();
		}

		yellowhole.image_alpha = 1;

		with (yellowhat)
			x = room_width * 4;

		makeredsplatter();
		con = 50;
		removebridge();
		break;

	case 3.1:
		with (yellowdoor) {
			open = true;
			makeasset();
		}

		yellowhole.image_alpha = 1;

		with (yellowhat)
			x = room_width * 4;

		makeredsplatter();
		doClouds(true);
		break;

	case 4:
		with (yellowdoor) {
			open = true;
			makeasset();
		}

		yellowhole.image_alpha = 1;

		with (yellowhat)
			x = room_width * 4;

		makeredsplatter(false);
		doClouds(true);
		makeaquasplash();

		with (bootoil)
			x = room_width * 4;

		with (yellowshred)
			x = room_width * 4;

		break;

	default:
		break;
}
