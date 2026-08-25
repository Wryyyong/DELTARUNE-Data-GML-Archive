layer_set_visible("CUTSCENE_ELEMENTS", false);
customcon = 0;
con = 0;
timer = 0;
init = 0;
fusuma_list = [];
num_dialoguer = 0;
whiteflash_opacity = 0;
depth = -50;
orange_actor = -4;

start_cutscene = function() {
	con = 1;
	global.flag[1455] = max(global.flag[1455], 50);
};
