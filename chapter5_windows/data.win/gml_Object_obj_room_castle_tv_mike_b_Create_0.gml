con = 0;
customcon = 0;
global.interact = 1;
blackall = scr_dark_marker(-10, -10, spr_pixel_white);
blackall.image_xscale = 999;
blackall.image_yscale = 999;
blackall.depth = 100;
blackall.image_blend = c_black;
blackall.visible = 1;
npc_animate = false;
npc_animate_target = -4;
snd_free_all();
pippins_marker = scr_dark_marker(252, 190, spr_pippins_drink);

with (pippins_marker)
	scr_depth();

zapper_marker = scr_dark_marker(210, 276, spr_npc_zapper_talk);

with (zapper_marker) {
	scr_flip("x");
	scr_depth();
}

shadowguy_marker = scr_dark_marker(312, 253, spr_mike_m_yarn_play);

with (shadowguy_marker) {
	scr_depth();
	image_speed = 0.2;
}

_costume_s = -4;
_costume_l = -4;
