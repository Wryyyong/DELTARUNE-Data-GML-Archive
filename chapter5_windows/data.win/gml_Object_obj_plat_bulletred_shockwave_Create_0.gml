var xs = image_xscale;
event_inherited();
image_xscale = xs;
neutralizable = true;
depthinit = 0;
lifetime = 40;
timer = 0;
init = false;
damage = 25;
image_xscale = 2;
image_yscale = 1;
image_speed = 0.66;
_hs = 0;

do_contact_kill = function() {
	scr_afterimagefast();
};
