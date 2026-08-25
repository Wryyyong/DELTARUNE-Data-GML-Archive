function scr_monstersetup() {
	scr_monster_actreset(myself);

	if (global.monstertype[myself] == 1) {
		global.monstername[myself] = stringset("Enemy");
		global.monstermaxhp[myself] = 130;
		global.monsterhp[myself] = 130;
		global.monsterat[myself] = 7;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 20;
		global.sparepoint[myself] = 10;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringset("Check");
		global.canact[myself][1] = 1;
		global.actname[myself][1] = stringset("Warning");
		global.canact[myself][2] = 1;
		global.actname[myself][2] = stringset("Victory");
		global.canact[myself][3] = 1;
		global.actname[myself][3] = stringset("SimuDance");
		global.actsimul[myself][3] = 1;
		global.canact[myself][4] = 1;
		global.actname[myself][4] = stringset("Victory (S)");
		global.canact[myself][5] = 1;
		global.actname[myself][5] = stringset("Lecture");
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringset("CoolDance");
		global.canactsus[myself][1] = 1;
		global.actnamesus[myself][1] = stringset("SimuDance");
		global.actsimulsus[myself][1] = 1;
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringset("CoolDance");
		global.canactral[myself][1] = 1;
		global.actnameral[myself][1] = stringset("SimuDance");
		global.actsimulral[myself][1] = 1;
	}

	if (global.monstertype[myself] == 70) {
		global.monstername[myself] = stringsetloc("Floradinn", "scr_monstersetup_slash_scr_monstersetup_gml_1837_0");
		global.monstermaxhp[myself] = 515;
		global.monsterhp[myself] = 515;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 280;
		global.sparepoint[myself] = 10;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_1849_0");
		global.actdesc[myself][0] = stringsetloc("Useless#analysis", "scr_monstersetup_slash_scr_monstersetup_gml_1850_0");
		global.canact[myself][1] = 1;
		global.actname[myself][1] = stringsetloc("Flatter", "scr_monstersetup_slash_scr_monstersetup_gml_1860_0");
		global.actdesc[myself][1] = stringsetloc("60%#Mercy", "scr_monstersetup_slash_scr_monstersetup_gml_1861_0");
		global.canact[myself][2] = 1;
		global.actname[myself][2] = stringsetloc("FlirtS", "scr_monstersetup_slash_scr_monstersetup_gml_1864_0");
		global.actdesc[myself][2] = stringsetloc("Romance#Mercy?", "scr_monstersetup_slash_scr_monstersetup_gml_1865_0");
		global.actactor[myself][2] = 2;
		global.canact[myself][3] = 1;
		global.actname[myself][3] = stringsetloc("Convince", "scr_monstersetup_slash_scr_monstersetup_gml_1869_0");
		global.actdesc[myself][3] = stringsetloc("TIRE#enemy", "scr_monstersetup_slash_scr_monstersetup_gml_1870_0");
		global.actactor[myself][3] = 3;
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringsetloc("S-Action", "scr_monstersetup_slash_scr_monstersetup_gml_1874_0");
		global.actsimulsus[myself][0] = 1;
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringsetloc("R-Action", "scr_monstersetup_slash_scr_monstersetup_gml_1878_0");
		global.actsimulral[myself][0] = 1;
	}

	if (global.monstertype[myself] == 71) {
		global.monstername[myself] = stringsetloc("Leafling", "scr_monstersetup_slash_scr_monstersetup_gml_1884_0");
		global.monstermaxhp[myself] = 515;
		global.monsterhp[myself] = 515;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 260;
		global.sparepoint[myself] = 10;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_1896_0");
		global.actdesc[myself][0] = stringsetloc("Useless#analysis", "scr_monstersetup_slash_scr_monstersetup_gml_1897_0");
		global.canact[myself][1] = 1;
		global.actname[myself][1] = stringsetloc("TurboSpin", "scr_monstersetup_slash_scr_monstersetup_gml_1900_0");
		global.actdesc[myself][1] = stringsetloc("100% Mercy#to all", "scr_monstersetup_slash_scr_monstersetup_gml_1901_0");
		global.actcost[myself][1] = 160;
		global.canact[myself][2] = 1;
		global.actname[myself][2] = stringsetloc("PinDown", "scr_monstersetup_slash_scr_monstersetup_gml_1905_0");
		global.actdesc[myself][2] = stringsetloc("Make#TIRED", "scr_monstersetup_slash_scr_monstersetup_gml_1906_0");
		global.actactor[myself][2] = 2;
		global.canact[myself][3] = 1;
		global.actname[myself][3] = stringsetloc("BlowAway", "scr_monstersetup_slash_scr_monstersetup_gml_1910_0");
		global.actdesc[myself][3] = stringsetloc("Mash for#Mercy", "scr_monstersetup_slash_scr_monstersetup_gml_1911_0");
		global.actactor[myself][3] = 3;
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringsetloc("S-Action", "scr_monstersetup_slash_scr_monstersetup_gml_1915_0");
		global.actsimulsus[myself][0] = 1;
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringsetloc("R-Action", "scr_monstersetup_slash_scr_monstersetup_gml_1919_0");
		global.actsimulral[myself][0] = 1;
	}

	if (global.monstertype[myself] == 72) {
		global.monstername[myself] = stringsetloc("Shi", "scr_monstersetup_slash_scr_monstersetup_gml_1925_0");
		global.monstermaxhp[myself] = 515;
		global.monsterhp[myself] = 515;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 300;
		global.sparepoint[myself] = 10;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_1937_0");
		global.actdesc[myself][0] = stringsetloc("Useless#analysis", "scr_monstersetup_slash_scr_monstersetup_gml_1938_0");
		global.canact[myself][1] = 1;
		global.actname[myself][1] = stringsetloc("ActScared", "scr_monstersetup_slash_scr_monstersetup_gml_1941_0");
		global.actdesc[myself][1] = stringsetloc("30%#Mercy", "scr_monstersetup_slash_scr_monstersetup_gml_1942_0");
		global.actsimul[myself][1] = 1;
		global.canact[myself][2] = 1;
		global.actname[myself][2] = stringsetloc("Intimidate", "scr_monstersetup_slash_scr_monstersetup_gml_1946_0");
		global.actdesc[myself][2] = stringsetloc("Pose for#Mercy", "scr_monstersetup_slash_scr_monstersetup_gml_1947_0");
		global.actactor[myself][2] = 4;
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringsetloc("S-Action", "scr_monstersetup_slash_scr_monstersetup_gml_1951_0_b");
		global.actsimulsus[myself][0] = 1;
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringsetloc("R-Action", "scr_monstersetup_slash_scr_monstersetup_gml_1955_0_b");
		global.actsimulral[myself][0] = 1;
	}

	if (global.monstertype[myself] == 73) {
		global.monstername[myself] = stringsetloc("Shinobeetle", "scr_monstersetup_slash_scr_monstersetup_gml_1961_0");
		global.monstermaxhp[myself] = 515;
		global.monsterhp[myself] = 515;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 320;
		global.sparepoint[myself] = 10;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_1973_0");
		global.actdesc[myself][0] = stringsetloc("Useless#analysis", "scr_monstersetup_slash_scr_monstersetup_gml_1974_0");
		global.canact[myself][1] = 1;
		global.actname[myself][1] = stringsetloc("Convince", "scr_monstersetup_slash_scr_monstersetup_gml_1977_0");
		global.actdesc[myself][1] = stringsetloc("35%#Mercy", "scr_monstersetup_slash_scr_monstersetup_gml_1978_0");
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringsetloc("S-Action", "scr_monstersetup_slash_scr_monstersetup_gml_1981_0");
		global.actsimulsus[myself][0] = 1;
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringsetloc("R-Action", "scr_monstersetup_slash_scr_monstersetup_gml_1985_0");
		global.actsimulral[myself][0] = 1;
	}

	if (global.monstertype[myself] == 74) {
		global.monstername[myself] = stringsetloc("KawKaw", "scr_monstersetup_slash_scr_monstersetup_gml_1991_0_b");
		global.monstermaxhp[myself] = 515;
		global.monsterhp[myself] = 515;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 270;
		global.sparepoint[myself] = 10;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_2003_0_b");
		global.actdesc[myself][0] = stringsetloc("Useless#analysis", "scr_monstersetup_slash_scr_monstersetup_gml_2004_0");
		global.canact[myself][1] = 1;
		global.actname[myself][1] = stringsetloc("Hoop", "scr_monstersetup_slash_scr_monstersetup_gml_2007_0_b");
		global.actdesc[myself][1] = stringsetloc("60%#Mercy", "scr_monstersetup_slash_scr_monstersetup_gml_2008_0");
		global.canact[myself][2] = 1;
		global.actname[myself][2] = stringsetloc("ShooOrCall", "scr_monstersetup_slash_scr_monstersetup_gml_2011_0_b");
		global.actdesc[myself][2] = stringsetloc("Leave#or Love", "scr_monstersetup_slash_scr_monstersetup_gml_2012_0_b");
		global.actactor[myself][2] = 4;
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringsetloc("S-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2016_0");
		global.actsimulsus[myself][0] = 1;
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringsetloc("R-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2020_0");
		global.actsimulral[myself][0] = 1;
	}

	if (global.monstertype[myself] == 75) {
		global.monstername[myself] = stringsetloc("Sheary", "scr_monstersetup_slash_scr_monstersetup_gml_2026_0");
		global.monstermaxhp[myself] = 515;
		global.monsterhp[myself] = 515;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 340;
		global.sparepoint[myself] = 10;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_2038_0_b");
		global.actdesc[myself][0] = stringsetloc("Useless#analysis", "scr_monstersetup_slash_scr_monstersetup_gml_2039_0");
		global.canact[myself][1] = 1;
		global.actname[myself][1] = stringsetloc("SalonCut", "scr_monstersetup_slash_scr_monstersetup_gml_2042_0_b");
		global.actdesc[myself][1] = stringsetloc("Relaxed#cut", "scr_monstersetup_slash_scr_monstersetup_gml_2043_0");
		global.actactor[myself][1] = 4;
		global.canact[myself][2] = 1;
		global.actname[myself][2] = stringsetloc("ValueCut", "scr_monstersetup_slash_scr_monstersetup_gml_2047_0");
		global.actdesc[myself][2] = stringsetloc("Cut#quick!", "scr_monstersetup_slash_scr_monstersetup_gml_2048_0");
		global.actactor[myself][2] = 2;
		global.canact[myself][3] = 1;
		global.actname[myself][3] = stringsetloc("HyperCut", "scr_monstersetup_slash_scr_monstersetup_gml_2052_0_b");
		global.actdesc[myself][3] = stringsetloc("Cut#FAST!!!", "scr_monstersetup_slash_scr_monstersetup_gml_2053_0");
		global.actactor[myself][3] = 1;
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringsetloc("S-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2057_0");
		global.actsimulsus[myself][0] = 1;
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringsetloc("R-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2061_0");
		global.actsimulral[myself][0] = 1;
	}

	if (global.monstertype[myself] == 76) {
		global.monstername[myself] = stringsetloc("Netskie", "scr_monstersetup_slash_scr_monstersetup_gml_2067_0");
		global.monstermaxhp[myself] = 1545;
		global.monsterhp[myself] = 1545;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 444;
		global.sparepoint[myself] = 10;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_2079_0");
		global.actdesc[myself][0] = stringsetloc("Useless#analysis", "scr_monstersetup_slash_scr_monstersetup_gml_2080_0");
		global.canact[myself][1] = 1;
		global.actname[myself][1] = stringsetloc("Faker", "scr_monstersetup_slash_scr_monstersetup_gml_2083_0");
		global.actdesc[myself][1] = stringsetloc("Touch fake#bullets", "scr_monstersetup_slash_scr_monstersetup_gml_2084_0");
		global.actactor[myself][1] = 4;
		global.canact[myself][2] = 1;
		global.actname[myself][2] = stringsetloc("Impression", "scr_monstersetup_slash_scr_monstersetup_gml_2088_0");
		global.actdesc[myself][2] = stringsetloc("Slight#Mercy", "scr_monstersetup_slash_scr_monstersetup_gml_2089_0");
		global.actsimul[myself][2] = 1;
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringsetloc("S-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2093_0");
		global.actsimulsus[myself][0] = 1;
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringsetloc("R-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2097_0");
		global.actsimulral[myself][0] = 1;
	}

	if (global.monstertype[myself] == 77) {
		global.monstername[myself] = stringsetloc("Terakota", "scr_monstersetup_slash_scr_monstersetup_gml_2103_0");
		global.monstermaxhp[myself] = 1545;
		global.monsterhp[myself] = 1545;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 400;
		global.sparepoint[myself] = 10;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_2115_0");
		global.actdesc[myself][0] = stringsetloc("Useless#analysis", "scr_monstersetup_slash_scr_monstersetup_gml_2116_0");
		global.canact[myself][1] = 1;
		global.actname[myself][1] = stringsetloc("WateringCan", "scr_monstersetup_slash_scr_monstersetup_gml_2119_0_b");
		global.actdesc[myself][1] = stringsetloc("Waters#plants", "scr_monstersetup_slash_scr_monstersetup_gml_2120_0");
		global.actactor[myself][1] = 4;
		global.canact[myself][2] = 1;
		global.actname[myself][2] = stringsetloc("SlowerCan", "scr_monstersetup_slash_scr_monstersetup_gml_2124_0");
		global.actdesc[myself][2] = stringsetloc("Waters#slower", "scr_monstersetup_slash_scr_monstersetup_gml_2125_0");
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringsetloc("S-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2128_0");
		global.actsimulsus[myself][0] = 1;
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringsetloc("R-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2132_0");
		global.actsimulral[myself][0] = 1;
	}

	if (global.monstertype[myself] == 78) {
		global.monstername[myself] = stringsetloc("???", "scr_monstersetup_slash_scr_monstersetup_gml_2138_0");
		global.monstermaxhp[myself] = 515;
		global.monsterhp[myself] = 515;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 160;
		global.sparepoint[myself] = 10;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_2150_0_b");
		global.actdesc[myself][0] = stringsetloc("Useless#analysis", "scr_monstersetup_slash_scr_monstersetup_gml_2151_0_b");
	}

	if (global.monstertype[myself] == 79) {
		global.monstername[myself] = stringsetloc("???", "scr_monstersetup_slash_scr_monstersetup_gml_2156_0_b");
		global.monstermaxhp[myself] = 515;
		global.monsterhp[myself] = 600;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 160;
		global.sparepoint[myself] = 10;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_2168_0");
		global.actdesc[myself][0] = stringsetloc("Useless#analysis", "scr_monstersetup_slash_scr_monstersetup_gml_2169_0_b");
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringsetloc("S-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2172_0");
		global.actsimulsus[myself][0] = 1;
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringsetloc("R-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2176_0");
		global.actsimulral[myself][0] = 1;
	}

	if (global.monstertype[myself] == 80) {
		global.monstername[myself] = stringsetloc("???", "scr_monstersetup_slash_scr_monstersetup_gml_2182_0_b");
		global.monstermaxhp[myself] = 515;
		global.monsterhp[myself] = 600;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 160;
		global.sparepoint[myself] = 10;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_2194_0_b");
		global.actdesc[myself][0] = stringsetloc("Useless#analysis", "scr_monstersetup_slash_scr_monstersetup_gml_2195_0");
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringsetloc("S-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2198_0");
		global.actsimulsus[myself][0] = 1;
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringsetloc("R-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2202_0");
		global.actsimulral[myself][0] = 1;
	}

	if (global.monstertype[myself] == 112) {
		global.monstername[myself] = stringsetloc("???", "scr_monstersetup_slash_scr_monstersetup_gml_2208_0");
		global.monstermaxhp[myself] = 3060;
		global.monsterhp[myself] = 3060;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 600;
		global.sparepoint[myself] = 0;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_2220_0");
		global.actdesc[myself][0] = stringsetloc("Useless#analysis", "scr_monstersetup_slash_scr_monstersetup_gml_2221_0");
		global.canact[myself][1] = 1;
		global.actname[myself][1] = stringsetloc("Spin", "scr_monstersetup_slash_scr_monstersetup_gml_2224_0");
		global.actdesc[myself][1] = stringsetloc("20%#mercy", "scr_monstersetup_slash_scr_monstersetup_gml_2225_0");
		global.canact[myself][2] = 1;
		global.actname[myself][2] = stringsetloc("Dance", "scr_monstersetup_slash_scr_monstersetup_gml_2228_0");
		global.actdesc[myself][2] = stringsetloc("20%#mercy", "scr_monstersetup_slash_scr_monstersetup_gml_2229_0");
		global.canact[myself][3] = 1;
		global.actname[myself][3] = stringsetloc("Care", "scr_monstersetup_slash_scr_monstersetup_gml_2232_0");
		global.actdesc[myself][3] = stringsetloc("20%#mercy", "scr_monstersetup_slash_scr_monstersetup_gml_2233_0");
		global.canact[myself][4] = 1;
		global.actname[myself][4] = stringsetloc("Coolpose", "scr_monstersetup_slash_scr_monstersetup_gml_2236_0_b");
		global.actdesc[myself][4] = stringsetloc("20%#mercy", "scr_monstersetup_slash_scr_monstersetup_gml_2237_0");
		global.canact[myself][5] = 1;
		global.actname[myself][5] = stringsetloc("Flatter", "scr_monstersetup_slash_scr_monstersetup_gml_2240_0");
		global.actdesc[myself][5] = stringsetloc("20%#mercy", "scr_monstersetup_slash_scr_monstersetup_gml_2241_0");
		global.canactsus[myself][0] = 0;
		global.actnamesus[myself][0] = stringsetloc("S-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2244_0");
		global.actsimulsus[myself][0] = 0;
		global.canactral[myself][0] = 0;
		global.actnameral[myself][0] = stringsetloc("R-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2248_0_b");
		global.actsimulral[myself][0] = 0;
	}

	if (global.monstertype[myself] == 113) {
		global.monstername[myself] = stringsetloc("Orange", "scr_monstersetup_slash_scr_monstersetup_gml_2254_0");
		global.monstermaxhp[myself] = 2060;
		global.monsterhp[myself] = 2060;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 400;
		global.sparepoint[myself] = 0;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_2266_0");
		global.actdesc[myself][0] = stringsetloc("Useless#analysis", "scr_monstersetup_slash_scr_monstersetup_gml_2267_0");
		global.canact[myself][1] = 1;
		global.actname[myself][1] = stringsetloc("GetAlong", "scr_monstersetup_slash_scr_monstersetup_gml_2275_0_b");
		global.actdesc[myself][1] = stringsetloc("25%#mercy", "scr_monstersetup_slash_scr_monstersetup_gml_2276_0_b");
		global.actactor[myself][1] = 4;
		global.actcost[myself][1] = 210;
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringsetloc("TPCooking", "scr_monstersetup_slash_scr_monstersetup_gml_2281_0");
		global.actdescsus[myself][0] = stringsetloc("Boost#TP", "scr_monstersetup_slash_scr_monstersetup_gml_2282_0");
		global.actsimulsus[myself][0] = 1;
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringsetloc("TPCooking", "scr_monstersetup_slash_scr_monstersetup_gml_2286_0");
		global.actdescral[myself][0] = stringsetloc("Boost#TP", "scr_monstersetup_slash_scr_monstersetup_gml_2287_0");
		global.actsimulral[myself][0] = 1;
	}

	if (global.monstertype[myself] == 114) {
		global.monstername[myself] = stringsetloc("Green", "scr_monstersetup_slash_scr_monstersetup_gml_2293_0");
		global.monstermaxhp[myself] = 2060;
		global.monsterhp[myself] = 2060;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 400;
		global.sparepoint[myself] = 0;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_2305_0");
		global.actdesc[myself][0] = stringsetloc("Useless#analysis", "scr_monstersetup_slash_scr_monstersetup_gml_2306_0");
		global.canact[myself][1] = 1;
		global.actname[myself][1] = stringsetloc("FeastX", "scr_monstersetup_slash_scr_monstersetup_gml_2314_0");
		global.actdesc[myself][1] = stringsetloc("25%#mercy", "scr_monstersetup_slash_scr_monstersetup_gml_2315_0");
		global.actactor[myself][1] = 4;
		global.actcost[myself][1] = 210;
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringsetloc("TPCooking", "scr_monstersetup_slash_scr_monstersetup_gml_2320_0");
		global.actdescsus[myself][0] = stringsetloc("Boost#TP", "scr_monstersetup_slash_scr_monstersetup_gml_2321_0");
		global.actsimulsus[myself][0] = 1;
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringsetloc("TPCooking", "scr_monstersetup_slash_scr_monstersetup_gml_2325_0");
		global.actdescral[myself][0] = stringsetloc("Boost#TP", "scr_monstersetup_slash_scr_monstersetup_gml_2326_0");
		global.actsimulral[myself][0] = 1;
	}

	if (global.monstertype[myself] == 115) {
		global.monstername[myself] = stringsetloc("Blue", "scr_monstersetup_slash_scr_monstersetup_gml_2332_0");
		global.monstermaxhp[myself] = 2060;
		global.monsterhp[myself] = 2060;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 450;
		global.sparepoint[myself] = 0;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
	}

	if (global.monstertype[myself] == 116) {
		global.monstername[myself] = stringsetloc("Yellow", "scr_monstersetup_slash_scr_monstersetup_gml_2346_0");
		global.monstermaxhp[myself] = 2060;
		global.monsterhp[myself] = 2060;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 450;
		global.sparepoint[myself] = 0;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_2358_0");
		global.actdesc[myself][0] = stringsetloc("Useless#analysis", "scr_monstersetup_slash_scr_monstersetup_gml_2359_0");
		global.canactsus[myself][1] = 1;
		global.actnamesus[myself][1] = stringsetloc("HelpOut", "scr_monstersetup_slash_scr_monstersetup_gml_2362_0");
		global.actsimulsus[myself][1] = 1;
		global.canactral[myself][1] = 1;
		global.actnameral[myself][1] = stringsetloc("HelpOut", "scr_monstersetup_slash_scr_monstersetup_gml_2366_0");
		global.actsimulral[myself][1] = 1;
	}

	if (global.monstertype[myself] == 117) {
		global.monstername[myself] = stringsetloc("Seth", "scr_monstersetup_slash_scr_monstersetup_gml_2372_0");
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.monstermaxhp[myself] = 3600;
		global.monsterhp[myself] = 3600;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 160;
		global.sparepoint[myself] = 0;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_2386_0_b");
		global.actdesc[myself][0] = stringsetloc("Useless#analysis", "scr_monstersetup_slash_scr_monstersetup_gml_2387_0");
		global.canact[myself][1] = 1;
		global.actname[myself][1] = stringsetloc("FlatterX", "scr_monstersetup_slash_scr_monstersetup_gml_2390_0_b");
		global.actdesc[myself][1] = stringsetloc("50%#Mercy", "scr_monstersetup_slash_scr_monstersetup_gml_2391_0");
		global.actactor[myself][1] = 4;
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringsetloc("S-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2395_0");
		global.actsimulsus[myself][0] = 1;
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringsetloc("R-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2399_0");
		global.actsimulral[myself][0] = 1;
	}

	if (global.monstertype[myself] == 118) {
		global.monstername[myself] = stringsetloc("Pink", "scr_monstersetup_slash_scr_monstersetup_gml_2405_0");
		global.monstermaxhp[myself] = 7000;
		global.monsterhp[myself] = 7000;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 0;
		global.sparepoint[myself] = 0;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_2417_0");
		global.canact[myself][1] = 1;
		global.actname[myself][1] = stringsetloc("Flirt", "scr_monstersetup_slash_scr_monstersetup_gml_2425_0_b");
		global.actdesc[myself][1] = stringsetloc("Doki+1", "scr_monstersetup_slash_scr_monstersetup_gml_2426_0");
		global.actcost[myself][1] = 20;
		global.actsimul[myself][1] = 1;
		global.canact[myself][2] = 1;
		global.actname[myself][2] = stringsetloc("MegaFlirt", "scr_monstersetup_slash_scr_monstersetup_gml_2431_0");
		global.actdesc[myself][2] = stringsetloc("Doki+5", "scr_monstersetup_slash_scr_monstersetup_gml_2432_0");
		global.actsimul[myself][2] = 1;
		global.actcost[myself][2] = 150;
		global.canact[myself][3] = 1;
		global.actname[myself][3] = stringsetloc("MegaFlirtX", "scr_monstersetup_slash_scr_monstersetup_gml_2436_0");
		global.actdesc[myself][3] = stringsetloc("Doki+5", "scr_monstersetup_slash_scr_monstersetup_gml_2432_0");
		global.actactor[myself][3] = 4;
		global.actcost[myself][3] = 100;
		global.canact[myself][4] = 1;
		global.actname[myself][4] = stringsetloc("GigaFlirt", "scr_monstersetup_slash_scr_monstersetup_gml_2437_0_b");
		global.actdesc[myself][4] = stringsetloc("Doki+10", "scr_monstersetup_slash_scr_monstersetup_gml_2438_0");
		global.actactor[myself][4] = 4;
		global.actcost[myself][4] = 200;
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringsetloc("Flirt", "scr_monstersetup_slash_scr_monstersetup_gml_2443_0_b");
		global.actdescsus[myself][0] = stringsetloc("Doki +1", "scr_monstersetup_slash_scr_monstersetup_gml_2444_0");
		global.actsimulsus[myself][0] = 1;
		global.actcostsus[myself][0] = 20;
		global.canactsus[myself][1] = 1;
		global.actnamesus[myself][1] = stringsetloc("MegaFlirt", "scr_monstersetup_slash_scr_monstersetup_gml_2449_0");
		global.actdescsus[myself][1] = stringsetloc("Doki +5", "scr_monstersetup_slash_scr_monstersetup_gml_2450_0");
		global.actsimulsus[myself][1] = 1;
		global.actcostsus[myself][1] = 150;
		global.canactsus[myself][2] = 1;
		global.actnamesus[myself][2] = stringsetloc("ShareFood", "scr_monstersetup_slash_scr_monstersetup_gml_2455_0");
		global.actdescsus[myself][2] = stringsetloc("Item in#Exchange#For doki", "scr_monstersetup_slash_scr_monstersetup_gml_2456_0");
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringsetloc("Flirt", "scr_monstersetup_slash_scr_monstersetup_gml_2459_0");
		global.actdescral[myself][0] = stringsetloc("Doki +1", "scr_monstersetup_slash_scr_monstersetup_gml_2460_0");
		global.actsimulral[myself][0] = 1;
		global.actcostral[myself][0] = 20;
		global.canactral[myself][1] = 1;
		global.actnameral[myself][1] = stringsetloc("MegaFlirt", "scr_monstersetup_slash_scr_monstersetup_gml_2465_0");
		global.actdescral[myself][1] = stringsetloc("Doki +5", "scr_monstersetup_slash_scr_monstersetup_gml_2466_0");
		global.actsimulral[myself][1] = 1;
		global.actcostral[myself][1] = 150;
		global.canactral[myself][2] = 1;
		global.actnameral[myself][2] = stringsetloc("LovelyBoy", "scr_monstersetup_slash_scr_monstersetup_gml_2471_0");
		global.actdescral[myself][2] = stringsetloc("Max TP#14% UP", "scr_monstersetup_slash_scr_monstersetup_gml_2472_0");
	}

	if (global.monstertype[myself] == 119) {
		global.monstername[myself] = stringsetloc("Flowery", "scr_monstersetup_slash_scr_monstersetup_gml_2477_0_b");
		global.monstermaxhp[myself] = 7000;
		global.monsterhp[myself] = 7000;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 0;
		global.sparepoint[myself] = 0;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_2489_0_b");
		global.canact[myself][1] = 1;
		global.actname[myself][1] = stringsetloc("Posey", "scr_monstersetup_slash_scr_monstersetup_gml_2492_0_b");
		global.actdesc[myself][1] = stringsetloc("10%#Mercy", "scr_monstersetup_slash_scr_monstersetup_gml_2493_0");
		global.actactor[myself][1] = 1;
		global.actcost[myself][1] = 160;
		global.canact[myself][2] = 1;
		global.actname[myself][2] = stringsetloc("PoseyZ", "scr_monstersetup_slash_scr_monstersetup_gml_2498_0");
		global.actdesc[myself][2] = stringsetloc("10%#Mercy", "scr_monstersetup_slash_scr_monstersetup_gml_2499_0");
		global.actactor[myself][2] = 4;
		global.actcost[myself][2] = 125;
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringsetloc("S-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2504_0");
		global.actsimulsus[myself][0] = 1;
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringsetloc("R-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2508_0");
		global.actsimulral[myself][0] = 1;
	}

	if (global.monstertype[myself] == 120) {
		global.monstername[myself] = stringsetloc("Ball", "scr_monstersetup_slash_scr_monstersetup_gml_2514_0");
		global.monstermaxhp[myself] = 1200;
		global.monsterhp[myself] = 1200;
		global.monsterat[myself] = 21;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 280;
		global.sparepoint[myself] = 10;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_2526_0");
		global.actdesc[myself][0] = stringsetloc("Useless#analysis", "scr_monstersetup_slash_scr_monstersetup_gml_2527_0");
		global.canact[myself][1] = 1;
		global.actname[myself][1] = stringsetloc("Flatter", "scr_monstersetup_slash_scr_monstersetup_gml_2530_0_b");
		global.actdesc[myself][1] = stringsetloc("60%#Mercy", "scr_monstersetup_slash_scr_monstersetup_gml_2531_0");
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringsetloc("S-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2534_0_b");
		global.actsimulsus[myself][0] = 1;
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringsetloc("R-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2538_0_b");
		global.actsimulral[myself][0] = 1;
	}

	if (global.monstertype[myself] == 121) {
		global.monstername[myself] = stringsetloc("Trashy Trio", "scr_monstersetup_slash_scr_monstersetup_gml_2549_0");
		global.monstermaxhp[myself] = 1200;
		global.monsterhp[myself] = 1200;
		global.monsterat[myself] = 21;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 280;
		global.sparepoint[myself] = 0;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
	}

	if (global.monstertype[myself] == 122) {
		global.monstername[myself] = stringsetloc("Nubert", "scr_monstersetup_slash_scr_monstersetup_gml_2574_0");
		global.monstermaxhp[myself] = 1200;
		global.monsterhp[myself] = 1200;
		global.monsterat[myself] = 21;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 280;
		global.sparepoint[myself] = 10;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringsetloc("Check", "scr_monstersetup_slash_scr_monstersetup_gml_2586_0");
		global.actdesc[myself][0] = stringsetloc("Useless#analysis", "scr_monstersetup_slash_scr_monstersetup_gml_2587_0");
		global.canact[myself][1] = 1;
		global.actname[myself][1] = stringsetloc("Flatter", "scr_monstersetup_slash_scr_monstersetup_gml_2590_0");
		global.actdesc[myself][1] = stringsetloc("60%#Mercy", "scr_monstersetup_slash_scr_monstersetup_gml_2591_0");
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringsetloc("S-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2594_0");
		global.actsimulsus[myself][0] = 1;
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringsetloc("R-Action", "scr_monstersetup_slash_scr_monstersetup_gml_2598_0");
		global.actsimulral[myself][0] = 1;
	}

	if (global.monstertype[myself] == 123) {
		global.monstername[myself] = stringsetloc("Example", "scr_monstersetup_slash_scr_monstersetup_gml_2593_0");
		global.monstermaxhp[myself] = 1200;
		global.monsterhp[myself] = 1200;
		global.monsterat[myself] = 16;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 280;
		global.sparepoint[myself] = 10;
		global.mercymod[myself] = 0;
		global.mercymax[myself] = 100;
	}

	if (global.monstertype[myself] == 500) {
		global.monstername[myself] = stringset("Multiboss Example");
		global.monstermaxhp[myself] = 130;
		global.monsterhp[myself] = 130;
		global.monsterat[myself] = 7;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 20;
		global.sparepoint[myself] = 10;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringset("Taunt");
		global.canact[myself][1] = 1;
		global.actname[myself][1] = stringset("SimuDance");
		global.actsimul[myself][1] = 1;
		global.canact[myself][2] = 1;
		global.actname[myself][2] = stringset("SimuFlatter");
		global.actsimul[myself][2] = 0;
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringset("CoolDance");
		global.canactsus[myself][1] = 1;
		global.actnamesus[myself][1] = stringset("SimuDance");
		global.actsimulsus[myself][1] = 1;
		global.canactsus[myself][2] = 1;
		global.actnamesus[myself][2] = stringset("SimuFlatter");
		global.actsimulsus[myself][2] = 0;
		global.canactsus[myself][3] = 1;
		global.actnamesus[myself][3] = stringset("Loner");
		global.actsimulsus[myself][3] = 1;
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringset("CoolDance");
		global.canactral[myself][1] = 1;
		global.actnameral[myself][1] = stringset("SimuDance");
		global.actsimulral[myself][1] = 1;
		global.canactral[myself][2] = 1;
		global.actnameral[myself][2] = stringset("SimuFlatter");
		global.actsimulral[myself][2] = 0;
	}

	if (global.monstertype[myself] == 501) {
		global.monstername[myself] = stringset("Multiboss C Example");
		global.monstermaxhp[myself] = 130;
		global.monsterhp[myself] = 130;
		global.monsterat[myself] = 7;
		global.monsterdf[myself] = 0;
		global.monsterexp[myself] = 0;
		global.monstergold[myself] = 20;
		global.sparepoint[myself] = 10;
		global.canact[myself][0] = 1;
		global.actname[myself][0] = stringset("Taunt");
		global.canact[myself][1] = 1;
		global.actname[myself][1] = stringset("SimuDance");
		global.actsimul[myself][1] = 1;
		global.canact[myself][2] = 1;
		global.actname[myself][2] = stringset("SimuFlatter");
		global.actsimul[myself][2] = 0;
		global.canactsus[myself][0] = 1;
		global.actnamesus[myself][0] = stringsetloc("CoolDance", "scr_monstersetup_slash_scr_monstersetup_gml_2683_0");
		global.canactsus[myself][1] = 1;
		global.actnamesus[myself][1] = stringsetloc("SimuDance", "scr_monstersetup_slash_scr_monstersetup_gml_2686_0");
		global.actsimulsus[myself][1] = 1;
		global.canactsus[myself][2] = 1;
		global.actnamesus[myself][2] = stringsetloc("SimuFlatter", "scr_monstersetup_slash_scr_monstersetup_gml_2690_0");
		global.actsimulsus[myself][2] = 0;
		global.canactsus[myself][3] = 1;
		global.actnamesus[myself][3] = stringsetloc("Loner", "scr_monstersetup_slash_scr_monstersetup_gml_2694_0");
		global.actsimulsus[myself][3] = 1;
		global.canactral[myself][0] = 1;
		global.actnameral[myself][0] = stringsetloc("CoolDance", "scr_monstersetup_slash_scr_monstersetup_gml_2699_0");
		global.canactral[myself][1] = 1;
		global.actnameral[myself][1] = stringsetloc("SimuDance", "scr_monstersetup_slash_scr_monstersetup_gml_2702_0");
		global.actsimulral[myself][1] = 1;
		global.canactral[myself][2] = 1;
		global.actnameral[myself][2] = stringsetloc("SimuFlatter", "scr_monstersetup_slash_scr_monstersetup_gml_2706_0");
		global.actsimulral[myself][2] = 0;
	}
}
