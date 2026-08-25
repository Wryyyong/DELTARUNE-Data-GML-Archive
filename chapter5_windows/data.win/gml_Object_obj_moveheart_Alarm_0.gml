x = distx;
y = disty;

if (orange == true)
	instance_create_depth(x, y, -99999999, obj_flowery_act_menu_heart);
else if (!i_ex(obj_heart))
	instance_create(x, y, obj_heart);

instance_destroy();
