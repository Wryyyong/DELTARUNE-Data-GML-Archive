with (obj_mainchara) {
	if (scr_trigcheck("lowdepth")) {
		ignoredepth = true;
		scr_depth(self, -135000);
	} else {
		ignoredepth = false;
	}
}

with (obj_caterpillarchara) {
	if (scr_trigcheck_ext("lowdepth", self)) {
		ignoredepth = true;
		scr_depth(self, -135000);
	} else {
		ignoredepth = false;
	}
}
