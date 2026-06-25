ds_list_destroy(bullet_list_top);
ds_list_destroy(bullet_list_mid);
ds_list_destroy(bullet_list_bot);

with (obj_blue_enemy)
	visible = true;

with (image)
	instance_destroy();
