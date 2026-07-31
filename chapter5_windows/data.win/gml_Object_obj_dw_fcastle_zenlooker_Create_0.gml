con = 0;
timer = 0;
init = 0;
siner = 0;
roomphase = 0;
turnofflayers("CUT");
turnofflayers("DEBUG");
turnofflayers("NPCs");
layer_set_visible("DEPTHSORT", 0);
var bgspr = findsprite_layer("DEPTHSORT");

for (var i = 0; i < array_length(bgspr); i++) {
	with (scr_marker_fromasset(bgspr[i])) {
		x = scr_even(x);
		y = scr_even(y);
		scr_depth_alt();
	}
}

zenlookerspr = 7732;
makex = findspriteinfo(zenlookerspr).x - 640 - 20;
zenlooker = -4;
madelooker = false;

makelooker = function() {
	zenlooker = scr_makenpc_fromasset(findsprite(zenlookerspr));
};

safezone = scr_marker_fromasset(findsprite(spr_pxwhite, "DEBUG_ASSETS", #FF7FFF, undefined));
safezone.visible = false;
fox = -4;
madefox = false;

makefox = function(arg0 = false) {
	fox = scr_makenpc_fromasset(findsprite(spr_enemy_floradin_fox));

	if (arg0) {
		with (fox.marker) {
			visible = false;
			scr_delay_var("visible", true, 3);
		}
	}

	if (arg0) {
		with (instance_create(fox.x - 52, fox.y - 106, obj_animation)) {
			sprite_index = spr_poof;
			image_xscale = 2;
			image_yscale = 2;
			image_speed = 0.5;
			depth = other.depth - 1;
		}

		snd_stop(snd_wing);
		snd_play(snd_wing);
		snd_play(snd_japanese_yo_hit1, 0.5);
	}
};

chair = scr_makenpc_fromasset(findsprite(spr_dw_fcastle_zenlooker_chairey));
chair.timer = 0;
chair.nopillow = 0;
