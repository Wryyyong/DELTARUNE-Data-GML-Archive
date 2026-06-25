generate_confetti_surfaces();
var _cx = camerax();
var _cy = cameray();
var _moveamt = (wind_speed / 30) * spd_multiplier;
xx += lengthdir_x(_moveamt, wind_direction);
yy += lengthdir_y(_moveamt, wind_direction);
draw_surface_tiled_ext(surf_confetti[(timer div 5) % animation_length], xx, yy, 2, 2, image_blend, image_alpha);
