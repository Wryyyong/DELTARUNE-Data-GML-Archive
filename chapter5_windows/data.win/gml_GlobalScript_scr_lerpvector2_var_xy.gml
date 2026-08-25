function scr_lerpvector2_var_xy() {
	var _endingValue = new Vector2(argument[2], argument[3]);

	if (argument_count < 6)
		___lerpvar = scr_lerpvector2_var_instance(id, argument[0], argument[1], _endingValue, argument[4]);
	else
		___lerpvar = scr_lerpvector2_var_instance(id, argument[0], argument[1], _endingValue, argument[4], argument[5], argument[6]);

	return ___lerpvar;
}
