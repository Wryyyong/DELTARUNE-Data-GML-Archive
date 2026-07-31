depth = 1000100;
tower_falls_apart_i = 0;
tower_falls_apart_con = 0;
tower_falls_apart_timer = 0;
backface_marker = instance_create(0, 0, obj_rotating_tower_backface_renderer);

with (backface_marker) {
	if (instance_exists(obj_flowery_towery))
		depth = obj_flowery_towery.depth + 1;
	else
		depth = other.depth + 500;
}

tower_angle_add = 0;
tower_falls_apart_i_dog = 0;
tower_falls_apart_timer_dog = 0;
fall_speed = 0;
fall_speed_dog = 0;
fall_limit_min = 0;
rotation_offset = -360;
rotation_con = 0;
valid_tile_indices = [];
startrotation = 0;
startheight = 0;
init = 0;
anglelerp = 0;
is_towery = instance_exists(obj_flowery_towery);

if (is_towery)
	appearance = -1;

instance_create_depth(0, 0, depth - 5, obj_rotating_kris_controller_new);
s_uvs = sprite_get_uvs(bg_fountain1, 0);
u_extents = shader_get_uniform(shd_fakedepth, "iExtents");
u_centerx = shader_get_uniform(shd_fakedepth, "iCenterX");
tilesurface = surface_create(640, 480);
endclimb = false;
endclimbtimer = 0;
tower_x = 320;
tower_y = 0;
player_starting_y = 320;
destroy_climbstarter = true;
turnobjectsintotilevariants = true;
tiledefaultclimbable = false;
cull_objects = false;
tile_dark_color = 8421504;

if (appearance == 1)
	tile_dark_color = make_color_rgb(5, 5, 5);

if (appearance == 1) {
	scr_losechar();
	bgsiner = 0;
	siner = 100;
	colcol = 0;
	hscroll = 0;
	eyebody = 1;
	nowcolor = c_lime;
}

col_blend = 1;
visible_indices = [];
backface_indices = [];
tower_xshake = 0;
tower_yshake = 0;
tower_angle_prev = -1;
tower_angle_prev2 = -1;
tile_width = 40;
tile_height = 40;
tile_width_fine = tile_width;
tile_height_fine = tile_height;

if (appearance == 1) {
	tile_width_fine = tile_width * 0.5;
	tile_height_fine = tile_height * 0.5;
}

tower_height = verticaltilecount * tile_height_fine;
tower_radius = tower_width / 2;
tower_circumference = (2 * pi) * tower_radius;
tower_ystart = tower_y;
tower_y_prev = tower_y;
maincharayprevious = obj_mainchara.y;
towertype = 0;
timer = 0;
angle_extra = 0;
checkdamagefloor = 0;
krisx = 0;
krisy = 0;
kristilex = 1;
kristiley = 1;
px = 0;
py = 0;
reticle_i = 0;
found = 0;
i = 0;
ii = 0;
dodraw = false;

obj_rotating_tower_controller_new.xy = function(arg0, arg1) {
	return (arg1 * horizontaltilecount) + arg0;
};

tower_circumference = round(tower_circumference);

if ((tower_circumference % tile_width_fine) != 0) {
	repeat (tile_width_fine) {
		tower_circumference++;

		if ((tower_circumference % tile_width_fine) == 0)
			break;
	}

	tower_radius = tower_circumference / (2 * pi);
	tower_width = tower_radius * 2;
}

horizontaltilecount = tower_circumference / tile_width_fine;
tile_angle_difference = 360 / horizontaltilecount;
var default_tile = 5463;

if (appearance == 2)
	default_tile = 5463;

var a = 16;
var _index = 0;
var _b = 0;

if (appearance == 1) {
	use_background_map = true;
	use_collision_map = true;
	use_tilesets = true;
}

if (use_tilesets) {
	for (tmidx = 0; tmidx < tileset_count; tmidx++) {
		var layer_id = layer_get_id(tileset_name + string(tmidx + 1));
		layer_set_visible(layer_id, false);
		tm_tileset[tmidx] = scr_layer_tilemap_get_id_fixed(layer_id);
	}
}

if (use_collision_map) {
	var collision_id = layer_get_id(collision_name);
	layer_set_visible(collision_id, false);
	tm_collision = scr_layer_tilemap_get_id_fixed(collision_id);
}

var tileset = 5966;
tile_x = array_create(horizontaltilecount, 0);
tile_angle = array_create(horizontaltilecount, 0);
tile_xscale = array_create(horizontaltilecount, 0);
tile_color = array_create(horizontaltilecount, 16777215);
tile_vis = array_create(horizontaltilecount, 0);

