_npc_sprite = -4;
_anim_speed = 0;
_anim_index = 0;
_anim_x = 0;
_anim_y = 0;
_timer = 0;
_anim_alpha = 0;
_cb = -4;
image_xscale = 2;
image_yscale = 2;

npc_leave = function(arg0, arg1) {
	_cb = arg1;
	x = arg0.x;
	y = arg0.y;
	_anim_x = arg0.x;
	_anim_y = arg0.y;
	_anim_alpha = arg0.image_alpha;
	sprite_index = arg0.sprite_index;
	_anim_speed = arg0.image_speed;
	_anim_index = arg0.image_index;
	depth = arg0.depth;
	arg0.visible = false;
};

clean_up = function() {
	_cb();
	instance_destroy();
};
