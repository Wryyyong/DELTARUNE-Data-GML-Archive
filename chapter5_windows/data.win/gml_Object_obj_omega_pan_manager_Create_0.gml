image_speed = 0;
image_xscale = 2;
image_yscale = 2;
obj_growtangle.sprite_index = spr_battlebg_round;
obj_growtangle.mask_index = spr_battlebg_round;
timer = -8;
angle_1 = 0;
angle_2 = -120;
angle_3 = 120;
angle_change = 0.5;
pan_distance = 140;
pan_distance_offset = 0;
pan_offset = 0;
px_1 = x + lengthdir_x(pan_distance, angle_1) + lengthdir_x(pan_offset, angle_1 - 90);
py_1 = y + lengthdir_y(pan_distance, angle_1) + lengthdir_y(pan_offset, angle_1 - 90);
px_2 = x + lengthdir_x(pan_distance, angle_2) + lengthdir_x(pan_offset, angle_2 - 90);
py_2 = y + lengthdir_y(pan_distance, angle_2) + lengthdir_y(pan_offset, angle_2 - 90);
px_3 = x + lengthdir_x(pan_distance, angle_3) + lengthdir_x(pan_offset, angle_3 - 90);
py_3 = y + lengthdir_y(pan_distance, angle_3) + lengthdir_y(pan_offset, angle_3 - 90);
pan_1 = instance_create(px_1, py_1, obj_omega_pan);
pan_2 = instance_create(px_2, py_2, obj_omega_pan);
pan_3 = instance_create(px_3, py_3, obj_omega_pan);
pan_list = ds_list_create();
ds_list_add(pan_list, pan_1, pan_2, pan_3);
ds_list_shuffle(pan_list);

update_pans = function() {
	pan_1.x = x + lengthdir_x(pan_distance, angle_1) + lengthdir_x(pan_offset, angle_1 - 90);
	pan_1.y = y + lengthdir_y(pan_distance, angle_1) + lengthdir_y(pan_offset, angle_1 - 90);
	pan_1.image_angle = point_direction(x + lengthdir_x(pan_distance, angle_1), y + lengthdir_y(pan_distance, angle_1), x, y) - 90;
	pan_2.x = x + lengthdir_x(pan_distance, angle_2) + lengthdir_x(pan_offset, angle_2 - 90);
	pan_2.y = y + lengthdir_y(pan_distance, angle_2) + lengthdir_y(pan_offset, angle_2 - 90);
	pan_2.image_angle = point_direction(x + lengthdir_x(pan_distance, angle_2), y + lengthdir_y(pan_distance, angle_2), x, y) - 90;
	pan_3.x = x + lengthdir_x(pan_distance, angle_3) + lengthdir_x(pan_offset, angle_3 - 90);
	pan_3.y = y + lengthdir_y(pan_distance, angle_3) + lengthdir_y(pan_offset, angle_3 - 90);
	pan_3.image_angle = point_direction(x + lengthdir_x(pan_distance, angle_3), y + lengthdir_y(pan_distance, angle_3), x, y) - 90;
};

update_pans();
