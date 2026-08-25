con = 0;
image_xscale = 0.3;
image_yscale = 0.3;
image_alpha = 0.25;
visible = false;
inst = instance_create(x, y, obj_scissors_act_node_big);

if (i_ex(obj_scissors_act_controller)) {
	if (obj_scissors_act_controller.valuecut) {
		image_xscale = 0.2;
		image_yscale = 0.2;
	}
}
