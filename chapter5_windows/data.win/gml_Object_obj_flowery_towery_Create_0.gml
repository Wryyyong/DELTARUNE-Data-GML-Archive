halt = false;
height = 0;
finalheight = 0;
rotation = 0;
rad = 0;
spin = 1;
rise = 0;
extraspin = 0;
knockback = 0;
width = 240;
petal_con = 0;
petal_timer = 80;
bonus_petals = 0;
c_light = 16744053;
init = false;
depth_map = false;
camylast = cameray();
tower_back = -4;
tower_front = -4;
tower_surface[0] = -4;
final_surface = -4;
surf_ready = false;
mapshader = 19;
u_top = shader_get_uniform(mapshader, "top");
u_thickness = shader_get_uniform(mapshader, "thickness");
u_modifier = shader_get_uniform(mapshader, "modifier");
shader = 8;
u_rotation = shader_get_uniform(shader, "rotation");
u_texel = shader_get_uniform(shader, "texel");
u_height = shader_get_uniform(shader, "height");
u_scale = shader_get_uniform(shader, "scale");
u_face = shader_get_uniform(shader, "face");
u_blendCol = shader_get_uniform(shader, "blendCol");
brightness = 16777215;
towerCol = 0;
outlineCol = 0;
depth_shader = 11;
u_extents = shader_get_uniform(depth_shader, "iExtents");
u_backface = shader_get_uniform(depth_shader, "backside");
u_offset = shader_get_uniform(depth_shader, "offset");
scale_y = 1;
horizon = 0.5;
beat_timer = 0;
beat = 0;
cam_update = false;
rise_change = 0;
final_rise = 0;
final_spin = 0;
layers = 0;
pillars = -4;
world_space = true;
fixed_position = true;
pillars = instance_create_depth(x, y, depth + 1000, obj_flowery_towery_pillars);
pillars.depth = depth + 1000;
lyrics = instance_create_depth(x, y, depth - 1000, obj_flowery_lyrics);

if (room == room_dw_fcastle_flowery)
	fixed_position = false;

surface_mode = true;
siner = 0;
camy = camera_get_view_y(view_camera[0]);
party_hp = 0;
spawner = 0;
flip = 0;
petals = false;

if (instance_number(object_index) > 1) {
	with (obj_flowery_towery) {
		if (id != other.id) {
			other.spin = spin;
			other.extraspin = extraspin;
			other.rise = rise;
			other.final_spin = final_spin;
			other.rotation = rotation;
			other.final_rise = final_rise;
			other.height = height;
			instance_destroy();
			exit;
		}
	}
}
