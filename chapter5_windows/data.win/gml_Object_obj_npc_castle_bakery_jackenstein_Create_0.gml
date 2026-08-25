con = -1;
npc_animate = false;
npc_animate_target = -4;
_jack_marker = scr_dark_marker(x, y, spr_npc_jackenstein_apron);

with (_jack_marker)
	depth = 1000110;

_jack_readable = instance_create(460, 210, obj_readable_room1);

with (_jack_readable) {
	extflag = "bakery_jack";
	image_xscale = 2;
	image_yscale = 2;
}

show_convo = function(arg0) {
	npc_animate = false;
	npc_animate_target = -4;

	switch (arg0) {
		case "bakery_jack":
			npc_animate = true;
			npc_animate_target = _jack_marker;
			con = 10;
			break;
	}
};
