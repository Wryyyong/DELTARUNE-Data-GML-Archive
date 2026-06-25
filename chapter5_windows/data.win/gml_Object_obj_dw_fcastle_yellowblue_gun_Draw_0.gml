draw_self();

if (con == 0) {
	var os = (orbsize * 0.1) + (sin(orbsize * timer * 0.2) * 0.05);
	var osb = os + 0.02;
	var osc = (os * 0.1) + (clamp01((timer - 10) / 30) * 0.15);
	draw_sprite_ext(spr_circle_256_aa, 0, x + (66 * image_xscale), y - 8, osb, osb, 0, c_yellow, 1);
	draw_sprite_ext(spr_circle_256_aa, 0, x + (66 * image_xscale), y - 8, os, os, 0, c_white, 1);
	draw_sprite_ext(spr_circle_256_aa, 0, x + (66 * image_xscale), y - 8, osc, osc, 0, c_black, 1);
}
