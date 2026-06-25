image_speed = 0;
minplot = 0;
scr_depth_alt();
myint = -4;
held = false;
buffer = 0;
con = 0;
timer = 0;
siner = 0;
init = 0;
myint = instance_create(bbox_left, bbox_top, obj_trigger_interact);
scr_sizeexact(bbox_right - bbox_left, bbox_bottom - bbox_top, myint);
myint.visible = false;

with (obj_sunshadows)
	array_push(cuthighlight_instances, other.id);
