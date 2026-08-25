with (obj_sourdough_table)
	other.depth = depth - 1;

var yscale = scr_platswap_yscale();
force_yplat = true;
y_plat = y_ow + 170;
y = y_plat;
sprite_index = (yscale[0] > 0.5) ? spr_sourdough_plat : spr_sourdough;
siner++;

if (obj_dw_garden_hopschef.bread.enhanced)
	image_blend = merge_color(c_white, c_yellow, 0.5 - (abs(sin(siner / 15)) * 0.5));
else
	image_blend = c_white;

with (obj_dw_garden_hopschef) {
	if (hopgamecon > 0 && hopgamecon < 5)
		other.darker = scr_approach(other.darker, 1, 0.1);
	else
		other.darker = scr_approach(other.darker, 0, 0.1);
}

image_blend = merge_color(image_blend, c_black, 0.35 * darker);
