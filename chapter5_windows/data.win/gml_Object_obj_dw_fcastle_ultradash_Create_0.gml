layer_set_visible("DEBUG_ASSETS", 0);
con = 0;
timer = 0;
init = 0;
flora_init = 0;
seth_bubble = -4;
global.flag[9] = 2;
layer_set_visible("NPCs", 0);
npc_seth = scr_plat_makeactor_fromasset(findspriteinfo(spr_seth_idle, undefined));
npc_aqua = scr_plat_makeactor_fromasset(findspriteinfo(spr_enemy_aqua_idle, undefined));
npc_aqua_start = scr_plat_makeactor_fromasset(findspriteinfo(spr_enemy_aqua_spin, undefined));
shis = [];
shicon = 0;
shitimer = 0;
has_floradinn = true;
room_cleared = global.plot >= 465;
encounterstate = 0;
camlerp = 0;
PROGRESS_FLAG = 1851;
_SEEN_STARWALKER_BIT = 0;

for (var i = 0; i < 3; i++) {
	var shi = scr_marker_fromasset(findsprite(spr_scarecrow_taunt));

	with (shi) {
		y -= (60 * i);
		whichmonster = 2 - i;
		myencounter = 233;
		touchsprite = spr_scarecrow_taunt;
	}

	array_push(shis, shi);
}

npc_starwalker = -4;

if (scr_flag_get_ext(PROGRESS_FLAG, _SEEN_STARWALKER_BIT) == 0 && global.flag[254] > 0) {
	npc_starwalker = scr_makenpc_fromasset(findsprite(spr_npc_originalstarwalker, "NPCs"));

	with (npc_starwalker) {
		scr_platswap_init(self, true);
		timer = 0;
	}
}
