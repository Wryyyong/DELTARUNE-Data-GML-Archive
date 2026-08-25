var li = ds_list_create();
instance_place_list(x, y, target_object, li, false);

for (var i = 0; i < ds_list_size(li); i++) {
	ds_list_find_value(li, i).__silhouette = silhouette;
	ds_list_find_value(li, i).__sil_image_speed = silhouette_image_speed;
	ds_list_find_value(li, i).__sil_image_index = 0;
}
