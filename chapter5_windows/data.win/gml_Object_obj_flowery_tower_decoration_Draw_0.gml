with (obj_flowery_towery) {
	if (!cam_update) {
		camy = camera_get_view_y(view_camera[0]);
		finalheight = round(height - (camy / 2));
		cam_update = true;
	}

	other.camy = obj_flowery_towery.camy;
}

var _scale = siner * 2;
var _turn = cos(rad);
var _yy = (scr_loop((height + y) - (camy / 2), 600) + camy) - 40;

if (_yy < (camy - 40) || _yy > (camy + 500))
	exit;

var _spin = scr_loop(((obj_flowery_towery.final_spin + rot) - 90) + 7.5, 360);
var _img = _spin / 15;
var _blend = clamp01(1 - ((siner + 1) / 2));
var _col = merge_color(obj_flowery_towery.brightness, obj_flowery_towery.towerCol, clamp01(_blend));
var _xx = obj_flowery_towery.x + (_turn * ((width / 2) - 6));
draw_sprite_ext(sprite_index, _img, _xx, _yy, image_xscale, image_yscale, 0, _col, 1);
_spin = scr_loop(_spin - 7.5, 360);
_blend = clamp01(1 - dcos(_spin));
var _rim_col = obj_flowery_towery.outlineCol;
shader_replace_simple_set_hook(30);

if (sprite_index == spr_fcastle_tower_flower)
	draw_sprite_ext(spr_fcastle_tower_flower_rim, _img, _xx, _yy, image_xscale, image_yscale, 0, _rim_col, _blend);

if (sprite_index == spr_fcastle_tower_leaf)
	draw_sprite_ext(spr_fcastle_tower_leaf_rim, _img, _xx, _yy, image_xscale, image_yscale, 0, _rim_col, _blend);

shader_replace_simple_reset_hook();
draw_set_blend_mode(bm_normal);
