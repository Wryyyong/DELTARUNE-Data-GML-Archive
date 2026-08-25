var yy = y - _neck_height;
draw_sprite_part(spr_npc_prisoner_dog_lesser, 0, 0, 0, sprite_get_width(spr_npc_prisoner_dog_lesser), 17, x, yy);
draw_set_color(#FFE7BD);
d_rectangle(x + 4 + 1, yy + 17, x + 4 + 1 + 9, yy + 17 + _neck_height, false);
draw_set_color(c_black);
d_rectangle(x + 4, yy + 17, x + 4, yy + 17 + _neck_height, false);
d_rectangle(x + 4 + 9 + 2, yy + 17, x + 4 + 9, yy + 17 + _neck_height, false);
draw_set_color(c_white);
draw_sprite_part(spr_npc_prisoner_dog_lesser, 0, 0, 17, sprite_get_width(spr_npc_prisoner_dog_lesser), sprite_get_height(spr_npc_prisoner_dog_lesser), x, yy + 17 + _neck_height);
