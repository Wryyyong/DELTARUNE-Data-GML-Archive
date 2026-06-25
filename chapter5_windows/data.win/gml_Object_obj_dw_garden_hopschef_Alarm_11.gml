alarm[11] = 6;
alarm[10] = -1;

with (platforming_bread)
	alarm[10] = -1;

if (platformmode == 0) {
	cs = instance_create(bread.x + 120 + random(10), bread.y + 36 + random(4), obj_cakesmoke);
	cs.depth = depth;
}
