animation = global.entrance_animation;
global.entrance_animation = 0;
con = 1;

if (animation == 0)
	instance_destroy();
else
	global.interact = 1;

timer = 0;
susie = -4;
ralsei = -4;
cutscene_master = noone;
on_darkslide = false;
