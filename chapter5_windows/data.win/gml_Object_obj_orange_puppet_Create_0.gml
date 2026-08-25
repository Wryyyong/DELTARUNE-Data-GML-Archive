if (follow_mode == 2)
	image_alpha = 0;

omega_alpha = 0;
puppet_alpha = 1;

if (global.flag[1455] > appear_until_flag_is) {
	follow_move = -1;
	image_alpha = 0;
}

move40_timer = 0;
laughfast = false;
siner = 0;
sinerfreeze = false;
timer = 0;
animinit = 0;
preset = 0;
scale = 1;
animcon = 0;
movecon = 0;
puppetmovement = 0;
eye = {
	x: 0,
	y: 0,
	targx: 0,
	targy: 0,
	image_xscale: 1,
	image_yscale: 1,
	sprite_index: spr_sp_eye_slightlysad,
	image_angle: 0,
	image_index: 0,
	image_speed: 0,
	visible: false
};
head = {
	x: 0,
	y: 0,
	image_xscale: 1,
	image_yscale: 1,
	sprite_index: spr_sp_head_neutral,
	image_angle: 0,
	image_index: 0,
	image_speed: 0,
	visible: true
};
mouth = {
	x: 0,
	y: 0,
	image_xscale: 1,
	image_yscale: 1,
	image_index: 0,
	sprite_index: spr_sp_jaw_neutral,
	image_angle: 0,
	image_index: 0,
	image_speed: 0,
	visible: false
};
neck = {
	x: 0,
	y: 0,
	image_index: 0,
	image_xscale: 1,
	image_yscale: 1,
	sprite_index: spr_sp_neck,
	image_angle: 0,
	image_index: 0,
	image_speed: 0,
	visible: true
};
puppet = {
	x: 0,
	y: 0,
	targx: 0,
	targy: 0,
	xlerp: 0.25,
	ylerp: 0.25,
	w: 240,
	h: 240,
	image_xscale: 1,
	image_yscale: 1,
	surfxscale: 1,
	surfyscale: 1,
	targxscale: 1,
	xscalelerp: 0.25,
	targyscale: 1,
	yscalelerp: 0.25,
	angle: 0,
	targangle: 0,
	anglelerp: 0.25
};
shakex = 0;
shakey = 0;
shakexreduct = 1;
shakeyreduct = 1;
shaketype = 0;
parts = [eye, head, mouth, neck];
__A_NONE = -2;
__A_LOOP = -1;
__A_IDLE = 0;
__A_LAUGH = 1;
__A_UPSET = 2;
parallax = 0;
parallax_x = 0;
parallax_y = 0;
drawx = 0;
drawy = 0;
going_omega = false;
animation_state = [__A_IDLE, -1];
animation_speed = 1;
animation_queue = [];
animation_lookup = [];
animation_timer = 0;
loop_timer = 0;
depth = 15775200;
prerender_surface = -4;
puppet_surface = -4;

enqueue_animation = function(arg0, arg1 = -1) {
	array_push(animation_queue, [arg0, arg1]);
};

override_animation = function(arg0) {
	set_animation_state(arg0);
	animation_queue = [];
	animation_timer = 0;
	loop_timer = 0;
};

set_animation_state = function(arg0, arg1 = -1) {
	reset_all_values();
	animation_state = [arg0, arg1];
};

reset_all_values = function() {
	image_index = 0;
	image_speed = 0;
	image_index = 0;
	var xs = sign(image_xscale);
	image_xscale = 1 * xs;
	image_yscale = 1;
	image_angle = 0;
	body_sprite = spr_pxwhite;
	body_xoffset = 0;
	body_yoffset = 0;
	body_angle = 0;
	mouth_anchor_distance = [130, 0];
	mouth_anchor_direction = [-75, 0];
	mouth_sprite = 6500;
	mouth_xoffset = 0;
	mouth_yoffset = 0;
	mouth_angle = 0;
	eye_anchor_distance = [190, 0];
	eye_anchor_direction = [-58, 0];
	eye_sprite = 6500;
	eye_xoffset = 0;
	eye_yoffset = 0;
	eye_angle = 0;
	eye_image_index = 0;
	values_initialized = 0;
	animation_speed = 1;
};

omega_speed = 1;
parallax_maxdepth = 0.3;
reset_all_values();
target_side = 0;
event_user(10);
event_user(11);
