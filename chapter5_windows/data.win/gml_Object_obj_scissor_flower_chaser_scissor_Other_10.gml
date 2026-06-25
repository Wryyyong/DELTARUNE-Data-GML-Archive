if (held || frozen)
	exit;

if (!is_fox)
	exit;

if (pickup_cooldown > 0)
	exit;

if (obj_mainchara.holding_item != -4)
	exit;

pickup_cooldown = 2;
held = true;
snd_play(snd_item);

if (i_ex(obj_mainchara))
	obj_mainchara.holding_item = self;
