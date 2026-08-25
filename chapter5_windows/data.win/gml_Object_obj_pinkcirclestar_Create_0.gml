event_inherited();
target = 4;
damage = 100;
element = 6;
grazepoints = 2;
image_speed = 0;
image_index = 0;
angle[1] = 0;
angle[0] = 0;
angle_speed[1] = 4;
angle_speed[0] = 6;
var i = 3;

repeat (3) {
	i--;
	trail_x[i] = x;
	trail_y[i] = y;
}

life_time = 0;
image_alpha = 0;
tunnel_lane_layer = 0;
direction = random(360);
pattern_speed = choose(-1, 1) * (2 + random(4));
speed = 2;
