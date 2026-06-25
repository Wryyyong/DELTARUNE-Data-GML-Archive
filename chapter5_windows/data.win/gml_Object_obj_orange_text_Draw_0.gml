if (!init)
	init = true;

with (obj_plat_player) {
	if (targetmode)
		exit;
}

var rendered = false;

if (mytext != lasttext)
	surface_free(text_surface);

if (!surface_exists(text_surface)) {
	draw_set_font(scr_84_get_font("main"));
	text_surface = surface_create(string_width(mytext), string_height(mytext));
	surface_set_target(text_surface);
	draw_set_color(c_white);
	draw_set_alpha(1);
	draw_text(0, 0, mytext);
	surface_reset_target();
}

lasttext = mytext;
var shakeoffsetx = irandom_range(-shake, shake);
var shakeoffsety = irandom_range(-shake, shake);
var text_area_left = 0;
var text_area_top = 0;
var text_area_width = 0;
var text_area_height = 0;

with (obj_dialoguer) {
	if (drawbox) {
		var boxwidth_real = 592;

		if (boxwidth != -1)
			boxwidth_real = boxwidth;

		var sidemod = side * 310;
		var leftoffset = 60;

		if (!global.pause_plat) {
			if (global.fc != 0) {
				if (other.facelerp == -1)
					other.facelerp = 1;
				else
					other.facelerp = scr_approach(other.facelerp, 1, 0.1);
			} else if (other.facelerp == -1) {
				other.facelerp = 0;
			} else {
				other.facelerp = scr_approach(other.facelerp, 0, 0.1);
			}

			other.facelerp = 0;
		}

		leftoffset += (58 * f * other.facelerp);
		text_area_left = xxx + 24 + leftoffset + shakeoffsetx;
		text_area_top = yyy + 2 + sidemod + 30 + shakeoffsety;
		text_area_width = boxwidth_real - 60 - leftoffset;
		text_area_height = (60 + (36 * boxheight)) - 40 - 2;
	}

	rendered = true;
	break;
}

if (!rendered) {
	with (obj_dialoguer_plat) {
		if (drawbox && !_paused_invisible) {
			var sidemod = side * 380;

			if (small)
				sidemod += (50 * side);

			var hei = 100;

			if (side == 1 && (obj_darkcontroller.charcon == 1 || small))
				sidemod = sidemod - 50;

			var leftoffset = 60;

			if (!global.pause_plat) {
				if (myface != -4) {
					if (other.facelerp == -1)
						other.facelerp = 1;
					else
						other.facelerp = scr_approach(other.facelerp, 1, 0.1);
				} else if (other.facelerp == -1) {
					other.facelerp = 0;
				} else {
					other.facelerp = scr_approach(other.facelerp, 0, 0.1);
				}

				other.facelerp = 0;
			}

			leftoffset += (58 * f * other.facelerp);
			text_area_left = xxx + leftoffset + shakeoffsetx;
			text_area_top = yyy + sidemod + 10 + shakeoffsety;
			text_area_width = 580 - leftoffset;
			text_area_height = hei - 20;
		}

		rendered = true;
		break;
	}
}

if (can_exist_by_itself && !rendered) {
	var _side = 1;
	var _sidemod = _side * 380;
	var _small = false;

	if (_small)
		_sidemod += (50 * _side);

	var _hei = 100;

	if (_side == 1 && (obj_darkcontroller.charcon == 1 || _small))
		_sidemod = _sidemod - 50;

	var leftoffset = 60;

	if (!global.pause_plat) {
		if (facelerp == -1)
			facelerp = 0;
		else
			facelerp = 0;
	}

	leftoffset += (116 * facelerp);
	var _xxx = camerax();
	var _yyy = cameray();
	var xx = _xxx + leftoffset + shakeoffsetx;
	var yy = _yyy + _sidemod + 10 + shakeoffsety;
	var x2 = ((_xxx + 640) - 60) + shakeoffsetx;
	var y2 = ((_yyy + _sidemod + _hei) - 10) + shakeoffsety;
	draw_set_color(c_black);
	draw_set_alpha(0.7);
	draw_rectangle(_xxx, _yyy + 2 + _sidemod, _xxx + 640, _yyy + 2 + _sidemod + _hei + 40, false);
	draw_set_color(c_white);
	draw_set_alpha(1);
	text_area_left = xx;
	text_area_top = yy;
	text_area_width = x2 - xx;
	text_area_height = y2 - yy;
	rendered = true;
}

var ww = surface_get_width(text_surface) * 4;
var hh = surface_get_height(text_surface) * 4;

if (ww > text_area_width) {
	var factor = text_area_width / ww;
	ww *= factor;
	hh *= factor;
}

if (hh > text_area_height) {
	var factor = text_area_height / hh;
	ww *= factor;
	hh *= factor;
}

var x1 = (text_area_left + (0.5 * text_area_width)) - (0.5 * ww);
var y1 = (text_area_top + (0.5 * text_area_height)) - (0.5 * hh);
draw_surface_stretched_ext(text_surface, x1, y1, ww, hh, colblend, 1);
