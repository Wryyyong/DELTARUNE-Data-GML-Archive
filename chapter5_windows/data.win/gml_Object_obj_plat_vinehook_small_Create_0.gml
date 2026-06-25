enum UnknownEnum {
	Value_0
}

var last_seg = self;
image_speed = 0;
scr_platswap_init(self, 2);
scr_darksize();
init = false;
lerper = 0;
timer = 0;
hook = -4;
position_lerp = 0;
y_ow = 0;
y_plat = 0;
y_offset = 0;
last_y_offset = 0;
y_offset_lerp = 0;
y_offset_target = 0;
retreat_timer = 0;
retreat_state = 0;

if (retreats) {
	sprite_index = spr_plat_brittle_hook;
	y -= 40;
}

scr_plat_set_group(UnknownEnum.Value_0, true);

recover = function() {
	retreat_state = 0;
	retreat_timer = 0;

	with (hook) {
		_act.blocked = false;
		_act.active = true;

		if (_actsu != -4)
			_actsu.blocked = false;
	}

	with (hook)
		image_index = 0;
};
