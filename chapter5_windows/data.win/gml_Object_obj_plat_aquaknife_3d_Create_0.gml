event_inherited();
image_xscale = 2;
image_yscale = 2;
con = 0;
timer = 0;
image_alpha = 0;
index = 0;
tx = 0;
ty = 0;
spd = 10;
contimer = 0;
image_blend = c_gray;
image_speed = 0;
image_xscale = 0.5;
image_yscale = 0.5;
damage = 0;

shoot_at = function(arg0, arg1) {
	tx = arg0;
	ty = arg1;
	con = 1;
	neutralized = 0;
	timer = 0;
	depth = obj_plat_player.depth - 5;
	snd_play(snd_smallswing, 0.6, 1 + (0.05 * index));
	speed = spd * 1.5;
};

image_speed = 0;

do_contact_kill = function() {
	with (scr_plat_vfx(3608)) {
		die_animend = 1;
		depth -= 1;
	}
};
