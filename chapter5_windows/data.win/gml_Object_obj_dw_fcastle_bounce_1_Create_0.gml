layer_set_visible("DEBUG_ASSETS", 0);
scr_plat_assetlayer("PAPERSCRAPS", true);
con = 0;
timer = 0;
init = 0;

with (obj_plat_bulletblue)
	sprite_index = spr_bullet_blue_hat;

documents_shine = -4;
PROGRESS_FLAG = 1843;
_DOCUMENTS_BIT = 0;
_HOLE_BIT = 1;
_FLOWER_BIT = 8;
documents_con = scr_flag_get_ext(PROGRESS_FLAG, _DOCUMENTS_BIT, 4);
hole_timer = 0;
hole_con = -1;

if (global.flag[1454] > 8)
	hole_con = scr_flag_get_ext(PROGRESS_FLAG, _HOLE_BIT, 4);

ralsei_reminder_con = scr_flag_get_ext(PROGRESS_FLAG, _FLOWER_BIT);
ralsei_reminder_timer = 0;
concon = 0;
read_documents = scr_check_documents_read();
