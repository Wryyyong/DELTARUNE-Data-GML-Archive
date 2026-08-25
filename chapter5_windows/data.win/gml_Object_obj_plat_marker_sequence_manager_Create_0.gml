sequences = {};
sequence_functions = {};

advance = function(arg0, arg1) {
	arg0 = string(arg0);
	var _ii = variable_struct_get(sequences, arg0);

	if (!variable_struct_exists(sequences, arg0))
		variable_struct_set(sequences, arg0, 0);

	if (arg1 <= (variable_struct_get(sequences, arg0) + 1))
		variable_struct_set(sequences, arg0, arg1);
	else
		variable_struct_set(sequences, arg0, 0);

	if (variable_struct_get(sequences, arg0) > _ii) {
		if (variable_struct_exists(sequence_functions, arg0)) {
			var v = variable_struct_get(sequence_functions, arg0);

			if (array_length(v) <= arg1 && is_method(v[arg1 - 1]))
				v[arg1 - 1]();
		}
	}
};

register_event = function(arg0, arg1, arg2) {
	arg1--;
	arg0 = string(arg0);

	if (!variable_struct_exists(sequence_functions, arg0))
		variable_struct_set(sequence_functions, arg0, []);

	array_set(variable_struct_get(sequence_functions, arg0), arg1, arg2);
};
