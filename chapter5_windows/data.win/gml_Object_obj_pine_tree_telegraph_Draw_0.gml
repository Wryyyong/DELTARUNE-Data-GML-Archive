if (global.turntimer < 1)
	instance_destroy();

if (con == 0) {
	image_alpha += 0.2;

	if (image_alpha == 0)
		snd_play_x(snd_bell_bounce_short, 0.8, 1);

	if (image_alpha >= 1.2)
		con = 1;
}

if (con == 1) {
	image_alpha -= 0.2;

	if (image_alpha <= 0)
		instance_destroy();
}

var _x1 = x1;
var _x2 = x2;

for (var i = 0; i < instance_number(obj_pine_tree_telegraph); i++) {
	tele[i] = instance_find(obj_pine_tree_telegraph, i);

	if (tele[i] != id) {
		if (x1 < tele[i].x2 && x2 > tele[i].x2)
			x1 = tele[i].x2 + 1;

		if (x2 > tele[i].x1 && x1 < tele[i].x1)
			x2 = tele[i].x1 - 1;
	}
}

draw_set_alpha(image_alpha);
draw_set_color(c_gray);
d_rectangle(x1, y1, x2, y2, false);
draw_set_alpha(1);
