event_inherited();
_helper = scr_platswap_init();
physics = false;
entity_gravity = 0;
y_ow = y;
y_plat = y;
performs_culling_checks = true;
cull_buffer = 40;
bulb_hitstop = 0;
player_slashable = true;
hitcooldown = 0;
lerptimer = 0;
lerpdirection = 0;
anchorx = xstart;
anchory = ystart;
start_x = x;
wallcollision = false;
disabled = false;
disabled_lerp = 0;
yellow_index = 0;
lifetime = -1;
directional = false;
autocloses = false;
flash = 0;
orb_x = x;
orb_y = y;
petal_sprite = 2675;
angle = image_angle;
image_angle = 0;

if (image_index == 1) {
	directional = true;
	sprite_index = spr_plat_slashpusher_circle;
	petal_sprite = 8463;
} else {
	image_index = (angle + 12.25 + 360) / 22.5;
}

petal_index = 0;
leaves = -4;
init2 = false;
image_speed = 0;
continuous_movetime = 0;
yellow_bouncer = false;
path_to_leaves = path_add();
windimmune = true;
minigame_pos = minigame_tag;
force_yplat = fixed_yplat;
closed_timer = 0;
closed_state = closed;

if (closed)
	sprite_index = spr_plat_slashpusher_semiclosed;

fruitblast = function() {
	scr_plat_susie_attack_fast(self, true, undefined, 60);
};

su_act = scr_configure_platmode_act(fruitblast, "su", stringsetloc("Flowerbuster", "obj_slashpusher_slash_Create_0_gml_63_0"), stringsetloc("I'll make it bloom.", "obj_slashpusher_slash_Create_0_gml_64_0"));
su_act.blocked = closed_state == 0;
pendulum_timer = 0;
arc_increments = [];
