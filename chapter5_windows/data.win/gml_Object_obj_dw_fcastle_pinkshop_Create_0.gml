con = 0;
timer = 0;
init = 0;
siner = 0;
roomphase = 0;
charinit = 0;
scr_musicer("flowery_iog_extended.ogg");
turnofflayers("CUT");
turnofflayers("DEBUG");
turnofflayers("BG_ASSETS");
turnofflayers("COL_TRIG");
turnofflayers("GRASS");
var gr = findsprite_layer("GRASS");
var dp = layer_get_depth("GRASS");
grassets = [];

for (var i = 0; i < array_length(gr); i++) {
	var gra = scr_marker_fromasset(gr[i], dp);

	with (gra) {
		x = round(x / 2) * 2;
		y = round(y / 2) * 2;
	}

	array_push(grassets, gra);
}

killgrass = function() {
	for (var i = 0; i < array_length(grassets); i++) {
		with (grassets[i]) {
			if (place_meeting(x, y, obj_solidblocksized))
				instance_destroy();
		}
	}
};

hideFlPodiums = function(arg0 = false) {
	if (!arg0)
		killgrass();

	for (var i = 0; i < 6; i++) {
		with (flower[i]) {
			marker.x = room_width * 4;

			if (arg0) {
				with (floorspotlight)
					scr_doom(id, 120);
			}

			with (podium) {
				myinteract = -99;

				if (arg0) {
					with (marker)
						scr_afterimage();
				}

				x = room_width * 4;
				other.trig.x = x;
			}
		}
	}
};

if (global.flag[1846] < 3)
	global.flag[1846] = 3;

if (global.flag[1846] > 3)
	con = 20;

if (global.flag[1846] > 4)
	con = 60;

var lay = "DEBUG_FLOWERS";
var a_fl = findsprite(spr_flowery_lookdown_upright, lay);
var a_bl = findsprite(spr_blue_poses_r, lay);
var a_se = findsprite(spr_seth_glasses_shiny, lay);
var a_aq = findsprite(spr_aqua_laugh, lay);
var a_ye = findsprite(spr_yellow_quarter, lay);
var a_or = findsprite(spr_enemy_orange_walk_left, lay);
var a_gr = findsprite(spr_green_shrug, lay);
var c_se = 15078357;
var c_bl = 16147776;
var c_aq = 15258944;
var c_ye = 1244393;
var c_or = 2719227;
var c_gr = 4322138;
var c_fl = 453370;
flowercost = 100;
pinkcost = 3;
flower = [{
	name: "seth",
	color: c_se,
	marker: scr_marker_fromasset(a_se),
	itemtype: "armor",
	itemindex: 35
}, {
	name: "blue",
	color: c_bl,
	marker: scr_marker_fromasset(a_bl),
	itemtype: "weapon",
	itemindex: 32
}, {
	name: "aqua",
	color: c_aq,
	marker: scr_marker_fromasset(a_aq),
	itemtype: "weapon",
	itemindex: 33
}, {
	name: "yellow",
	color: c_ye,
	marker: scr_marker_fromasset(a_ye),
	itemtype: "armor",
	itemindex: 36
}, {
	name: "orange",
	color: c_or,
	marker: scr_marker_fromasset(a_or),
	itemtype: "armor",
	itemindex: 37
}, {
	name: "green",
	color: c_gr,
	marker: scr_marker_fromasset(a_gr),
	itemtype: "armor",
	itemindex: 38
}, {
	name: "flowery",
	color: c_fl,
	marker: scr_marker_fromasset(a_fl),
	itemtype: "weapon",
	itemindex: 34
}];
flower[5].marker.sprite_index = spr_enemy_green_walk;
flowercount = 7;

for (var i = 0; i < flowercount; i++) {
	with (flower[i]) {
		myindex = i;
		bought = false;
		var tr = findspriteinfo(spr_pxwhite, "COL_TRIG", color);
		trig = scr_marker_ext(tr.x, tr.y, spr_pxwhite, tr.image_xscale, tr.image_yscale, undefined, undefined, color, 1000000);
		trig.image_alpha = 0;
		vis = 0;
		marker.image_speed = 0;
		marker.image_alpha = 0;
		floorspotlight = scr_marker_fromasset(findsprite(spr_dw_flowerspot, "DEBUG_CIRCLES", color), 1000010);
		floorspotlight.image_blend = c_white;
		floorspotlightinit = false;
		floorspotlight.xoff = floorspotlight.x - marker.x;
		floorspotlight.yoff = floorspotlight.y - marker.y;
		scr_depth(marker);
		podium = scr_makenpc_fromasset(findsprite(spr_wateringpedestal, "BG_ASSETS", color));
		visible = true;

		with (podium) {
			with (marker) {
				sprite_index = spr_dw_fcastle_pinkshop_pedestals;
				image_index = i;
				image_blend = c_white;
			}

			glow = scr_marker_ext(x, y, spr_whitegradientdown_rhythm, 1, 1, 0, 0, other.color, marker.depth - 1);
			siner = i * 4;
			item = scr_marker_ext(x, y, spr_dw_fcastle_pinkshop_items, 2, 2, 0, i, undefined, marker.depth - 2);
		}
	}

	variable_instance_set(id, flower[i].name, flower[i]);
}

with (flower[6]) {
	podium.xstart = podium.x;
	trig.xstart = trig.x;
	marker.xstart = marker.x;
	marker.x += 4000;
	podium.x += 4000;
	trig.x += 4000;
}

