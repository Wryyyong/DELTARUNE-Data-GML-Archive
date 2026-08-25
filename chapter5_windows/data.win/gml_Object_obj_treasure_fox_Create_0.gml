myinteract = 0;
talked = 0;
image_speed = 0;
con = 0;
timer = 0;
foxmarker = -4;
close = 1;
has_tail = false;
scr_platswap_init();

if (global.darkzone == 1) {
	image_xscale = 2;
	image_yscale = 2;
}

solidblock = instance_create(x, y, obj_solidblocksized);
targetxmult = 1;
targetymult = 1;
remx = [];
remy = [];
encounterflag = 1474;
dir = 0;
scr_depth();
markers = [];
evil = false;
