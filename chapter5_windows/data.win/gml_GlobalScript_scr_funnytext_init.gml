function scr_funnytext_init() {
	global.writerobj[argument0] = obj_funnytext;
	global.writerobjx[argument0] = argument1;
	global.writerobjy[argument0] = argument2;
	global.writerimg[argument0] = argument3;
	global.writerobjsettinga[argument0] = argument4;
	global.writerobjsettingb[argument0] = argument5;
}

function scr_funnytext_init_sounds() {
	global.funnytext_sounds = [scr_funnytext_new_sound(snd_ftext_bounce, [spr_funnytext_dump_her])];
}

function scr_funnytext_get_sound(arg0) {
	if (!variable_global_exists("funnytext_sounds"))
		scr_funnytext_init_sounds();

	var sound_file = -4;

	for (var i = 0; i < array_length(global.funnytext_sounds); i++) {
		var sprite_list = global.funnytext_sounds[i][1];

		for (var j = 0; j < array_length(sprite_list); j++) {
			var sprite = scr_84_get_sprite(sprite_list[j]);

			if (arg0 != sprite)
				continue;

			sound_file = global.funnytext_sounds[i][0];
			break;
		}

		if (sound_file != -4)
			break;
	}

	return sound_file;
}

function scr_funnytext_new_sound(arg0, arg1) {
	var sound_file = arg0;
	var sprite_list = [];

	for (var i = 0; i < array_length(arg1); i++)
		sprite_list[array_length(sprite_list)] = sprite_get_name(arg1[i]);

	var funnytext_sound = [];
	funnytext_sound[0] = sound_file;
	funnytext_sound[1] = sprite_list;
	return funnytext_sound;
}
