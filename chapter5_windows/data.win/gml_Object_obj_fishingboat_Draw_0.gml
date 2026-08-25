var linecol = 7258864;
siner++;
draw_sprite_ext(as.sprite_index, as.image_index, x + as.x, y + as.y, 2, 2, 0, c_white, 1);
draw_sprite_ext(fl.sprite_index, fl.image_index, x + fl.x, y + fl.y, 2, 2, 0, c_white, 1);
draw_sprite_ext(spr_fishingboat_boat, 0, x, y, 2, 2, 0, c_white, 1);
as.image_index += as.image_speed;
fl.image_index += fl.image_speed;

if (as.drawline) {
	var lineend = y + 38 + scr_even(max(0, sin(siner / 15) * 2));
	draw_sprite_ext(spr_pxwhite, 0, x + 48, y - 22, 2, abs(y - 22 - lineend), 0, linecol, 1);
}

if (fl.drawline) {
	var lineend = (y + 38 + scr_even(max(0, cos(siner / 15) * 2))) - 6;
	draw_sprite_ext(spr_pxwhite, 0, x + 168, y - 60, 2, abs(y - 60 - lineend), 0, linecol, 1);
}

var pieloc = [[0, 0, 18], [57, 35, 18], [57, 33, 18], [37, 25, 35], [31, 24, 18]];

if (piewet) {
	if ((siner % 7) == 0) {
		with (scr_marker_ext(x + (pieloc[fl.image_index][0] * 2), y - (pieloc[fl.image_index][1] * 2), spr_pxwhite, 2, 2, undefined, undefined, undefined, depth - 2)) {
			image_blend = merge_color(c_white, #00D8FF, random_range(0.25, 0.85));
			x += scr_even(random_range(0, pieloc[other.fl.image_index][2] * 2));
			y = scr_even(y + random(6));
			var lifetime = 18;
			gravity = random_range(0.3, 0.5);
			scr_lerpvar("image_alpha", random_range(1.2, 0.8), 0, lifetime, 2, "in");
			scr_doom(id, lifetime);
		}
	}
}
