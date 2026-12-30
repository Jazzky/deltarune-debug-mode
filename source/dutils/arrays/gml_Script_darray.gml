var _size = argument_count;
var _res = array_create(0);

for (var i = 0; i < _size; i++) {
	_res[i] = argument[i];
}

_res[_size] = undefined;
return (_res);
