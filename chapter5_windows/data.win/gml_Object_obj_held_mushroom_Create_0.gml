event_inherited();
can_interact = true;
con = 0;
init = 0;
timer = 0;
held = false;
pickup_cooldown = 0;
x_lerp = -4;
y_lerp = -4;
lastx = 0;
lasty = 0;
fox_x = 0;
fox_y = 0;
frozen = false;
collision = instance_create(x, y, obj_solidblocksized);
has_summoned_the_sun = false;

on_press = function() {
	if (con == 1)
		exit;

	if (con == 5)
		exit;

	if (!held)
		exit;

	if (pickup_cooldown > 0)
		exit;

	pickup_cooldown = 2;
	event_user(1);

	if (global.facing == 1) {
		anchor_x = obj_mainchara.bbox_right + 32;
		anchor_y = obj_mainchara.bbox_bottom - 20;
	}

	if (global.facing == 0) {
		anchor_x = obj_mainchara.x + (0.5 * obj_mainchara.sprite_width);
		anchor_y = obj_mainchara.bbox_bottom + 4;
	}

	if (global.facing == 3) {
		anchor_x = obj_mainchara.bbox_left - 32;
		anchor_y = obj_mainchara.bbox_bottom - 20;
	}

	if (global.facing == 2) {
		anchor_x = obj_mainchara.x + (0.5 * obj_mainchara.sprite_width);
		anchor_y = obj_mainchara.bbox_bottom - 60;
	}

	anchor_y += 20;
	lastx = x;
	lasty = y;
	scr_jump_to_point(anchor_x, anchor_y, 12, 6);
	con = 100;
	timer = 0;
	global.interact = 1;

	if (held)
		snd_play(snd_item);
	else
		snd_play(snd_fall, 0.9, 1);
};
