burst += 1;
draw_sprite_ext(spr_ghostburst_outline, 0, xstart + 9, ystart + 9, 0.6 + burst, 1 + (burst / 2), 0, c_white, 0.8 - (burst / 12));
draw_sprite_ext(spr_ghostburst_outline, 0, xstart + 9, ystart + 9, 0.6 + (burst / 1.5), 1 + (burst / 3), 0, c_white, 1 - (burst / 12));
draw_sprite_ext(spr_ghostburst_outline, 0, xstart + 9, ystart + 9, 0.6 + (burst / 2.5), 1 + (burst / 5), 0, c_white, 1.2 - (burst / 12));

if (burst > 20)
	instance_destroy();
