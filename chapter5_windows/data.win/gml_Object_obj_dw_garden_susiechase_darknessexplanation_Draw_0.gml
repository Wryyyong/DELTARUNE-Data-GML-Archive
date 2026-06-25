if (view_current != 0)
	exit;

var iconcount = 6;

with (obj_writer) {
	if (scr_getmsgno() == 5)
		other.con = 1;

	if (scr_getmsgno() == 7)
		other.con = 2;

	if (scr_getmsgno() == 8)
		other.con = 3;
}

if (con == 0) {
	if (wascon != con)
		constart();

	timer++;
	iconscale = 0;
	spinspeed = 0;
	dist = 180;
	gradsize = 3;
	gradopacity = 1;
	blur = 2;
	iconcol = 0;
}

if (con == 1) {
	if (wascon != con)
		constart();

	timer++;
	var targ_iconscale = 2;
	var targ_spinspeed = 1;
	var targ_dist = 180;
	var targ_gradsize = 3;
	var targ_gradopacity = 1;
	var targ_blur = 0.2;
	timer++;
	iconscale = lerp_out_cubic(was_iconscale, targ_iconscale, clamp01(timer / 120));
	spinspeed = lerp(was_spinspeed, targ_spinspeed, clamp01(timer / 120));
	dist = lerp(was_dist, targ_dist, clamp01(timer / 20));
	gradsize = lerp(was_gradsize, targ_gradsize, clamp01(timer / 4));
	gradopacity = lerp(was_gradopacity, targ_gradopacity, clamp01(timer / 4));
	blur = lerp_out_cubic(was_blur, targ_blur, clamp01(timer / 60));
	var targ_col = 2588671;
	iconcol = merge_color(was_iconcol, targ_col, lerp_out_cubic(0, 1, clamp01(timer / 30)));
}

if (con == 2) {
	if (wascon != con)
		constart();

	timer++;
	var targ_iconscale = 2;
	var targ_spinspeed = 0;
	var targ_dist = 80;
	var targ_gradsize = 2.5;
	var targ_gradopacity = 0;
	var targ_blur = 0;
	spinspeed = 0;
	iconscale = lerp(iconscale, targ_iconscale, clamp01(timer / 3));
	gradsize = lerp(gradsize, targ_gradsize, clamp01(timer / 4));
	gradopacity = lerp(gradopacity, targ_gradopacity, clamp01(timer / 4));
	blur = lerp(was_blur, targ_blur, clamp01(timer / 15));
	var targangle = ceil(was_angle / (360 / iconcount)) * (360 / iconcount);
	angle = lerp_out_cubic(was_angle, targangle, clamp01(timer / 60));
	dist = lerp_out_cubic(was_dist, targ_dist, clamp01(timer / 60));
	var targ_col = 2588671;
	iconcol = merge_color(was_iconcol, targ_col, lerp_out_cubic(0, 1, clamp01(timer / 30)));
}

if (con == 3) {
	if (wascon != con)
		constart();

	timer++;
	spinspeed = lerp_out_quad(was_spinspeed, 4, clamp01(timer / 80));
	dist = lerp_inout_cubic(was_dist, 140, clamp01(timer / 80));
	blur = lerp_inout_quad(was_blur, 0.2, clamp01(timer / 200));
}

wascon = con;

if (!surface_exists(surf))
	surf = surface_create(640, 480);

surface_set_target(surf);
draw_clear_alpha(c_black, 1);
var _col = 0;
draw_sprite_ext(spr_pxwhite, 0, 0, 0, 640, 480, 0, _col, 1);
var spr = [0, 1, 2, 3, 4, 5];
angle += spinspeed;
var checki = scr_wrap(round(siner / 15), 0, iconcount - 1);

for (var i = 0; i < iconcount; i++) {
	var __col = iconcol;

	if (con > 1) {
		if (i == checki)
			__col = 65535;
	}

	var _x = 320 + (lengthdir_x(dist, angle + (i * (360 / iconcount))) * 1.5);
	var _y = 240 + lengthdir_y(dist, angle + (i * (360 / iconcount)));
	draw_sprite_ext(spr_battleui_centered, spr[i], _x, _y, iconscale, iconscale, 0, __col, 1);
}

var _scale = gradsize;
var _l = {
	x: 320,
	y: 240
};

for (var i = 0; i < 2; i++) {
	draw_sprite_ext(spr_quart_gradient, 0, _l.x, _l.y, _scale * 0.5, _scale * 0.5, i * 180, c_black, gradopacity);
	draw_sprite_ext(spr_quart_gradient, 0, _l.x, _l.y, -_scale * 0.5, _scale * 0.5, i * 180, c_black, gradopacity);
	draw_sprite_ext(spr_quart_gradient, 0, _l.x, _l.y, _scale, _scale, i * 180, c_black, gradopacity);
	draw_sprite_ext(spr_quart_gradient, 0, _l.x, _l.y, -_scale, _scale, i * 180, c_black, gradopacity);
}

surface_reset_target();
var cam = scr_getcam();
draw_sprite_ext(spr_pxwhite, 0, cam.x, cam.y, 640, 480, 0, c_black, 1);
shader_replace_simple_set_hook(52);
var u_tex_size = shader_get_uniform(shd_blur_radial, "texture_size");
shader_set_uniform_f(u_tex_size, 640, 480);
var u_kernel_size = shader_get_uniform(shd_blur_radial, "blur_radius");
var u_sample_count = shader_get_uniform(shd_blur_radial, "sample_count");
shader_set_uniform_f(u_kernel_size, blur * 24);
shader_set_uniform_f(u_sample_count, 12);
draw_surface_ext(surf, cam.x, cam.y, 1, 1, 0, c_white, 1);
shader_replace_simple_reset_hook();
