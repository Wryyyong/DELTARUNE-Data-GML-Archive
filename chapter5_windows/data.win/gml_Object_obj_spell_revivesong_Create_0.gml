timer = 0;
xspawn = x;
yspawn = cameray() - 5;
offset = 2.141592653589793;
healer = false;
heal_state = 0;
target_char = obj_herokris;
image_xscale = 2;
image_yscale = 2;
image_speed = 0.5;
xoff = 0;
yoff = 0;
xoff_b = 0;
target = 0;
image_alpha = 1;
light_surf = surface_create(128, 400);
silhouette_surf = surface_create(128, 400);
init = false;
healnum = 10;
do_heal = false;
spamton = 0;
starthp = 0;
size = 360;
spread = 60;
spotlight_height = (ystart - 300) + 360;
xstart_true = xstart;
ystart_true = ystart;
sing_sprite = 5855;

if (global.flag[1311] == 1)
	sing_sprite = 2358;

fn = -4;
