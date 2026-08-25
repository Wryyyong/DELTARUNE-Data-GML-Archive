scr_setup_wind(-1, 180);

with (obj_border_controller)
	show_border();

if (global.lang == "ja") {
	var bg_marker = scr_dark_marker(150, 14, spr_flowershop_ja);
	bg_marker.depth = 1005390;
	bg_marker.image_speed = 1;
}
