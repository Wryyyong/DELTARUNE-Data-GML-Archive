var o1 = organikk1.marker;
var o2 = organikk2.marker;

with (o1) {
	draw_sprite_ext(spr_npc_organik_blue, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, 1);
	draw_sprite_ext(spr_npc_organik, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, other.o1red);
}

with (o2) {
	draw_sprite_ext(spr_npc_organik_blue, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, 1);
	draw_sprite_ext(spr_npc_organik, image_index, x, y, image_xscale, image_yscale, image_angle, image_blend, other.o2red);
}
