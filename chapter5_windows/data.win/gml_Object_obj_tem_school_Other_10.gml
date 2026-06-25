global.msc = 0;
global.typer = 5;
global.fc = 0;
global.fe = 0;
global.interact = 1;
image_speed = 0.2;

if (talked == 0) {
	scr_speaker("no_name");
	msgsetloc(0, "* tem get KNOWLEDG!!^1! tem..^1. LEARN...!!^1! yesterday..^1. tem finally LERNB!!!!!/", "obj_tem_school_slash_Other_10_gml_13_0");
	msgnextloc("* tem lernb..^1. no class on weekend^1,/", "obj_tem_school_slash_Other_10_gml_14_0");
	msgnextloc("* ffsfsgh/%", "obj_tem_school_slash_Other_10_gml_15_0");
} else {
	scr_speaker("no_name");
	msgsetloc(0, "* ffsfsgh/%", "obj_tem_school_slash_Other_10_gml_19_0");
}

myinteract = 3;
mydialoguer = instance_create(0, 0, obj_dialoguer);

if (global.darkzone == 1)
	image_speed = 0.1;

talked += 1;
