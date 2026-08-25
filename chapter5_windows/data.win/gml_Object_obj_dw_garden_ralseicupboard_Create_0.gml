turnofflayers("cut");
turnofflayers("DEBUG");
minplot = 219;
plot1 = 220;
plot2 = 230;
layer_set_visible("bushMarkers_withDepth", false);
var elements = layer_get_all_elements("bushMarkers_withDepth");

for (var j = 0; j < array_length(elements); j++) {
	with (scr_marker_fromasset(elements[j], undefined, 1))
		setxy(scr_even(x), scr_even(y));
}

con = 0;
conalt = 0;
timer = 0;
init = 0;
cutscene = 0;

if (global.plot < minplot)
	global.plot = minplot;

if (global.plot == plot1) {
	cutscene = 3;
	global.flag[1311] = 0;
}

if (global.plot >= plot2)
	cutscene = 99;

wearing_hat = 0;
suhat = -4;
krhat = -4;
cupboard = -4;
cbo1 = -4;
cbo2 = -4;
cbo3 = -4;
cupboard = scr_makenpc_fromasset(findsprite(spr_dw_ralseicupboard, undefined, c_white));
cbo1 = scr_makenpc_fromasset(findsprite(spr_dw_ralseicupboard, undefined, #AAAA00));
cbo2 = scr_makenpc_fromasset(findsprite(spr_dw_ralseicupboard, undefined, c_red));
cbo3 = scr_makenpc_fromasset(findsprite(spr_dw_ralseicupboard, undefined, #FF2D2D));
flowerybush = scr_makenpc_fromasset(findsprite(spr_flowery_bush));
flowerybush.issolid = false;
lightscon = 0;
lightsnpc = [];
var lights = findsprite_all(7152);

for (var i = 0; i < array_length(lights); i++)
	array_push(lightsnpc, scr_makenpc_fromasset(lights[i]));

for (var i = 0; i < array_length(lightsnpc); i++)
	lightsnpc[i].marker.visible = false;

with (cupboard)
	marker.image_blend = c_white;

with (cbo1)
	marker.image_blend = c_white;

with (cbo2)
	marker.image_blend = c_white;

with (cbo3)
	marker.image_blend = c_white;

hat = -4;
hatcon = 0;
hattimer = 0;
hattarget = 0;
hatendtime = -1;
hatlookup = 0;
sustartwalk = 0;
scr_musicer("birds_ch5.ogg", 1);
