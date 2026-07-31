con = 0;
image_speed = 0;
image_index = 0;
img_idx = 0;
destroyed = false;
use_render_helper = false;
dbg_idx = (x / 20) - 40;
depthinit = -1;
_parallax_draw_set = false;
painting = 1951;
uv_x = 0;
uv_y = 0;
picscale = 2;
__floortex = -4;
init = 0;
parallax = 0;

if (far_background)
	parallax = 1;

image_alpha = 1;
is_visible = false;
drop_color = 8755639;
destroyed = false;
block = -4;

if (has_collision) {
	block = instance_create(x, y + sprite_height, obj_solidblocksized);
	block.image_xscale = 0.5 * image_xscale;
	block.image_yscale = 0.05;
}

if (far_background)
	depth = 15775100;

parascale = 1;
true_picscale = 2;

if (instance_exists(obj_platswap)) {
	var found = false;

	with (obj_plat_fusuma_mask) {
		if (far_background == other.far_background) {
			found = true;
			break;
		}
	}

	if (!found) {
		var mask = instance_create(x, y, obj_plat_fusuma_mask);
		mask.depth = depth - 1;
		mask.far_background = far_background;
	}
} else if (!instance_exists(obj_fusuma_mask)) {
	var mask = instance_create(x, y, obj_fusuma_mask);
	mask.depth = depth - 1;
	mask.far_background = far_background;
}

darken_color = 4283786854;
reduced_effects = false;

if (far_background)
	parallax = 0.3;

sprite_height_noparallax = sprite_height;
can_hit = !far_background;

if (can_hit_override) {
	can_hit = true;
	parallax = 0;
}

reflect_jump_y = 0;
pattern_surface = -4;

create_pattern = function() {
	surface_set_target(pattern_surface);
	var xx = 0;
	var yy = 0;
	var ps = true_picscale;
	var dist_to_cover_x = (20 * image_xscale) / ps;
	var dist_to_cover_y = (20 * image_yscale) / ps;
	var wid = sprite_get_width(painting);
	var hei = sprite_get_height(painting);
	var uvx = uv_x;
	var uvy = uv_y;
	var ddcy = dist_to_cover_y;

	while (dist_to_cover_x > 0) {
		while (dist_to_cover_y > 0) {
			draw_sprite_part_ext(painting, image_index, uvx, uvy, dist_to_cover_x, dist_to_cover_y, xx, yy, ps, ps, c_white, 1);
			yy += ((hei - uvy) * ps);
			dist_to_cover_y -= (hei - uvy);
			uvy = 0;
		}

		xx += ((wid - uvx) * ps);
		dist_to_cover_x -= (wid - uvx);
		uvx = 0;
		yy = 0;
		uvy = uv_y;
		dist_to_cover_y = ddcy;
	}

	var shadowheight = lerp(0, sprite_height, hook_y_offset / sprite_height_noparallax);
	draw_sprite_ext(spr_pxwhite, 0, 4, 8, 4 * parascale, sprite_height, 0, drop_color, 1);
	draw_sprite_ext(spr_pxwhite, 0, 4, 4, sprite_width - (8 * parascale), 4 * parascale, 0, drop_color, 1);
	surface_reset_target();
};

draw_reflection = function(arg0, arg1, arg2) {
	if (reflect_ignore || extflag == "fusuma_scroll" || far_background || is_visible < 0.05)
		exit;

	if (!surface_exists(pattern_surface))
		exit;

	var xxx = x;
	var yyy = y;
	x -= arg0;
	y -= arg1;
	y += (((40 * image_yscale) + reflect_jump_y) - 4);
	shader_set_uniform_f(arg2, (yyy - arg1) + (20 * image_yscale));
	image_yscale = -image_yscale;
	draw_surface_part_ext(pattern_surface, 0, 0, sprite_width, lerp(0, sprite_height, (hook_y_offset + 8) / sprite_height_noparallax), x, y + sprite_height, 1, -1, image_blend, image_alpha);
	var _xscale = abs(image_xscale) * picscale;
	var _yscale = abs(image_yscale) * picscale;
	draw_sprite_ext(spr_plat_fusuma_frame_thin, fusuma_frame, x, y + 4, sprite_width / 120, sprite_height / 120, 0, c_white, 1);
	image_yscale = -image_yscale;
	x = xxx;
	y = yyy;
};

_helper = -4;

if (!far_background)
	_helper = scr_platswap_init(self, false);

colliders_need_generation = false;
permastuck = false;
hook = -4;
position_lerp = 0;
hook_y_offset = hook_starting_height;
framecolor = 3744961;

if (fusuma_frame == 1)
	framecolor = 9208260;

if (has_hook) {
	hook = instance_create(x + (0.5 * sprite_width), y + hook_starting_height, obj_ralsei_hook);

	with (hook) {
		depth = other.depth;
		sprite_index = spr_plat_fusuma_hook;
		image_speed = 0;
		menu_name = stringsetloc("Handle", "obj_plat_fusumawall_slash_Create_0_gml_157_0");
		menu_desc = stringsetloc("Seems like a hangable handle!", "obj_plat_fusumawall_slash_Create_0_gml_158_0");
		owner = other;
		can_cut_down = other.can_cut_down;
		causes_splat = other.splats;
		hang_xoffset = 20;
		hang_yoffset = 0;
		has_shrub = other.starts_with_shrub;
		image_xscale = 2;
		image_yscale = 2;
	}

	if (starts_with_shrub) {
		hook_y_offset = sprite_height - 8;
		position_lerp = 1;
	}

	if (perma_hook_flag >= 0) {
		hook_y_offset = sprite_height - 8;
		permastuck = scr_flag_get_ext(perma_hook_flag, perma_hook_flagbit);
		position_lerp = 1;
	}
} else {
	hook_y_offset = sprite_height - 8;
}
