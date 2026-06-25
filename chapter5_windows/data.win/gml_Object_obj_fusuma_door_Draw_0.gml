if (is_culled)
	exit;

rem_color = image_blend;
var spr_door = __right_door_sprite;
var spr_door_left = __left_door_sprite;
sprite_index = __framesprite;

with (obj_battlealphaer)
	other.image_blend = merge_color(other.image_blend, c_black, battlealpha);

draw_self();

if (!destroyed) {
	draw_sprite_ext(spr_door_left, image_index, (x + (left_door_offset * image_xscale)) - (door_x * sprite_width), y + (fusuma_offset * image_yscale * door_scale), image_xscale, image_yscale * door_scale, image_angle, image_blend, image_alpha);
	draw_sprite_ext(spr_door, image_index, x + (right_door_offset * image_xscale) + (door_x * sprite_width), y + (fusuma_offset * image_yscale * door_scale), image_xscale, image_yscale * door_scale, image_angle, image_blend, image_alpha);

	if (!can_open)
		draw_sprite_ext(spr_fusuma_door_lock, 0, x + (0.5 * sprite_width), y + (0.5 * sprite_height), image_xscale, image_yscale, 0, image_blend, image_alpha);
}

if (is_elevator) {
	draw_sprite_ext(spr_fusuma_elevator_ui, 0, x + (30 * image_xscale), y + (28 * image_yscale), image_xscale, image_yscale, 180 * (1 - elevatorlerp), c_white, image_alpha);
	draw_sprite_ext(spr_fusuma_elevator_ui, 1, x + (30 * image_xscale), y + (28 * image_yscale), image_xscale, image_yscale, 0, c_white, image_alpha);
}

if (!can_open) {
}

image_blend = rem_color;
