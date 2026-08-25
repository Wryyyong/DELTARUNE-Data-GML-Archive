var _flag = global.fe;
_flag = min(_flag, array_length(sprites) - 1);
sprite_index = sprites[_flag][0];

if (sprite_index != swas)
	show_debug_message_concat("sprite changed!");

swas = sprite_index;

if (silhouette || (instance_exists(obj_writer) && global.typer == 97 && global.fe != 0)) {
	if (silhouette || visi || obj_writer.formatted != 0) {
		if (!visi)
			show_debug_message_concat("became visible!");

		visi = true;

		if (sprites[_flag][3] == false && (silhouette || obj_writer.halt > 0)) {
			if (sprites[_flag][4] != -1) {
				sprite_index = sprites[_flag][4];
				playing = true;
				image_speed = anim_spd;
			} else {
				playing = false;
				image_index = sprites[_flag][1];
				image_speed = 0;
			}
		} else {
			if (playing == false)
				image_index = sprites[_flag][1];

			playing = true;
			image_speed = anim_spd;
		}
	}
} else {
	playing = false;
	visi = false;
}

if (sweat && visi) {
	if (playing)
		sweat_index = min(sweat_index + anim_spd, 2);
	else
		sweat_index = 2;
} else {
	sweat_index = -2;
}

tailwag = sprites[_flag][2];

if (tailwag)
	tail_index = scr_wrap(tail_index + anim_spd, 0, 11);

crying = sprites[_flag][5];

if (crying)
	cry_index = scr_wrap(cry_index + anim_spd, 0, 2);

var _wave = 0;
var _xadj = 0;
image_xscale = 2;

if (sprite_index == spr_pinkspeaker_cry || sprite_index == spr_pinkspeaker_overjoyed) {
	_wave = scr_wave(0, 10, 0.4, 0);
	image_xscale = (scr_wave(0, 2, 1.5, 0) > 1) ? -2 : 2;
	_xadj = (image_xscale < 0) ? abs(sprite_width) : 0;
}

if (visi && !i_ex(obj_battlecontroller)) {
	if (tailwag)
		draw_sprite_ext(spr_pinkspeaker_tail, tail_index, x + 2, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);

	draw_sprite_ext(sprite_index, image_index, x + _xadj, y + _wave, image_xscale, image_yscale, image_angle, image_blend, image_alpha);

	if (sweat && sweat_index >= 0)
		draw_sprite_ext(spr_pinkspeaker_sweatdrop, sweat_index, x, y, image_xscale, image_yscale, image_angle, image_blend, image_alpha);

	if (crying)
		draw_sprite_ext(spr_pinkspeaker_tears, cry_index, x - 2, y + 40, image_xscale, image_yscale, image_angle, image_blend, image_alpha);
}
