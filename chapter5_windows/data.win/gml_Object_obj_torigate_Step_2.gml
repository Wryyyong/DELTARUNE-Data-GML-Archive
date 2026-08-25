var yscale = array_get(scr_platswap_yscale(), 0);
image_index = lerp(0, sprite_get_number(sprite_index) - 1, yscale + 0.2);

if (visible) {
	with (back_spr) {
		image_index = other.image_index;
		y = other.y;
		var aquaplat = instance_exists(obj_dw_garden_aquadash_plat);

		if (image_index < 1 && !aquaplat)
			scr_depth(self, -540);
		else if (other.ground != -4)
			depth = other.ground.depth - 10;
	}
}

if (y == y_ow)
	scr_depth_alt(self, 0);
else
	depth = 1900;

if (yscale >= 0.9 && i_ex(obj_plat_player) && obj_plat_player.x > (top_wall.x + 4))
	depth = 2900;

if (x < -32 && die_offscreen)
	instance_destroy();

top_wall.x = x + 16;

if (instance_exists(obj_dw_cliff_finaldash))
	top_wall.x -= 40;

top_wall.y = y - 196;

if (instance_exists(obj_dw_garden_aquadash_plat))
	top_wall.y = y - 1000;

top_wall.image_xscale = 0.5;
top_wall.image_yscale = 1.35;
