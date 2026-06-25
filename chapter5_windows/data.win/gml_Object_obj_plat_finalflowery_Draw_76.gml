predraw_x = x;
predraw_y = y;

if (!i_ex(obj_plat_player))
	exit;

var limited = false;

if (global.pause_plat || obj_plat_player.targetmode)
	limited = true;

if (shake > 0 && !limited) {
	x += irandom_range(-shake, shake);
	shake--;
}

if (!limited)
	sinertimer++;

var yy = y;
y += (sin(sinertimer / 5) * sineramp * 6);

if (qte_prompt_state < 2) {
	hsvslider += 0.3;

	if ((sinertimer % 2) == 1 && !limited) {
		var _col = make_color_hsv(((hsvslider / 14) * 255) % 255, 255, 255);
		var _afim = scr_afterimage_monochrome(_col, true);

		with (_afim) {
			scr_lerpvar("image_xscale", image_xscale, image_xscale * 1.2, 4);
			scr_lerpvar("image_yscale", image_yscale, image_yscale * 1.2, 4);
		}

		_afim.depth = depth + 100;
		_afim.hspeed = -10;
		_afim.fadespeed = 0.2;
		_afim.image_alpha = 0.5;
	}

	if (i_ex(hurtflash)) {
		hurtflash.x = x;
		hurtflash.y = y;
		hurtflash.image_xscale = image_xscale;
		hurtflash.image_yscale = image_yscale;
		hurtflash.depth = depth - 1;
	}
}
