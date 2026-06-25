event_inherited();
con = 0;
timer = 0;
hook = -4;
init = 0;
parallaxer = 0;
entity_gravity = 0;
physics = 0;
phase = random_range(0, 1);
startdepth = 0;
blockedlerp = 0;
windimmune = true;
is_background = false;
weighed_down = false;
weight = 0;
hook_depth_init = false;
true_windspeed = 0;
true_winddir = 0;
reference_y = ystart;
anchor_y = y;
slump_y_off = 0;
slump_timer = -1;
was_slumped = false;
controller = -4;
drop_speed = 0;
image_speed = 0;
image_index = 1;
bullet_instance = -4;

if (carrying_bullet_sprite != -4) {
	bullet_instance = instance_create(x, y, obj_plat_bulletred);
	bullet_instance.sprite_index = carrying_bullet_sprite;
	bullet_instance.damage = 10;
	bullet_instance.despawn_in_ow_mode = false;
	bullet_instance.neutralizable = true;
}
