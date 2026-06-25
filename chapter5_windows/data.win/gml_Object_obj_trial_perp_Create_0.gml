enum UnknownEnum {
	Value_0,
	Value_1,
	Value_2,
	Value_3,
	Value_4,
	Value_5
}

anchor_x = x;
anchor_y = y;
testimony_y = y;
active = false;
do_move = true;
timer = 0;
flash = 0;
perp_index = 0;
trial_index = 0;

perp_init = function(arg0) {
	switch (arg0) {
		case UnknownEnum.Value_0:
			sprite_index = spr_aqua_walk_down;
			break;

		case UnknownEnum.Value_1:
			sprite_index = spr_seth_walk_down;
			break;

		case UnknownEnum.Value_2:
			sprite_index = spr_enemy_green_walk;
			break;

		case UnknownEnum.Value_3:
			sprite_index = spr_blue_poses;
			image_index = 2;
			depth = obj_blue_enemy.depth;
			break;

		case UnknownEnum.Value_4:
			sprite_index = spr_yellow_walk_down;
			depth = obj_yellow_enemy.depth;
			break;

		case UnknownEnum.Value_5:
			sprite_index = spr_flowery_idle;
			break;
	}

	image_speed = 0;
	scr_darksize();
	var w = (sprite_get_width(sprite_index) - sprite_get_xoffset(sprite_index)) * 2;
	var h = (sprite_get_height(sprite_index) - sprite_get_yoffset(sprite_index)) * 2;
	x -= (w * 0.5);
	y -= h;
	original_sprite = sprite_index;
	original_index = image_index;
	original_speed = image_speed;
	anchor_x = x;
	anchor_y = y;
	testimony_y = y + 16;
	perp_index = arg0;
	trial_index = obj_yellow_trial_manager.trial_id;
};

perp_reset = function() {
	sprite_index = original_sprite;
	image_index = original_index;
	image_speed = original_speed;
	image_xscale = 2;
	image_yscale = 2;
	x = anchor_x;
	timer = 0;
};

testimony_balloon = function() {
	var h = (sprite_get_height(sprite_index) - sprite_get_yoffset(sprite_index)) * 2;
	var _offset = 0;

	if (perp_index == UnknownEnum.Value_4 && trial_index == 0)
		_offset = 40;

	switch (perp_index) {
		case UnknownEnum.Value_0:
			global.typer = 50;
			break;

		case UnknownEnum.Value_1:
			global.typer = 50;
			break;

		case UnknownEnum.Value_2:
			global.typer = 50;
			break;

		case UnknownEnum.Value_3:
			global.typer = 50;
			break;

		case UnknownEnum.Value_4:
			global.typer = 50;
			break;

		case UnknownEnum.Value_5:
			global.typer = 50;
			break;
	}

	if (perp_index != UnknownEnum.Value_2 && perp_index != UnknownEnum.Value_5) {
		msgset(0, obj_yellow_trial_manager.trial_array[obj_yellow_trial_manager.trial_id].testimony[perp_index]);
		new_balloon = scr_enemyblcon(xstart, (ystart - h) + _offset, 13);
		new_balloon.depth = -500;
	}
};
