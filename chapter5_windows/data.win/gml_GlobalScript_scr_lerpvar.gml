function scr_lerpvar() {
	var _id = self;

	if (!is_struct(self))
		_id = id;

	if (argument_count < 6)
		___lerpvar = scr_lerpvar_instance(_id, argument[0], argument[1], argument[2], argument[3]);
	else
		___lerpvar = scr_lerpvar_instance(_id, argument[0], argument[1], argument[2], argument[3], argument[4], argument[5]);

	return ___lerpvar;
}

function scr_lerpcol() {
	if (argument_count < 6)
		___lerpvar = scr_lerpcol_instance(id, argument[0], argument[1], argument[2], argument[3]);
	else
		___lerpvar = scr_lerpcol_instance(id, argument[0], argument[1], argument[2], argument[3], argument[4], argument[5]);

	return ___lerpvar;
}
