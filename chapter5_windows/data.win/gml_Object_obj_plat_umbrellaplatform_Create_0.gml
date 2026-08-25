init = 0;
platform = instance_create(x, y, obj_plat_movingplat);
platform.movetype = -1;
platform.visible = false;
image_speed = 0;
image_index = 2;
con = 0;
timer = 0;
sinetimer = 0;
y_plat = 0;
is_standing_on = false;
xscale = image_xscale;
yscale = image_yscale;
platform.image_xscale = 2.25;
was_standing_on = false;
wobble_timer = 0;
spawn_player_particles = false;
intense = false;
high_jump = false;

on_umbrella_hit = function() {
};

scr_platswap_init();
hook = -4;

play_wing_snd = function(arg0) {
	snd_play(snd_wing);
	var r = 2;

	repeat (arg0) {
		scr_script_delayed(snd_play, r * 2, 300, 1, 2 + (0.1 * r));
		r++;
	}
};

messagecon = 0;
messagebubble = -4;
stressed_timer = 0;
