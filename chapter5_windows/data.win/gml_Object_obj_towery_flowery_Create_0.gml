con = 0;
timer = 0;
y_anchor = y;
sprite_index = spr_flowery_punch_windup;
image_alpha = 0;
image_xscale = -image_xscale;
targetx = 320 + (260 * sign(image_xscale));
monologue_writer = -4;
monocon = 0;
monotime = 0;

make_writer = function(arg0) {
	scr_speaker("flowery_s");
	msgset(0, arg0);

	if (i_ex(monologue_writer))
		instance_destroy(monologue_writer);

	monologue_writer = instance_create(x, y, obj_writer);
	monologue_writer.depth = 3000;
	monologue_writer.originalcharline = 40;
	monologue_writer.charline = 40;
	monologue_writer.skippable = false;
	monologue_writer.disablebutton1 = true;
};
