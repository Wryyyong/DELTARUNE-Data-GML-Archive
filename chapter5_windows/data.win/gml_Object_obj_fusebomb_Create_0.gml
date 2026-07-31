event_inherited();
target = 4;
damage = 100;

if (i_ex(obj_pink_enemy))
	damage = obj_pink_enemy.damage;

grazepoints = 2;
active = 0;
destroyonhit = 0;
made = 0;
mode = 0;
has_heart = false;
fuse_time = 60;
quickburn_time = -1;
warn_time = 28;
air_time = 1;
air_height = 120;
frames_since_airtime = 0;
grid_x = 0;
grid_y = 0;
dest_x = x;
dest_y = y;
bounce_dir = -1;
x = camera_get_view_x(view_camera[0]) + 480;
y = camera_get_view_y(view_camera[0]) + 160;
grow = 1;
fuse_frame = 0;
pulse_time = 0;
inside_the_grid = true;
heart_direction = 270;
