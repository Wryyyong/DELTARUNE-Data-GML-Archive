enum UnknownEnum {
	Value_0
}

var last_seg = self;
image_speed = 0;
scr_platswap_init(self, 2);
scr_darksize();
init = false;
lerper = 0;
fallspeed = 0.025;
timer = 0;
hook = -4;
position_lerp = 0;
y_ow = 0;
y_plat = 0;
y_offset = 0;
last_y_offset = 0;
y_offset_lerp = 0;
y_offset_target = 0;
original_blend = image_blend;
darker = false;
scr_plat_set_group(UnknownEnum.Value_0, true);

if (instance_exists(obj_dw_cliff_twirlflowerwind)) {
	fallspeed = 0.035;
	darker = true;
}
