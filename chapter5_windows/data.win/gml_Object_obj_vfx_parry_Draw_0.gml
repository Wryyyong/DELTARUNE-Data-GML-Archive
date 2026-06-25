if (timer < 0)
	exit;

var ring_prog = clamp01((timer - 2) / (lifetime - 2));
var double_ring = clamp01(ring_prog * 2);
var _scale = lerp(0.1, 1, scr_ease_out(ring_prog, 4));
var _alpha = lerp(1, 0, scr_ease_out(ring_prog, 4));
var _scale2 = lerp(0.1, 1.01, scr_ease_out(double_ring, 4));
var _alpha2 = lerp(1, 0, scr_ease_out(double_ring, 4));

if (timer >= 2)
	draw_sprite_ext(spr_susie_gerson_hitbback_fx_1, timer - 2, x, y, 2, 2, image_angle, image_blend, _alpha);

if (ring_prog > 0) {
}

if (timer < image_number)
	draw_sprite_ext(sprite_index, timer, x, y, 2, 2, 0, c_white, 1);

if (ring_prog > 0) {
	gpu_set_blendmode(bm_add);
	shader_replace_simple_set_hook(shader);
	draw_sprite_ext(spr_vfx_parry_half_ring, 0, x, y, _scale, _scale / 2, image_angle + 90, image_blend, _alpha);
	draw_sprite_ext(spr_vfx_parry_half_ring, 0, x, y, _scale, _scale / 2, image_angle + 90, c_white, clamp01(_alpha - 0.5));
	draw_sprite_ext(spr_vfx_parry_half_ring, 0, x, y, _scale2, _scale2 / 2, image_angle + 90, c_white, clamp01(_alpha2));
	shader_replace_simple_reset_hook();
	gpu_set_blendmode(bm_normal);
}
