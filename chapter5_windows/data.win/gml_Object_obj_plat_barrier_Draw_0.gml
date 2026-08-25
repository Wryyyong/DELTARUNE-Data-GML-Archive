var ib = image_blend;

with (obj_plat_player) {
	if (targetmode)
		other.targetmode_lerp = scr_approach(other.targetmode_lerp, 1, 0.2);
	else
		other.targetmode_lerp = scr_approach(other.targetmode_lerp, 0, 0.2);
}

image_blend = merge_color(ib, merge_color(c_aqua, c_black, 0.3), targetmode_lerp);

with (obj_plat_finalflowery)
	other.image_blend = make_color_hsv(((hsvslider / 14) * 255) % 255, 255, 255);

var lerp2 = cameray() + cameraheight();

with (obj_darkcontroller)
	lerp2 = lerp2 - bp;

var cx = (camerax() + margin) - (80 * leftlerp);
var cy = (cameray() + margin) - (80 * verticallerp);
var cxw = ((cx + camerawidth()) - (margin * 2)) + (80 * leftlerp) + (80 * rightlerp);
var cyh = (lerp2 - margin) + (160 * verticallerp);
draw_set_alpha(alph + alphmod);
draw_set_color(c_black);
d_rectangle(cx - margin, cy - margin, cx - 1, cyh + margin, 0);
d_rectangle(cxw + 1, cy - margin, cxw + margin, cyh + margin, 0);
d_rectangle(cx, cy - margin, cxw, cy, 0);
d_rectangle(cx, cyh, cxw, cyh + margin, 0);
draw_set_color(image_blend);
d_line_width(cx, cy, cx, cyh, 2);
d_line_width(cxw, cyh, cxw, cy, 2);
draw_set_alpha((alph + alphmod) - (verticallerp * alph));
d_line_width(cx, cyh, cxw, cyh, 2);
d_line_width(cx, cy, cxw, cy, 2);
draw_set_alpha(1);
draw_set_color(c_white);
image_blend = ib;
