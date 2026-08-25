init = 0;
lit_panels = 0;
sound_panels = 0;
total_panels = 0;
floortex = -4;
scr_platswap_init();
all_panels = ds_list_create();

light_up = function() {
	lit_panels++;

	if (lit_panels == total_panels) {
		for (var i = 0; i < ds_list_size(all_panels); i++) {
			ds_list_find_value(all_panels, i).image_blend = ds_list_find_value(all_panels, i).goalblend;
			ds_list_find_value(all_panels, i).painting = painting_on_completion;
			ds_list_find_value(all_panels, i).img_idx = 1;
		}

		snd_play(snd_sparkle_glock);
		event_user(10);
	}
};

play_sound = function() {
	sound_panels++;
	snd_play(snd_metalhit, 1, 0.8 + (0.05 * sound_panels));
};

if (painting_on_completion == -4)
	painting_on_completion = painting_sprite;
