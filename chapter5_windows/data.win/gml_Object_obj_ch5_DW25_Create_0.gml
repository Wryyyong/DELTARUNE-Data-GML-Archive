con = -1;
customcon = 0;
enter_active = true;
anim_timestamps = [330, 200, 200, 330, 330, 330, 50, 60, 60, 60, 60, 1000];
anim_player = instance_create(0, 0, obj_anim_custom);
_enter_trigger = instance_create(240, 640, obj_trigger);

with (_enter_trigger) {
	extflag = "enter_trigger";
	image_yscale = 20;
}

_flowery_float = true;
_flowery_hover = false;
_flowery_hover_siner = 0;
_flowery_y_target = -100;
fl_actor = -4;

susie_yell = function() {
	anim_player.init(su_actor, 2887, anim_timestamps);
	anim_player.start();
};
