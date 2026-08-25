con = 0;
timer = 0;
scr_setparty(0, 0, 0);
turnofflayers("REFERENCE");
check1 = scr_makenpc_fromasset(findsprite(spr_pxwhite, "REFERENCE", #480AC2));
check1.gotegg = false;
check1.gone = false;

with (check1.marker)
	instance_destroy();

check2 = scr_makenpc_fromasset(findsprite(spr_pxwhite, "REFERENCE", #F10E1C));

with (check2.marker)
	instance_destroy();

scr_musicer("deltarune_piano_collections_by_trevor_alan_gomes.ogg", 1, 1);

if (global.tempflag[72] == 0)
	global.tempflag[72] = 0.01;
