depth = 890;
alpha = 0;
timer = irandom_range(0, 600);
color_timer = irandom_range(0, 600);
merge_value = 0;
rainbow_index = light_offset;
visible = false;

if (!instance_exists(obj_festival_bulb_manager))
	instance_create_depth(0, 0, depth, obj_festival_bulb_manager);
