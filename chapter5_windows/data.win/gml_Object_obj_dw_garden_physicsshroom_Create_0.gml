fakeheight = 0;
fakegrav = 0.5;
fakeyspeed = 0;
rotation_speed = 0;
state = 0;
bounces = 0;
targeted = false;
destroy_on_overlap = false;

if (!i_ex(obj_concurrent_sound_manager))
	instance_create(0, 0, obj_concurrent_sound_manager);

dropshadow = instance_create(x, y, obj_marker);
dropshadow.depth = 990000;
dropshadow.sprite_index = spr_dropshadow;
dropshadow.image_alpha = 0.4;
