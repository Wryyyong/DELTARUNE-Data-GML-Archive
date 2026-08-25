var _life = life_time / max(1, life_time_max);
var _dist = lengthdir_x(distance, 330 + (120 * _life));
draw_sprite_ext(sprite_index, -1, x + lengthdir_x(_dist, direction), y + lengthdir_y(_dist, direction), 2, 2, 0, c_white, _life);
