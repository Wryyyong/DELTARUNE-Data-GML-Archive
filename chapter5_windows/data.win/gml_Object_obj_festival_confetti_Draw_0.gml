generate_confetti_surfaces();
var _cx = camerax();
var _cy = cameray();
var _moveamt = (timer / 30) * wind_speed;
var _x = lengthdir_x(_moveamt, wind_direction);
var _y = lengthdir_y(_moveamt, wind_direction);
draw_surface_tiled(surf_confetti[(timer div 5) % animation_length], _x, _y);
