stem_bend_level = clamp(stem_bend_level, 0, 4);
var sbd = stem_bend_direction;

if (boost_timer > (boost_duration + 8))
	sbd = -sbd;

var stem_level_offset = 0;
var stemsprite = 2814;

if (boosting_up) {
	stemsprite = 7999;
	stem_level_offset = -1;
}

draw_sprite_ext(stemsprite, stem_bend_level + stem_level_offset, stem_x, stem_y, image_xscale * sbd, image_yscale, 0, image_blend, image_alpha);

if (boost_timer > 0)
	sprite_index = spr_pinwheel_head_spin;
else
	sprite_index = spr_pinwheel_head;

draw_self();
