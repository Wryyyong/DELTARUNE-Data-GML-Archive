child[3] = -4;
child[0] = -4;
child[1] = -4;
child[2] = -4;
draw_connection[3] = true;
draw_connection[0] = true;
draw_connection[1] = true;
draw_connection[2] = true;
darkify = 0;
dest_x = x;
dest_y = y;
doki_delay = 0;
doki_backup_node = -4;
act_to_change = -4;
hp = 0;
pulse = -1;
pulse_length = 156;
checkpoint = 0;

function fnc_make_node(arg0, arg1) {
	child[arg0] = instance_create_depth(x + lengthdir_x(arg1, arg0 * 90), y + lengthdir_y(arg1, arg0 * 90), depth, obj_pinknode);
	return child[arg0];
}
