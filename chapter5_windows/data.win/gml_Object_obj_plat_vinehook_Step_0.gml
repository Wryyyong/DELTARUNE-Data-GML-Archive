if (!init) {
	init = true;
	depthbonus = 0;

	if (darker) {
		depth += 10000;
		image_blend = merge_color(original_blend, scr_get_sunset_fade_color(), 0.2);
	}

	hook = instance_create_depth(x, y, depth, obj_ralsei_hook);

	if (dog) {
		with (hook) {
			sprite_index = other.sprite_index;
			image_index = 2;
			image_speed = 0;
			owner = other;
			can_cut_down = false;
			dog = true;
			hang_xoffset = 20;
			hang_yoffset = 82;
			image_xscale = other.image_xscale;
			image_yscale = other.image_yscale;
		}
	} else {
		with (hook) {
			sprite_index = other.sprite_index;
			image_index = 2;
			image_speed = 0;
			menu_name = stringsetloc("Hook", "obj_plat_vinehook_slash_Step_0_gml_32_0");
			owner = other;
			can_cut_down = other.can_cut_down;
			causes_splat = other.splats;
			hang_xoffset = 20;
			hang_yoffset = 100 * other.image_yscale;
			image_xscale = other.image_xscale;
			image_yscale = other.image_yscale;
		}

		hook.act_draw = function() {
			var _cx = camerax();
			var _cy = cameray();
			var loop_height = 80 * image_yscale;

			for (var i = 0; i < vine_loops; i++) {
				if ((vine_loops - i) < 1) {
					var amnt = vine_loops - i;
					var wid = sprite_get_width(spr_plat_twirlflower_vine_loop);
					var hei = sprite_get_height(spr_plat_twirlflower_vine_loop);
					var xoff = sprite_get_xoffset(spr_plat_twirlflower_vine_loop) * image_xscale;
					var yoff = sprite_get_yoffset(spr_plat_twirlflower_vine_loop) * image_yscale * amnt;
					draw_sprite_part_ext(spr_plat_twirlflower_vine_loop, 0, 0, hei * (1 - amnt), wid, hei * amnt, x - _cx - xoff, y - _cy - yoff - (i * loop_height), image_xscale, image_yscale, image_blend, image_alpha);
				} else {
					draw_sprite_ext(spr_plat_twirlflower_vine_loop, 0, x - _cx, y - _cy - (i * loop_height), image_xscale, image_yscale, 0, image_blend, image_alpha);
				}
			}

			draw_self_ext(undefined, undefined, x - _cx, y - _cy);
		};
	}
}

if (global.pause_plat)
	exit;

var last_position = position_lerp;
var ys = array_get(scr_platswap_yscale(), 0);

if (hook.ralsei_ready && ys > 0.9)
	position_lerp = scr_approach(position_lerp, 1, 0.05);
else
	position_lerp = scr_approach(position_lerp, 0, 0.05);

var yanchor = ystart;

if (y_ow != 0)
	yanchor = lerp(y_ow, y_plat, ys);

y_offset_lerp = scr_approach(y_offset_lerp, y_offset_target, fallspeed);
yanchor += lerp(0, y_offset, ease_inout_quad(y_offset_lerp, 0, 1, 1));
debug_print_persistent(string(id), string(y_offset_target));

if (position_lerp != last_position || y_offset_lerp != last_y_offset) {
	y = lerp(yanchor, yanchor + hook_sink_pixels, ease_out_back(position_lerp, 0, 1, 1));
	last_y_offset = y_offset_lerp;
}

with (hook)
	other.depth = depth + 10;
