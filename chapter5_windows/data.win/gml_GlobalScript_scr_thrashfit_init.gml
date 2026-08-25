enum UnknownEnum {
	Value_0,
	Value_3 = 3,
	Value_1421 = 1421,
	Value_1422,
	Value_1423,
	Value_1424,
	Value_1425
}

function scr_thrashfit_init() {
}

function scr_thrashfit_is_duck() {
	return global.flag[UnknownEnum.Value_1421] == UnknownEnum.Value_3 && global.flag[UnknownEnum.Value_1422] == UnknownEnum.Value_3 && global.flag[UnknownEnum.Value_1423] == UnknownEnum.Value_3 && global.flag[UnknownEnum.Value_1425] == UnknownEnum.Value_3;
}

function scr_thrashfit_is_normal() {
	return global.flag[UnknownEnum.Value_1421] == UnknownEnum.Value_0 && global.flag[UnknownEnum.Value_1424] == UnknownEnum.Value_0 && global.flag[UnknownEnum.Value_1422] == UnknownEnum.Value_0 && global.flag[UnknownEnum.Value_1423] == UnknownEnum.Value_0 && global.flag[UnknownEnum.Value_1425] == UnknownEnum.Value_0;
}
