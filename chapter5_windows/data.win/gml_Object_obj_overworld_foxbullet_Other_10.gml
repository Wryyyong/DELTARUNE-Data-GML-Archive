if (pickup_cooldown > 0)
	exit;

if (!is_fox)
	exit;

if (obj_mainchara.holding_item != -4)
	exit;

pickup_cooldown = 2;
event_inherited();
can_transform = 99;
__silhouette = 1472;
skipdepth = false;
