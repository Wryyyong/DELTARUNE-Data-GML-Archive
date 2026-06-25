enum UnknownEnum {
	Value_1421 = 1421,
	Value_1422,
	Value_1423,
	Value_1424,
	Value_1425
}

_parent = -4;
_flag = -1;
_text = [];
_text_index = 0;
_enabled = false;

init = function(arg0, arg1) {
	_parent = arg0;
	_flag = arg1;
};

enable = function() {
	_enabled = true;
	_text = init_descriptions(_flag);
	_text_index = scr_flag_get(_flag);
};

disable = function() {
	_enabled = false;
};

init_descriptions = function(arg0) {
	var descriptions = [];

	switch (arg0) {
		case UnknownEnum.Value_1421:
			descriptions = [stringsetloc("-Normal-\nYour everyday\nSusie. Can't\ndeny the\nclassics.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_38_0"), stringsetloc("-Ponytail-\nA horse tail\ncould appeal\nto\nungulates?", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_39_0"), stringsetloc("-Royal Bob-\nHas a needle\nthat could\ndouble as a\nweapon.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_40_0"), stringsetloc("-Duck Tiara-\nThis outfit\nsucks. You\nare going to\nlose points.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_41_0"), stringsetloc("-Fresh Swish-\nWhip your\nhair around\nto cut grass\nor beat foes.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_42_0"), stringsetloc("-Princey-\nSeen in the\nboys role of\nTakarabazooka.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_43_0")];
			break;

		case UnknownEnum.Value_1422:
			descriptions = [stringsetloc("-Dark Jacket-\nIncreases\naptitude\ntowards\naxe and gun.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_48_0"), stringsetloc("-Rip Jacket-\nHigh quality\njacket, with\nhigh quality\nrips.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_49_0"), stringsetloc("-Similar Hood-\nSports could\nbe committed\nin a cool\nclimate.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_50_0"), stringsetloc("-Duck-\nThis outfit\nsucks. You\nare going to\nlose points.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_51_0"), stringsetloc("-Lancer Shirt-\nA shirt that\nprotects\nagainst\nLancers.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_52_0"), stringsetloc("-Royal Dress-\nThe pinnacle\nof elegance,\nyou will look\nnormal&good.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_53_0"), stringsetloc("-Swag Jacket-\nThe King of\ncasual\nfashion,\nare you ready?", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_54_0"), stringsetloc("-Tuxusie-\nPart of her\nrarely seen\nFormal Form.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_55_0")];
			break;

		case UnknownEnum.Value_1423:
			descriptions = [stringsetloc("-SusiePant-\nTrousers with\nlarge pocket\nto hold\nmultiple gun.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_60_0"), stringsetloc("-Shorter-\nExpose ankle\nto elements\nto make it\nstronger.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_61_0"), stringsetloc("-Bagi-\nMighty nature\ncannot fell\nthe casual\nloose thread.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_62_0"), stringsetloc("-Duck-\nThis outfit\nsucks. You\nare going to\nlose points.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_63_0"), stringsetloc("-White Pant-\nBut what if\nyou spill\nsomething\nwhen eating.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_64_0"), stringsetloc("-Gray Pants-\nSafe if you\nspill gray\nfood.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_65_0"), stringsetloc("-Blackpants2-\nRalsei's\nlost fur will\nstand out.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_66_0")];
			break;

		case UnknownEnum.Value_1424:
			descriptions = [stringsetloc("-No Hat-\nLittle swag,\nbut easier\nto fire a\ngun.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_71_0"), stringsetloc("-Casual Hat-\nAppearance\nof enjoying\nthe sport\nor sports.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_72_0"), stringsetloc("-Second Hat-\nSomeone put\nin the same\nhat twice.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_73_0"), stringsetloc("-Tiara-\nA princesses\nappearance\ngives a royal\ntreatment.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_74_0"), stringsetloc("-Silk-\nNamed from a\nsong mix of\nsoda + milk.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_75_0")];
			break;

		case UnknownEnum.Value_1425:
			descriptions = [stringsetloc("-Susie Shoesy-\nAlready\nbroken in,\neasier to\nrun and gun.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_80_0"), stringsetloc("-Brown Leg-\nIt's a\nshoes\nused for\nbrown.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_81_0"), stringsetloc("-Black Flats-\nIt will cool\nyour ankles\nwith the\nlow coverage.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_82_0"), stringsetloc("-Duck-\nThis outfit\nsucks. You\nare going to\nlose points.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_83_0"), stringsetloc("-Glass Shoes-\nRalsei might\nturn back to\na pumpkin\nor mouse.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_84_0"), stringsetloc("-Brown Shoe-\nA shoe made\nof a sturdy\nbrown, like\ndirt.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_85_0"), stringsetloc("-Blackshoes3-\nMaybe there\nwas only 2.", "obj_ch5_LW07_thrashfit_description_slash_Create_0_gml_86_0")];
			break;
	}

	return descriptions;
};

clean_up = function() {
	instance_destroy();
};
