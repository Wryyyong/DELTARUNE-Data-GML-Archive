layer_set_visible("DEBUG_ASSETS", 0);

if (global.plot < 305)
	global.plot = 305;

fromscene = global.entrance == 100;

if (fromscene)
	global.entrance = 0;

con = 0;
timer = 0;
init = 0;
sintime = 0;
instance_create(0, 0, obj_tutorial_text);
monologue_writer = -4;
monologuecon = -1;
monowatch = 0;
monotime = 0;
monocon = 0;
last_monologue = -1;

if (global.plot > 305)
	monologuecon = -2;

waiting_next_monologue = false;
monodelaytimer = 0;
susie_monologue = [[stringsetloc("* Kris..^1. don't worry./%", "obj_dw_cliff_climbrefresher_slash_Create_0_gml_33_0"), "susie", 10], [stringsetloc("* We're gonna find your dad.&I know it./%", "obj_dw_cliff_climbrefresher_slash_Create_0_gml_38_0"), "susie", 100], [stringsetloc("* Then..^1. we'll stop the Knight./%", "obj_dw_cliff_climbrefresher_slash_Create_0_gml_43_0"), "susie", 10], [stringsetloc("* ..^1. for good./%", "obj_dw_cliff_climbrefresher_slash_Create_0_gml_48_0"), "susie", 10], [stringsetloc("* Then we can have...&whatever adventures we want!/%", "obj_dw_cliff_climbrefresher_slash_Create_0_gml_53_0"), "susie", 100], [stringsetloc("* A new sun..^1. is rising./%", "obj_dw_cliff_climbrefresher_slash_Create_0_gml_58_0"), "susie", 100], [stringsetloc("* Uh..^1. my bad^1. That was&kinda lame./%", "obj_dw_cliff_climbrefresher_slash_Create_0_gml_63_0"), "susie", 30], [stringsetloc("* No^1, Susie^1, it was really cool!/%", "obj_dw_cliff_climbrefresher_slash_Create_0_gml_68_0"), "ralsei", 30], [stringsetloc("* Heh^1, thanks./%", "obj_dw_cliff_climbrefresher_slash_Create_0_gml_73_0"), "susie", 30]];
