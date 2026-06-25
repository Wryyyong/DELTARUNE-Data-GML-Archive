var xs = image_xscale;
event_inherited();
image_xscale = xs;
performs_culling_checks = true;
cull_buffer = 66 * image_xscale;
neutralizable = true;
image_yscale = 1;
depthinit = 0;
_startsides = sides;
damage = 30;
is_onscreen = false;
should_draw_circle = sides > 0;
timer = 0;
var ii = 0;

repeat (sides - 1) {
	ii++;
	image_angle += (360 / sides);
	var struc = {
		sides: 0
	};
	_copy = instance_create_depth(x, y, depth + 1, object_index, struc);

	with (_copy) {
		image_xscale = other.image_xscale;
		image_yscale = other.image_yscale;
		sprite_index = other.sprite_index;
		visible_outside_fusuma = other.visible_outside_fusuma;
		rotation_speed = other.rotation_speed;
		neutralizable = other.neutralizable;
		despawn_in_ow_mode = other.despawn_in_ow_mode;
		image_speed = other.sides;
		image_angle = (360 / other.sides) * ii;
	}
}

if (sides == 0) {
	sides = image_speed;
	image_speed = 0;
}

image_angle += (360 / sides);
