overlay = scr_marker(-10, -10, spr_whitepx_10);
overlay.image_xscale = (room_width / 10) + 2;
overlay.image_yscale = (room_height / 10) + 2;
overlay.image_blend = merge_color(c_black, c_navy, 0.5);
overlay.image_alpha = 0.4;
overlay.depth = 990;
var light_x_pos = 106;
var light_x_interval = 20;
var light_colors = [16558306, 16754566, 16775556, 60665, 10615039, 8891647, 12386222];
var light_objects = [instance_create_depth(light_x_pos, 0, 6000, obj_flowershop_hanging_light), instance_create_depth(light_x_pos, -20, 6010, obj_flowershop_hanging_light), instance_create_depth(light_x_pos + light_x_interval, -30, 6010, obj_flowershop_hanging_light), instance_create_depth(light_x_pos + (light_x_interval * 2) + 10, -30, 6010, obj_flowershop_hanging_light), instance_create_depth(light_x_pos + (light_x_interval * 3) + 20, -30, 6010, obj_flowershop_hanging_light), instance_create_depth(light_x_pos + (light_x_interval * 4) + 20, -20, 6010, obj_flowershop_hanging_light), instance_create_depth(light_x_pos + (light_x_interval * 4) + 20, 0, 6000, obj_flowershop_hanging_light)];

for (var i = 0; i < array_length(light_colors); i++) {
	var light = light_objects[i];
	light.set_color(light_colors[i]);
}

if (global.plot < 560) {
	if (scr_litemcheck(19) == 1)
		scr_litemremove(19);

	var lwf01_event = instance_create(0, 0, obj_ch5_LWF01);
}
