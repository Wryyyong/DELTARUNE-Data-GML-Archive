event_inherited();
actor = [];
offset = [];
count = 0;
autoDepth = true;
groupDepth = false;
active = false;
reinit = false;

function add_actor(arg0, arg1 = 0, arg2 = 0) {
	actor[count] = arg0;
	offset[count] = new Vector2(arg1, arg2);
	count++;
}
