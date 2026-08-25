var cx = camerax();
var cy = cameray();
var _origx = x;
var _origy = y;

if (parallax_depth > 0) {
	cx = 0;
	cy = 0;

	if (instance_exists(obj_plat_camera)) {
		cx = obj_plat_camera.x;
		cy = obj_plat_camera.y;
	} else {
		cx = camerax() + (0.5 * camerawidth());
		cy = cameray() + (0.5 * cameraheight());
	}

	var _parallax_depth = 1 - parallax_depth;
	var realdepth = 1 - (_parallax_depth * _parallax_depth);
	x = lerp(x, cx, lerp(0, 1, realdepth));
	y = lerp(y, cy, lerp(0, 1, realdepth));
}

if (init) {
	if (global.lang == "ja")
		draw_set_font(fnt_ja_dotumche);
	else
		draw_set_font(fnt_dotumche);

	if (bubblewidth == -1)
		bubblewidth = round(string_width(truetext) / 2);

	if (bubbleheight == -1)
		bubbleheight = round(string_height(truetext) / 2);

	var bw = bubblewidth + bubblepadding;
	var bh = bubbleheight + bubblepadding;

	if (taillength == -1)
		taillength = abs(bw + bh) * 1.25;

	if (tailwidth == -1)
		tailwidth = 8;

	var taildir = point_direction(x + tailxoffset, y + tailyoffset, tx, ty);

	if (bubbletype == 1)
		taildir = type1direction;

	var tailendx = x + lengthdir_x(taillength, taildir);
	var tailendy = y + lengthdir_y(taillength, taildir);

	if (bubbletype == 2) {
		tailxoffset = 0;
		tailyoffset = 0;
		tailendx = t2x;
		tailendy = t2y;
		taildir = point_direction(x + tailxoffset, y + tailyoffset, t2x, t2y);
		taillength = point_distance(x, y, t2x, t2y);
	}

	var tailendxthick = x + lengthdir_x(taillength + outlineThickness, taildir);
	var tailendythick = y + lengthdir_y(taillength + outlineThickness, taildir);
	var tailtopx1 = x + tailxoffset + lengthdir_x(tailwidth, taildir + 90);
	var tailtopy1 = y + tailyoffset + lengthdir_y(tailwidth, taildir + 90);
	var tailtopx2 = (x - tailxoffset) + lengthdir_x(tailwidth, taildir - 90);
	var tailtopy2 = (y - tailyoffset) + lengthdir_y(tailwidth, taildir - 90);
	var tangle = point_direction(x, y, tx, ty);
	var me = id;
	var p2 = {
		x: round(me.x + lengthdir_x(tailwidth, tangle + 90)),
		y: round(me.y + lengthdir_y(tailwidth, tangle + 90))
	};
	var p3 = {
		x: round(me.x + lengthdir_x(tailwidth, tangle - 90)),
		y: round(me.y + lengthdir_y(tailwidth, tangle - 90))
	};
	draw_set_color(outlineColor);
	d_circle(x - bw, y - bh, 8 + outlineThickness, 0);
	d_circle(x + bw, y - bh, 8 + outlineThickness, 0);
	d_circle(x - bw, y + bh, 8 + outlineThickness, 0);
	d_circle(x + bw, y + bh, 8 + outlineThickness, 0);
	d_rectangle(x - bw, y - bh - 8 - outlineThickness, x + bw, y + bh + 8 + outlineThickness, 0);
	d_rectangle(x - bw - 8 - outlineThickness, y - bh, x + bw + 8 + outlineThickness, y + bh, 0);
	d_line_width(tx, ty, p2.x, p2.y, outlineThickness * 2);
	d_line_width(tx, ty, p3.x, p3.y, outlineThickness * 2);
	var col = textbubbleColor;
	var colDark = textbubbleColor;

	if (parallax_depth > 0)
		colDark = 0;

	d_triangle_color(tx, ty, p2.x, p2.y, p3.x, p3.y, colDark, col, col, 0);
	draw_set_color(textbubbleColor);
	d_circle(x - bw, y - bh, 8, 0);
	d_circle(x + bw, y - bh, 8, 0);
	d_circle(x - bw, y + bh, 8, 0);
	d_circle(x + bw, y + bh, 8, 0);
	d_rectangle(x - bw, y - bh - 8, x + bw, y + bh + 8, 0);
	d_rectangle(x - bw - 8, y - bh, x + bw + 8, y + bh, 0);
	draw_set_halign(fa_center);
	draw_set_valign(fa_middle);

	if (dropshadow == true) {
		draw_set_color(dropColor);
		draw_set_alpha(0.25);
		draw_text(x, y + 1, string_hash_to_newline(truetext));
		draw_text(x + 1, y + 1, string_hash_to_newline(truetext));
		draw_text(x + 1, y, string_hash_to_newline(truetext));
	}

	draw_set_alpha(1);
	draw_set_color(textColor);

	if (textColor == textbubbleColor)
		textColor = 0;

	draw_text(x, y, string_hash_to_newline(truetext));
	draw_set_halign(fa_left);
	draw_set_valign(fa_top);
	draw_set_color(c_white);
}

draw_set_halign(fa_left);
x = _origx;
y = _origy;
