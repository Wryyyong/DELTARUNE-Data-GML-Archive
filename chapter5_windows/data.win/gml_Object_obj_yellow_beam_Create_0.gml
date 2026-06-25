origin_x = x;
origin_y = y;
goal_x = x;
goal_y = y;
width = 8;
width_goal = 0;
circle_width = 24;
circle_lifetime = 20;
beam_lifetime = 5;
color = c_black;
size_multiply = 1;
size_counter = 0;
r = 255;
g = 255;
b = 255;
timer = 0;

function setup(arg0, arg1, arg2, arg3, arg4, arg5, arg6, arg7, arg8) {
	origin_x = arg0;
	origin_y = arg1;
	goal_x = arg2;
	goal_y = arg3;
	width = arg4;
	width_goal = arg5;
	circle_width = arg6;
	beam_lifetime = arg7;
	circle_lifetime = arg8;
	beam_reduce = (width - width_goal) / beam_lifetime;
	color_reduce = 255 / circle_lifetime;
	circle_reduce = circle_width / circle_lifetime;
	alarm[0] = circle_lifetime;
	exit;
}
