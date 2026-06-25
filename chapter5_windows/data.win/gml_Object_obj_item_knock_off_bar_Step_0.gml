if (!i_ex(obj_mainchara))
	exit;

shadow.image_alpha = image_alpha * 0.5;
shadow.x = x + 60;

if (image_alpha <= 0)
	exit;

trigger.x = x + (image_xscale * 50);

if (obj_mainchara.y < y)
	trigger.y = y + trigger_y_pos_top;
else if (obj_mainchara.y > (y + 120))
	trigger.y = y + trigger_y_pos_bottom;

if ((obj_mainchara.holding_item != -4 && obj_mainchara.holding_item.object_index != obj_dw_garden_secretfox) || can_knock_off) {
	var meet = false;

	with (obj_mainchara)
		meet = place_meeting(x, y, other.trigger);

	if (meet) {
		var can = obj_mainchara.holding_item;

		if (can != -4) {
			var xloc = obj_mainchara.x + (0.5 * obj_mainchara.sprite_width);
			var yloc = obj_mainchara.y - 10;
			can.x = xloc;
			can.y = yloc;

			if (set_sprite) {
				if (can.sprite_index == spr_wateringcan)
					can.sprite_index = spr_wateringcan_centered;
				else
					can.sprite_index = spr_wateringcan_big_centered;
			}

			obj_mainchara.holding_item = -4;

			with (can)
				event_user(1);
		}

		with (instance_create(obj_mainchara.x + (0.5 * obj_mainchara.sprite_width), obj_mainchara.y - 20, obj_marker)) {
			sprite_index = spr_dogcar_hit;
			scr_darksize();
			scr_doom(self, 3);
			snd_play(snd_punchweak);
			snd_play(snd_fall);
		}

		on_knock_away(can);
	}
}
