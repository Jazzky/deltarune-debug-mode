var lst = argument0;

var lookup = lst;
for (var i = 1; i < argument_count; i++) {
	var _index = argument[i];

	if (_index < 0) {
		var _temp_len = darray_length(lookup);
		_index = _temp_len + _index;
	}

	lookup = lookup[_index];
}

return (lookup);
