event_inherited();
dir = 2;
prefdir = "left";
is_culled = false;
neutralcon = 0;
y += 20;
image_xscale = 2;
image_yscale = 2;
image_speed = 0;
waittime = 0;
waittimer = irandom_range(0, 30);
updwait = -1;
movetime = 12;
movetimer = 0;
updmove = -1;
safex = x;
safey = y;
depth = 30075;
init = 0;
angle = 0;
image_blend = c_white;
leaf_angle = irandom(360);
dodraw = true;
flashadjustmentx = 20;
flashadjustmenty = 20;
effectadjustmentx = 20;
effectadjustmenty = 20;

if (i_ex(obj_rotating_tower_controller_new)) {
	dodraw = false;
	flashadjustmentx = -40;
	flashadjustmenty = 0;
	effectadjustmentx = -80;
	effectadjustmenty = 0;
}
