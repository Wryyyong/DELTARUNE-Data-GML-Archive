if (global.turntimer <= 0 || !i_ex(obj_heart))
	exit;

var _init = false;
var _slime = splatter ? 565 : 1088;

if (!surface_exists(surf))
	surf = surface_create(140, 140);

if (!surface_exists(persistent_surf)) {
	persistent_surf = surface_create(140, 140);
	surface_set_target(persistent_surf);
	draw_clear_alpha(c_black, 0);
	surface_reset_target();
}

draw_set_blend_mode(bm_add);
surface_set_target(persistent_surf);

with (_slime) {
	if (done) {
		d_circle_colour(x - other.x, y - other.y, size, 16777215, 0, false);
		instance_destroy();
	}
}

surface_reset_target();
surface_set_target(surf);
draw_clear_alpha(c_black, 0);
draw_surface(persistent_surf, 0, 0);

with (_slime)
	d_circle_colour(x - other.x, y - other.y, size, 16777215, 0, false);

siner += hitspeed;

if (hitspeed > 1)
	hitspeed = scr_movetowards(hitspeed, 1, 0.1);

var _hx = ((obj_heart.x - x) + 10) - clamp(heart_hspeed, -1, 1);
var _hy = ((obj_heart.y - y) + 10) - clamp(heart_vspeed, -1, 1);
var _sizer = 0;

if (hitspeed != 0)
	_sizer = 3 * (2 / hitspeed);

debug_print_persistent("heartspeed", string(heart_hspeed) + ", " + string(heart_vspeed));
_hx = ((obj_heart.x - x) + 10) - heart_hspeed;
_hy = ((obj_heart.y - y) + 10) - heart_vspeed;
dripper += ((2 * (hitspeed - heart_vspeed)) / 2);
draw_sprite_ext(spr_dodgeheart_centered_white, 0, _hx, _hy, 1.2 + (sin(siner / 10) * 0.1), 1.2 + (cos(siner / 10) * 0.1), 0, c_white, 1);
d_circle(_hx - (sin(dripper / 10) * 2) - 4, (_hy - (cos((dripper - 4) / 10) * 5)) + 1, ((sin((dripper + 3) / 10) / 2) + 1) * _sizer, 0);
d_circle(_hx + (cos(dripper / 10) * 2) + 2, _hy + (sin((dripper - 4) / 10) * 5) + 1, ((cos((dripper + 3) / 10) / 2) + 1) * _sizer, 0);
surface_reset_target();
draw_set_blend_mode(bm_normal);
gpu_set_alphatestenable(true);
gpu_set_alphatestref(128);
d3d_set_fog(true, #666666, 0, 1);
draw_surface_ext(surf, x, y - 1, 1, 1, 0, c_gray, 1);
draw_surface_ext(surf, x, y + 1, 1, 1, 0, c_gray, 1);
draw_surface_ext(surf, x + 1, y, 1, 1, 0, c_gray, 1);
draw_surface_ext(surf, x - 1, y, 1, 1, 0, c_gray, 1);
d3d_set_fog(false, c_white, 0, 1);
draw_surface_ext(surf, x, y, 1, 1, 0, c_black, 1);
gpu_set_alphatestenable(false);
gpu_set_alphatestref(0);
