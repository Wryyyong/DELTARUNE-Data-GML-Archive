if (!init) {
	init = true;

	with (obj_flowery_towery) {
		other.startrotation = rotation;
		other.startheight = array_get(scr_cameraideal(obj_mainchara.x, obj_mainchara.y), 1) - 20 - 220;
	}

	with (obj_mainchara)
		fun = 1;
}

if (rotation_con == 0) {
	rotation_offset += 1;

	if (rotation_offset > -180)
		rotation_offset -= 360;
}

if (is_towery) {
	with (obj_flowery_towery) {
		rotation = other.startrotation + other.rotation_offset + (other.tower_angle * other.anglelerp);
		height = (-cameray() * 0.5) + 240 + other.startheight;

		with (pillars) {
			rotation = other.rotation;
			height = other.height;
		}
	}
}

camerax_set(0);
var _cy = cameray();

with (obj_climb_boostenemy)
	is_culled = y < (_cy - 40) || ((y - 480) + 40) > _cy;
