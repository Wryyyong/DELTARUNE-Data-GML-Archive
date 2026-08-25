active = 1;
side = nextside;
xx = (19 * f) + camerax() + xoff;
yy = ((20 * f) + cameray() + yoff) - 30;
xx = round(xx);
yy = round(yy);
var sidemod = 190 * side;

if (small)
	sidemod += (25 * side);

mywriter = instance_create(xx - (10 * f), yy + ((0 + sidemod) * f), obj_writer);
mywriter.replace_round_with_floor = replace_round_with_floor;
delay = getdelay(0);
mywriter.charline_bonus = 5;
mywriter.skippable = skippable;
mywriter.dialoguer = 1;
mywriter.jpspecial = jpspecial;
mywriter.runcheck = runcheck;
mywriter.preventcskip = preventcskip;
mywriter.disablebutton1 = !skippable;
mywriter.disablebutton2 = !skippable;
mywriter.depth = depth - 2;
writer = mywriter;
scr_facechoice();
myface.depth = depth - 2;
myface.f = 2;
myface.y = (((cameray() + yoff + (f * sidemod)) - 8) + 20) - (20 * side);

if (small && obj_darkcontroller.charcon == 1)
	myface.y -= 40 * side;

myface.x -= 22;

if (i_ex(mywriter) && global.fc != 0) {
	with (mywriter) {
		dialoguer = 1;

		if (originalcharline == 33)
			charline = 26;

		jpspecial = other.jpspecial;
	}
}

zurasucon = 1;
