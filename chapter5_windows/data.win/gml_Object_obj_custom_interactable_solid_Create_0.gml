event_inherited();

trigger_event = function() {
	global.msg[0] = stringsetloc("No trigger event set!!/%");
	myinteract = 3;
	global.msc = 0;
	global.typer = 5;
	global.fc = 0;
	global.fc = 0;
	global.interact = 1;
	mydialoguer = instance_create(0, 0, obj_dialoguer);
};

cutscenecon = 0;

cutscene_end = function() {
	show_debug_message_concat("cutscene ended");
	global.interact = 0;
	global.facing = 0;
	cutscenecon = 2;
};
