scr_platswap_init(self, 2);
init = 0;
flower = -4;
y_anchor = y;

remove_flower = function() {
	has_flower = false;

	with (flower)
		instance_destroy();
};

spawn_debris = function(arg0) {
	with (instance_create(random_range(x, x + sprite_width), random_range(y, y + sprite_height), obj_animation)) {
		sprite_index = spr_bhero_dust;
		image_speed = random_range(0.05, 0.12);
		image_blend = choose(#CC6641, #893327, #68201B);
		image_xscale = arg0;
		image_yscale = image_xscale;
		scr_lerpvar("image_yscale", image_yscale, 0, 30);
		scr_lerpvar("image_xscale", image_xscale, 0, 30);
		depth = other.depth + 10;
		gravity = 1;
		image_angle = random_range(0, 360);
		vspeed = random_range(4, 12);
		scr_plat_make_pauseable(self);
	}
};

platform = instance_create(x, y, obj_plat_block);
platform.image_xscale = 6;
platform.image_yscale = 3;
platform.visible = false;
image_speed = 0;
is_being_shot = false;
explodetimer = 0;
active_timer = 0;
has_active_plat = true;

on_terrain_destroyed = function() {
};

chargesound = -4;

stop_sound = function() {
	if (chargesound != -4) {
		snd_stop(chargesound);
		chargesound = -4;
	}
};

get_shot = function() {
	explodetimer = 30;
	is_being_shot = true;
	chargesound = snd_loop(390, 0.1, 0.5);

	with (obj_dw_fcastle_yellowblue)
		flower_comment_con = -1;
};

destroy_platform = function() {
	on_terrain_destroyed();
	was_touched = false;
	stop_sound();

	with (platform)
		scr_doom(self, 3);

	with (flower)
		instance_destroy();

	imaage_index = 2;
};
