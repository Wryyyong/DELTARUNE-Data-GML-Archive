gravity = 0;
image_speed = 0;
t = 0;
scr_platswap_init(self, false);
scr_depth(self, 160);
stalk = -4;
init = false;
physics = false;
plat = instance_create(x + (4 * image_xscale), y + 52, obj_plat_movingplat);
plat.image_xscale = image_xscale * 2.6;
plat.image_yscale = 1;
plat.movetype = -1;
plat.visible = 0;
movemode = 0;
sink_lerp = 0;
siner = 0;
alpha = 0;

if (palette == 1)
	sprite_index = spr_leafplatform_dark;

if (palette == 2)
	sprite_index = spr_leafplatform;

if (palette == 3)
	sprite_index = spr_leafplatform_bright;

mode = 0;

if (stem_mode > -1) {
	var _x = x + 57 + (103 * image_xscale);
	var _y = y + 30;
	stalk = instance_create_depth(_x, _y, 900000, obj_marker);

	with (stalk) {
		scr_platswap_init(self, true);
		sprite_index = spr_leafstalk;
		image_index = other.stem_mode;
		image_speed = 0;
		image_xscale = other.image_xscale / 2;
		init = 0;
	}
}
