scr_bullet_init();
image_speed = 0;
spin = 0;
spinspeed = 0;
image_alpha = 1;

if (!instance_exists(obj_heart))
	instance_destroy();

wall_destroy = 1;
bottomfade = 0;
anglechange = 0;
destroyonhit = 0;
friction = 0.1;
xs = 0;
ys = 0;
wait = 10;
xs2 = 8;
ys2 = 8;
timer = 0;
side = choose(1, -1);
spd = random_range(1, 2);
act = 0;
x_offset = 0;
image_angle = irandom(360);