if (appearance == -1) {
	for (i = a; i < (horizontaltilecount + a + 1); i++) {
		tile_x[i - a] = 0;
		tile_angle[i - a] = 360 - (i * (360 / horizontaltilecount));
		tile_xscale[i - a] = 1;
		tile_color[i - a] = 16777215;
	}
} else {
	for (ii = 0; ii < verticaltilecount; ii++) {
		if (use_collision_map) {
			for (i = 0; i <= 22; i++) {
				var idx = tilemap_get_at_pixel(tm_collision, (i * tile_width) + 1, (ii * tile_height) + 1);

				if (idx > 0)
					instance_create((i - 1) * tile_width, ii * tile_height, obj_climb_climbable);
			}
		}

		for (i = a; i < (horizontaltilecount + a + 1); i++) {
			tile_x[i - a] = 0;
			tile_angle[i - a] = 360 - (i * (360 / horizontaltilecount));
			tile_xscale[i - a] = 1;
			tile_color[i - a] = 16777215;

			if (use_tilesets == 1) {
				for (tmidx = 0; tmidx < tileset_count; tmidx++) {
					tile_sprite[xy(i - a, ii)][tmidx] = tileset;
					var __index = tilemap_get_at_pixel(tm_tileset[tmidx], ((i - a) * tile_width_fine) + 1, (ii * tile_height_fine) + 1);

					if (__index <= 0) {
						__index = 0;
						tile_sprite[xy(i - a, ii)][tmidx] = spr_nothing;
					}

					tile_index[xy(i - a, ii)][tmidx] = __index;

					if (__index != 0 && (array_length(valid_tile_indices) == 0 || valid_tile_indices[array_length(valid_tile_indices) - 1] != xy(i - a, ii)))
						array_push(valid_tile_indices, xy(i - a, ii));
				}

				if (tileset_count == 1) {
					tile_sprite[xy(i - a, ii)][1] = spr_nothing;
					tile_index[xy(i - a, ii)][1] = 0;
				}
			} else if (appearance != 2) {
				var __index = _index;

				if (__index == 0)
					__index = 2;
				else if (__index == 2)
					__index = 0;

				tile_index[xy(i - a, ii)][0] = __index;
				_index++;

				if (_index == 3)
					_index = 0;

				tile_sprite[xy(i - a, ii)][1] = spr_nothing;
				tile_index[xy(i - a, ii)][1] = 0;
			} else {
				tile_sprite[xy(i - a, ii)][0] = spr_nothing;
				tile_index[xy(i - a, ii)][0] = 0;
				tile_sprite[xy(i - a, ii)][1] = spr_nothing;
				tile_index[xy(i - a, ii)][1] = 0;
			}
		}

		_index = 0;
		_b++;

		if (_b == 4)
			_b = 0;
	}
}

default_tile = 5463;
eye_sprite_width = 0;
eye_sprite_height = 0;

obj_rotating_tower_controller_new.render_big_eye = function(arg0) {
};

obj_rotating_tower_controller_new.draw_tilemap_tile = function(arg0, arg1, arg2, arg3, arg4, arg5) {
	var t = tile_index[arg4][arg5];
	var idx = tile_get_index(t);
	var yflip = 1;
	var rotation = 0;
	var xscale = -tile_xscale[arg0] / tile_width_fine;

	if (tile_get_mirror(t))
		xscale = -xscale;

	if (tile_get_flip(t))
		yflip = -1;

	if (tile_get_rotate(t)) {
		rotation = -90;
		var yf = yflip;
		yflip *= abs(xscale);
		xscale = sign(xscale);
	}

	draw_sprite_ext(tile_sprite[arg4][arg5], idx, arg1, arg2, xscale, yflip, rotation, arg3, 1);
};

obj_rotating_tower_controller_new.copy_tilemap_image_index = function(arg0, arg1, arg2, arg3) {
	var changed = 0;

	for (i = 0; i < 2; i++) {
		for (ii = 0; ii < 2; ii++) {
			var tilex = (arg2 / tile_width_fine) + i;
			var tiley = (arg3 / tile_height_fine) + ii;

			for (tmidx = 0; tmidx < tileset_count; tmidx++) {
				var idx = xy(tilex, tiley);
				var ti = tile_index[idx][tmidx];
				tile_index[idx][tmidx] = tilemap_get_at_pixel(tm_tileset[tmidx], arg0 + (tile_width_fine * (i + 2)), arg1 + (tile_height_fine * ii));

				if (tile_index[idx][tmidx] != ti)
					changed = changed | (i + 1 + (ii * 4));

				if (tile_index[idx][tmidx] < 0) {
					tile_index[idx][tmidx] = 0;
					tile_sprite[idx][tmidx] = spr_nothing;
				} else {
					tile_sprite[xy(tilex, tiley)][tmidx] = bg_fcastle_flower_tower_lattice_tiles_split;
				}
			}
		}
	}

	return changed;
};

