if (watering_cans)
	exit;

if (pickup_cooldown > 0)
	exit;

if (obj_mainchara.holding_item != -4)
	exit;

pickup_cooldown = 2;

if (can_interact)
	event_inherited();

if (instance_exists(shroom))
	shroom.targeted = false;

with (x_lerp)
	instance_destroy();

with (y_lerp)
	instance_destroy();
