if (con == 1)
	exit;

if (!can_interact)
	exit;

if (con == 5)
	exit;

if (frozen)
	exit;

if (pickup_cooldown > 0)
	exit;

if (!visible)
	exit;

if (obj_mainchara.holding_item != -4)
	exit;

pickup_cooldown = 2;
event_inherited();

with (x_lerp)
	instance_destroy();

with (y_lerp)
	instance_destroy();
