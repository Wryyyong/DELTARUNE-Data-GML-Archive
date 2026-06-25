with (other) {
	if (!hit_check(other.id))
		exit;
}

hit = 1;

with (other)
	do_hbx_hit(-4, -1, 1.5 - ((0.5 * other.hp) / other.__max_hp));

hspeed = 0;
vspeed = 0;
spawn_hit_petals(8, point_direction(other.x, other.y, x, y), 1);
flash_hurt(16711935);
hp -= (1 + damage_multiplier);

if (hp <= 0) {
	instance_destroy();
	exit;
}

if (auraalph > 0)
	exit;

stun();
var struct = {
	image_angle_offset: 0,
	attached_object_struct: {
		image_angle: 90
	},
	attached_object_index: 123,
	trace_image_angle: false,
	nodelength: 20,
	ropecolor: 65535
};
bouncestring = instance_create_depth(x, y + 10, depth - 1, obj_plat_stringed_object, struct);

with (bouncestring) {
	ropefade = false;
	y_plat_offset = other.y - other.ystart;
	add_force(8, 6);
}

bouncestring.rope_active = true;
bouncestring.y = ystart + 10;
