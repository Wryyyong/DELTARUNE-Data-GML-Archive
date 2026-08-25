event_inherited();
usable = 1;

if (instance_exists(obj_dw_garden_aquadash))
	sprite_index = spr_torigate_perspective_dark;

if (instance_exists(obj_dw_garden_aquadash_plat))
	sprite_index = spr_torigate_perspective_dark_tall;

if (instance_exists(obj_dw_cliff_finaldash))
	sprite_index = spr_torigate_perspective_flipped;

con = 0;

if (small_gate) {
	vertical_offset_mult = 0.5;
	sprite_index = spr_torigate_perspective_small;
}