showflowerypodium = function(arg0 = false) {
	with (flower[6]) {
		podium.x = podium.xstart;
		trig.x = trig.xstart;
		marker.x = marker.xstart;
		floorspotlightinit = false;

		if (arg0) {
			with (floorspotlight) {
				image_alpha = 0;
				scr_lerpvar("image_alpha", 0, 1, 15, 1, "in");
			}

			with (podium.marker) {
				image_alpha = 0;
				scr_lerpvar("image_alpha", 0, 1, 15, 1, "in");
			}
		}
	}

	var walls = findspriteinfo_all(5507, "DEBUG_SOLID2");

	for (var i = 0; i < array_length(walls); i++) {
		var t = walls[i];

		with (instance_create(t.x, t.y, obj_solidblocksized)) {
			extflag = "grasskiller";
			scr_sizeexact(t.sprite_width, t.sprite_height);
		}
	}
};

menu = false;
meny = 0;

menupopup = function(arg0 = 3, arg1 = 100, arg2 = 3) {
	with (instance_create(0, 0, obj_marker_fancy)) {
		con = 0;
		timer = 0;
		menuy = 0;
		trig = arg0;
		_cost1 = arg1;
		_cost2 = arg2;

		end_step_func = function() {
			with (obj_dialoguer)
				other.depth = depth + 10;

			if (con == 0) {
				var targetmessagenumber = trig;
				var goahead = false;

				if (instance_exists(obj_choicer_neo))
					goahead = true;

				with (obj_dialoguer) {
					if (i_ex(writer)) {
						with (writer) {
							if (msgno >= targetmessagenumber)
								goahead = true;
						}
					}
				}

				if (goahead)
					con = 1;
			}

			if (con == 1) {
				if (global.choice != -1 || !d_ex())
					instance_destroy();
			}
		};

		draw_func = function() {
			var cam = scr_getcam();

			if (con == 1) {
				var maxmenu = 30;
				menuy = clamp(menuy + 1, 0, maxmenu);
				var off = lerp_out_cubic(0, 1, menuy / maxmenu);
				var height = 152;
				var _x1 = (cam.x + 400) - 37;
				var _x2 = cam.x + 585;
				var _y1 = round((cam.y + 380) - (height * off));

				if (_cost2 == 0)
					_y1 = round((cam.y + 380 + 32) - (height * off));

				var _y2 = cam.y + 400;
				scr_darkbox(_x1, _y1, _x2, _y2);
				draw_sprite_ext(spr_pxwhite, 0, _x1 + 32, _y1 + 32, (_x2 - _x1 - 64) + 1, (_y2 - _y1 - 64) + 1, 0, c_black, 1);
				var col_p = 1472390;
				var col_p2 = 85848;
				var tx = (_x1 + 16 + 16) - 8;
				var ty = (_y1 + 16 + 8) - 4;
				var _space = 32;
				var memfnt = draw_get_font();
				draw_set_font(fnt_mainbig);
				var strcost1 = "F$ " + string(global.flag[1411]);
				draw_text_color(tx + 1, ty + 1, strcost1, col_p, col_p, col_p2, col_p2, 1);
				draw_text_color(tx, ty, strcost1, -1, -1, -1, -1, 1);
				col_p = 3346047;
				col_p2 = 1705791;
				ty += _space;

				if (_cost2 > 0) {
					strcost1 = "P$ " + string(global.flag[1312]);
					draw_text_color(tx + 1, ty + 1, strcost1, col_p, col_p, col_p2, col_p2, 1);
					draw_text_color(tx, ty, strcost1, -1, -1, -1, -1, 1);
				}

				draw_set_halign(fa_right);
				tx = (_x2 - 32) + 8;
				ty = (_y1 + 16 + 8) - 4;
				_space = 32;
				col_p = 11908344;
				col_p2 = 196793;
				strcost1 = string(-_cost1);
				draw_text_color(tx + 1, ty + 1, strcost1, col_p, col_p, col_p2, col_p2, 1);

				if (_cost2 > 0) {
					ty += _space;
					strcost1 = string(-_cost2);
					draw_text_color(tx + 1, ty + 1, strcost1, col_p, col_p, col_p2, col_p2, 1);
				}

				draw_set_halign(fa_left);
				draw_set_font(memfnt);
			}
		};
	}
};

purchasecount = 0;
tryingtobuy = -1;
didbuy = false;

trytobuy = function(arg0) {
	didbuy = false;
	tryingtobuy = arg0;
	con = 30;
};

updateFlags = function() {
	purchasecount = 0;

	for (var i = 0; i < 7; i++) {
		scr_flag_set_ext(1860, i, flower[i].bought);
		purchasecount += flower[i].bought;
	}

	show_debug_message_concat("purchasecount=", purchasecount, " | ", global.flag[1860]);
};

for (var i = 0; i < 7; i++) {
	flower[i].bought = scr_flag_get_ext(1860, i);

	with (flower[i]) {
		if (bought) {
			with (podium) {
				glow.image_alpha = 0;
				item.image_alpha = 0;
			}
		}
	}

	purchasecount += flower[i].bought;
}

a_blue = -4;
warpfade = -4;

if (con == 60) {
	showflowerypodium();
	hideFlPodiums();

	if (purchasecount == 4) {
		with (flower[6]) {
			podium.xstart = podium.x;
			trig.xstart = trig.x;
			marker.xstart = marker.x;
			marker.x += 4000;
			podium.x += 4000;
			trig.x += 4000;
		}
	}
}
