if (!walking || stalled) {
	if (__speedmem == 0)
		__speedmem = hspeed + vspeed;

	hspeed = 0;
	vspeed = 0;
	alarm[0] = stamprate;
	exit;
}

if (__speedmem != 0) {
	if (vertical)
		vspeed = __speedmem;
	else
		hspeed = __speedmem;

	__speedmem = 0;
}

if (special) {
	hspeed = 0;
	vspeed = 0;
	var diff = abs(obj_mainchara.x - 20 - last_step_pos);

	if (diff > 40 && obj_mainchara.x <= xstart) {
		x = obj_mainchara.x - 20;
	} else {
		alarm[0] = stamprate;
		exit;
	}
}

last_step_pos = x;
var stamp = instance_create_depth(x + (0.5 * sprite_width), (y + sprite_height) - 20, depth, obj_foxstamp);
count++;

if (vertical)
	stamp.paw_frame = 4 + (2 * sign(vspeed));
else
	stamp.paw_frame = 2 - (2 * sign(hspeed));

if (count > stompcount) {
	count = 0;

	if (vertical)
		scr_delay_var("vspeed", -vspeed, stamprate);
	else
		scr_delay_var("hspeed", -hspeed, stamprate);

	hspeed = 0;
	vspeed = 0;
	alarm[0] = stamprate * 2;
	stamp.change = stamprate;
} else {
	alarm[0] = stamprate;
}
