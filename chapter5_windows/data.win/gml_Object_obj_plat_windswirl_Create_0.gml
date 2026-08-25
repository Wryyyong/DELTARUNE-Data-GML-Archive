points = [];
timer = 0;
timermax = random_range(50, 60);
widspeed = random_range(0.05, 0.12);
maxalpha = 0.4;
wid = 1;
wave_offset = random_range(0, 2 * pi);
depth = 50000;
speed = random_range(3, 4);
last_speed = -4;
freq = random_range(0.1, 0.2);
amp = random_range(1.5, 2.7);
vertlist = [];

add_points = function(arg0) {
	array_push(points, [x, y, arg0, direction]);
};

add_points(1);
