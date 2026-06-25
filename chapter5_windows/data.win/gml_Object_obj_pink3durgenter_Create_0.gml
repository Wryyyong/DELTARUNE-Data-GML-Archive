event_inherited();
grazepoints = 2;
target = 4;
damage = 100;

if (i_ex(obj_pink_enemy))
	damage = obj_pink_enemy.damage;

element = 6;
active = 0;
destroyonhit = 0;
life_time = 0;
tunnel_lane_layer = 0;
radius = 128;
dir_add = 12;
var i = ceil(360 / dir_add);

repeat (ceil(360 / dir_add)) {
	i--;
	array_frame[i] = irandom(1);
}

pattern_time = 1;
backwards_momentum = 0;
