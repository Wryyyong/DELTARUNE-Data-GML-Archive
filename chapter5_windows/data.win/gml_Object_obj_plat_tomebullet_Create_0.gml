event_inherited();
timer = 0;
textmarker = instance_create(x, y, obj_textmarker);
mystring = "a";
init = 0;
con = 0;
image_xscale = 2;
image_yscale = 2;
drawtimer = 0;
image_alpha = 0;
killed = false;
originposx = 0;
originposy = 0;
targetposx = 0;
targetposy = 0;
damage = 0;
fadein = 0;
targetalpha = 0;

with (textmarker) {
	font = 5;
	mystring = other.mystring;
	depth = other.depth;
	alpha = other.image_alpha;
	textcol = merge_color(c_fuchsia, c_white, 0.5);
	other.textmarkerback = instance_copy(true);

	with (other.textmarkerback) {
		depth = other.depth + 1;
		mystring = other.mystring;
		alpha = other.alpha;
		font = other.font;
		textcol = merge_color(c_purple, c_white, 0.5);
	}
}
