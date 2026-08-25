movecourse = 0;
movetimer = 0;
myinteract = 0;
image_xscale = 2;
image_yscale = 2;
solidblock = instance_create(x, y, obj_solidblocksized);
movespeed = 8;
movetimertarget = 5;
stuck = false;
wd = (sprite_get_bbox_right(sprite_index) - sprite_get_bbox_left(sprite_index)) * 2;
ht = (sprite_get_bbox_bottom(sprite_index) - sprite_get_bbox_top(sprite_index)) * 2;
xoffset = sprite_get_xoffset(sprite_index) * 2;
yoffset = sprite_get_yoffset(sprite_index) * 2;

if (flag > 0 && global.flag[flag] != 0) {
	var f = global.flag[flag];
	x = floor(f / 10000);
	y = f % 10000;
}

scr_platswap_init();
