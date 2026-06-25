var offset = lerp(0, 50, open_lerp);
draw_sprite_part_ext(spr_fcastle_bigdoor_doors, 0, offset, 0, 60 - offset, 140, x, y, image_xscale, image_yscale, image_blend, image_alpha);
draw_sprite_part_ext(spr_fcastle_bigdoor_doors, 1, 0, 0, 60 - offset, 140, x + 120 + (image_xscale * offset), y, image_xscale, image_yscale, image_blend, image_alpha);
draw_self();
