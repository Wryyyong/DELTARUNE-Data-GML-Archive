draw_sprite_ext(spr_dog_balloon_shadow, 0, x, y, 2, 2, 0, #582A61, 0.8);

if (facing == 0)
	draw_sprite_ext(dogsprite, 0, x, (y - 124 - 6 - fakey) + (sin(siner / 8) * floatrate), 2, 2, 0, c_white, 1);
else
	draw_sprite_ext(dogsprite, 0, x + 58, (y - 124 - 6 - fakey) + (sin(siner / 8) * floatrate), -2, 2, 0, c_white, 1);
