var climbarea = instance_create(x, y + 40, obj_climb_climbable);
climbarea.image_xscale = 1;
climbarea.image_yscale = (image_yscale / 2) - 2;
array_push(relevant_objects, climbarea);

for (var i = 0; i < 2; i++) {
	var yy = (((image_yscale * 20) - 80) * i) + 40;
	var yy2 = 80 * (-i + 0.5);
	var yy3 = (60 * (i - 0.5)) - 20;
	var suffix = (i == 0) ? "top" : "bot";
	var climbstarter_top = instance_create(x, y + yy, obj_climbstartertrig);
	climbstarter_top.image_xscale = 1;
	climbstarter_top.image_yscale = 1;
	climbstarter_top.exitmarkerflag = string(id) + suffix;
	array_push(relevant_objects, climbstarter_top);
	var climbstarter2_top = instance_create(x, y + yy + yy2, obj_climbstarter);
	climbstarter2_top.image_xscale = 2;
	climbstarter2_top.image_yscale = 2;
	climbstarter2_top.exitmarkerflag = string(id) + suffix;
	climbstarter2_top.e_up = i == 0;
	climbstarter2_top.e_down = i == 1;
	array_push(relevant_objects, climbstarter2_top);
	climbstarter2_top = instance_create(x, y + yy + (yy3 * 2), obj_krmarker);
	climbstarter2_top.image_xscale = 2;
	climbstarter2_top.image_yscale = 2;
	climbstarter2_top.extflag = string(id) + suffix;
	array_push(relevant_objects, climbstarter2_top);
	climbstarter2_top = instance_create(x - 40, y + yy + (yy3 * 2), obj_ramarker);
	climbstarter2_top.image_xscale = 2;
	climbstarter2_top.image_yscale = 2;
	climbstarter2_top.extflag = string(id) + suffix;
	array_push(relevant_objects, climbstarter2_top);
	climbstarter2_top = instance_create(x + 40, y + yy + (yy3 * 2), obj_sumarker);
	climbstarter2_top.image_xscale = 2;
	climbstarter2_top.image_yscale = 2;
	climbstarter2_top.extflag = string(id) + suffix;
	array_push(relevant_objects, climbstarter2_top);
}