obj_rotating_tower_controller_new.set_tilemap_sprite = function(arg0) {
	var tilex = arg0.x / tile_width_fine;
	var tiley = arg0.y / tile_height_fine;

	for (tmidx = 0; tmidx < tileset_count; tmidx++) {
		tile_index[xy(tilex, tiley)][tmidx] = tilemap_get_at_pixel(tm_tileset[tmidx], arg0.x, arg0.y);

		if (tile_index[xy(tilex, tiley)][tmidx] < 0) {
			tile_index[xy(tilex, tiley)][tmidx] = 0;
			tile_sprite[xy(tilex, tiley)][tmidx] = spr_nothing;
		} else {
			tile_sprite[xy(tilex, tiley)][tmidx] = bg_fcastle_flower_tower_lattice_tiles_split;
		}
	}
};

obj_rotating_tower_controller_new.set_tile_sprite = function(arg0, arg1) {
	if (appearance == 1)
		return set_tilemap_sprite(arg0);

	var tilex = arg0.x / tile_width_fine;
	var tiley = arg0.y / tile_height_fine;
	tile_sprite[xy(tilex, tiley)][0] = arg1;
};

obj_rotating_tower_controller_new.set_tilemap_sprite_ext = function(arg0) {
	var tilex = arg0.x / tile_width_fine;
	var tiley = arg0.y / tile_height_fine;
	tilex++;
	var xx = 0;
	var yy = 0;

	for (iii = 0; iii < round(arg0.image_yscale); iii++) {
		for (iiii = 0; iiii < round(arg0.image_xscale); iiii++) {
			var _tilex = tilex + xx;
			var _tiley = tiley + yy;

			if (_tilex > horizontaltilecount)
				_tilex -= horizontaltilecount;

			if (_tilex < 0)
				_tilex += horizontaltilecount;

			for (tmidx = 0; tmidx < tileset_count; tmidx++) {
				tile_sprite[xy(_tilex, _tiley)][tmidx] = bg_fcastle_flower_tower_lattice_tiles_split;
				tile_index[xy(_tilex, _tiley)][tmidx] = tilemap_get_at_pixel(tm_tileset[tmidx], _tilex * tile_width_fine, _tiley * tile_height_fine);
				xx++;

				if (tile_index[xy(_tilex, _tiley)][tmidx] == -1) {
					tile_index[xy(_tilex, _tiley)][tmidx] = 0;
					tile_sprite[xy(_tilex, _tiley)][tmidx] = spr_nothing;
				}
			}
		}

		xx = 0;
		yy++;
	}
};

obj_rotating_tower_controller_new.set_tile_sprite_ext = function(arg0, arg1, arg2) {
	if (arg2)
		arg0.x -= 40;

	if (use_tilesets && arg2)
		return set_tilemap_sprite_ext(arg0);

	var tilex = arg0.x / tile_width_fine;
	tilex++;
	var tiley = arg0.y / tile_height_fine;
	var xx = 0;
	var yy = 0;

	for (iii = 0; iii < round(arg0.image_yscale); iii++) {
		for (iiii = 0; iiii < round(arg0.image_xscale); iiii++) {
			var _tilex = tilex + xx;
			var _tiley = tiley + yy;

			if (_tilex > horizontaltilecount)
				_tilex -= horizontaltilecount;

			if (_tilex < 0)
				_tilex += horizontaltilecount;

			tile_sprite[xy(_tilex, _tiley)][0] = arg1;

			if (appearance == 2)
				tile_index[xy(_tilex, _tiley)][0] = 4;

			xx++;
		}

		xx = 0;
		yy++;
	}
};

if (turnobjectsintotilevariants == true) {
}

if (appearance != 1) {
	if (tiledefaultclimbable == false) {
	}

	if (tiledefaultclimbable == true) {
		climbable_obj = instance_create(0, 0, obj_climb_climbable);
		climbable_obj.image_xscale = horizontaltilecount;
		climbable_obj.image_yscale = verticaltilecount;
	}
}

climbstarter_obj = instance_create((tower_x + (tower_radius * 0.5)) - (3.5 * tile_width_fine), (tower_y + tower_height) - player_starting_y, obj_climbstarter);
climbstarter_obj.exitmarkerflag = "towerstart";
climbstarter_obj.visible = false;
tower_y = tower_height - player_starting_y;
tower_angle_record = array_create(75, 0);
yoffset_record = array_create(75, 0);

for (iii = 0; iii < 75; iii += 1) {
	tower_angle_record[iii] = tower_angle;
	yoffset_record[iii] = tower_y;
}

using_rotating_caterpillars = false;
