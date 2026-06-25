layer_set_visible("DEBUG_ASSETS", 0);
layer_set_visible("NPCs", 0);
con = 0;
timer = 0;
init = 0;
room_flag = 1361;
susie_comment_flagbit = 1;
var susie_comment_state = scr_flag_get_ext(room_flag, susie_comment_flagbit, 2);
windcontroller = scr_setup_wind(-1, 180);
encounterstate = 0;
no_leafling_spawn = false;
camlerp = -1;
worthitcon = 0;

on_bell_hit = function(arg0) {
	if (arg0 && worthitcon >= 0)
		worthitcon++;
};

talkcon = 0;
talkcontimer = 0;
npc_floradinn = -4;
floracon = 0;
flora_bubble = -4;

make_flora_bubble = function(arg0) {
	var target = npc_floradinn;

	if (target == -4)
		exit;

	with (flora_bubble)
		instance_destroy();

	flora_bubble = scr_messagebubble(arg0, target.x - 60, target.y - 120, target, -2);
	flora_bubble.depth = target.depth + 3;
	flora_bubble.parallax_depth = 0;
	flora_bubble.tx = target.x - 30;
	flora_bubble.ty = target.y - 30;
	flora_bubble.dropColor = merge_color(c_lime, c_black, 0.25);
	flora_bubble.textbubbleColor = merge_color(c_lime, c_white, 0.75);
};

if (global.plot >= 400) {
	npc_floradinn = scr_plat_makeactor_fromasset(findspriteinfo(spr_floradinn_blowwind));
	npc_floradinn.sprite_image_index = 1;
	npc_floradinn.image_speed = 0;
	npc_floradinn.image_xscale = -2;
	npc_floradinn.forced_anim = true;
	npc_floradinn.init = false;
}

if (susie_comment_state == 0)
	talkcon = 0;
else if (susie_comment_state == 1)
	talkcon = 2;
else
	talkcon = -1;
