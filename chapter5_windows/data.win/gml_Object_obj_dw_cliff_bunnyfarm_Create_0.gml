con = 0;
timer = 0;
init = 0;
siner = 0;
roomphase = 0;
turnofflayers("CUT");
turnofflayers("DEBUG");
turnofflayers("NPCs");
scr_setup_wind(-1, 180);
var makeGrass = true;
layer_set_visible("grassSpawner", false);

if (makeGrass) {
	var gs = findspriteinfo_all(6500, "grassSpawner");

	for (var i = 0; i < array_length(gs); i++) {
		for (var j = 0; j < (gs[i].image_xscale / 40); j++) {
			for (var k = 0; k < (gs[i].image_yscale / 40); k++) {
				with (instance_create(gs[i].x + (j * 40), gs[i].y + (k * 40), obj_dw_cliffs_tallgrass)) {
					image_xscale = choose(-2, 2);

					if (image_xscale == -2)
						x += 40;

					image_yscale = 2;
					sprite_index = choose(spr_dw_cliffs_tallgrass_nolight, spr_dw_cliffs_tallgrass_nolight2);
				}

				with (instance_create(gs[i].x + (j * 40), gs[i].y + (k * 40) + 20, obj_dw_cliffs_tallgrass)) {
					image_xscale = choose(-2, 2);

					if (image_xscale == -2)
						x += 40;

					image_yscale = 2;
					sprite_index = choose(spr_dw_cliffs_tallgrass_nolight, spr_dw_cliffs_tallgrass_nolight2);
				}
			}
		}
	}
}

farmer = scr_makenpc_fromasset(findsprite(spr_scarecrow_idle_farmer, "NPCs"), true);

if (global.plot >= 390) {
	with (farmer) {
		ears = scr_marker_fromasset(findsprite(spr_dw_cliff_bunnyfarm_farmerears), marker.depth - 1, undefined, 1);

		with (ears) {
			dad = other.marker;
			timer = 0;
			memind = 0;
			image_speed = 0;

			step_func = function() {
				timer++;
				image_index = timer / 60;
			};

			scr_addtoselfshadows(true);
		}
	}
}

with (farmer.marker)
	scr_addtoselfshadows(true);

farmer.marker.image_speed = 0.25;
farmer.sawheadfriend = 0;
peachessign = scr_makenpc_fromasset(findsprite(spr_npc_sign, "NPCs", c_white));
netskiInit = 0;
netskiFlag = 1387;
netski = -4;

hideStuff = function() {
	netski = scr_marker_fromasset(findsprite(spr_dw_cliff_bunnyfarm_netskipop, "DEBUG_ASSETS"), 0, 1);

	with (netski) {
		timer = 0;
		netsk = -4;
		mysolid = instance_create(x, y, obj_solidblocksized);
		mysolid.x -= 2;
		mysolid.y -= 2;
		scr_sizeexact(32, 20, mysolid);
		image_speed = 0;
		con = 0;
		myint = instance_create(x, y, obj_trigger_interact);
	}

	layer_set_visible("TILES_VINES_1", false);
	var moveem = ["c", "e", "d"];

	with (obj_climbstartertrig) {
		if (exitmarkerflag == moveem[0] || exitmarkerflag == moveem[1] || exitmarkerflag == moveem[2])
			x = room_width * 4;
	}
};

showStuff = function(arg0 = false) {
	var cam = scr_getcam();
	var moveem = ["c", "e", "d"];

	with (obj_climbstartertrig) {
		if (exitmarkerflag == moveem[0] || exitmarkerflag == moveem[1] || exitmarkerflag == moveem[2])
			x = xstart;
	}

	if (arg0) {
		var locs = findspriteinfo_all(6500, "DEBUG_ASSETS", 10420223, undefined);

		for (var i = 0; i < array_length(locs); i++) {
			for (var ii = 0; ii < (locs[i].sprite_height / 40); ii++) {
				var _x = locs[i].x + 20;
				var _y = locs[i].y + (40 * ii) + 20;

				if (point_in_rectangle(_x, _y, cam.x - 40, cam.y - 40, cam.x + cam.w + 40, cam.y + cam.h + 40))
					smokepuff(_x, _y);
			}
		}

		delay_function(function() {
			layer_set_visible("TILES_VINES_1", true);
		}, 4);
	} else {
		layer_set_visible("TILES_VINES_1", true);
	}
};

smokepuff = function(arg0, arg1) {
	with (instance_create(arg0, arg1, obj_marker_fancy)) {
		depth = 90000;
		scr_marker_ext(arg0, arg1, spr_smokepuff, 1, 1, 1, undefined, #EFF0C7, depth - 1, undefined, 6);
		angle = random_range(15, 35);
		smokes = [];
		count = choose(3, 4, 5);
		var _cnt = count;

		for (var i = 0; i < count; i++) {
			array_push(smokes, {
				x: arg0,
				xstart: arg0,
				y: arg1,
				ystart: arg1,
				dir: ((i / _cnt) * 360) + random_range(-8, 8) + angle,
				spd: random_range(0.6, 2.2),
				angle: random(360),
				size: 2,
				startsize: random_range(2.4, 2.6)
			});
		}

		timer = 0;
		endtime = irandom_range(12, 20);

		step_func = function() {
			timer++;

			for (var i = 0; i < count; i++) {
				with (smokes[i]) {
					x = lerp(xstart, xstart + lengthdir_x(other.endtime * spd, dir), ease_out_cubic(clamp(other.timer / other.endtime, 0, 1), 0, 1, 1));
					y = lerp(ystart, ystart + lengthdir_y(other.endtime * spd, dir), ease_out_cubic(clamp(other.timer / other.endtime, 0, 1), 0, 1, 1));
					size = lerp(startsize, 0, ease_inout_cubic(clamp(other.timer / other.endtime, 0, 1), 0, 1, 1));
				}
			}

			if (timer >= endtime)
				instance_destroy();
		};

		draw_func = function() {
			for (var i = 0; i < count; i++) {
				with (smokes[i]) {
					gpu_set_fog(true, #EFF0C7, 0, 0);
					draw_sprite_ext(spr_launchsmoke, 0, x, y, size, size, angle + ((other.timer * spd) / 4), #EFF0C7, 1);
					gpu_set_fog(false, c_white, 0, 0);
				}
			}

			for (var i = 0; i < count; i++) {
				with (smokes[i])
					draw_sprite_ext(spr_launchsmoke, 0, x, y, size, size, angle + ((other.timer * spd) / 4), #EFF0C7, 0.5);
			}
		};
	}
};
