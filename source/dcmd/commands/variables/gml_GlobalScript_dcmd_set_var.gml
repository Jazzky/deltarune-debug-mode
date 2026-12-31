function dvar_first_instance(_target)
{
    var _found = noone;
    with (_target)
    {
        _found = id;
        break;
    }
    return _found;
}

function dvar_builtins()
{
    return ["x", "y", "depth", "visible", "sprite_index", "image_index", "image_speed",
        "image_xscale", "image_yscale", "image_angle", "image_alpha", "image_blend",
        "speed", "direction", "hspeed", "vspeed", "gravity", "friction"];
}

// "arr[1][2]" -> { ok, value, path }
function dvar_read(_inst, _str)
{
    var _res = { ok: false, value: undefined, path: undefined };
    var _path = dutils_get_global_access_list(_str);
    if (_path == undefined)
        return _res;

    var _name = _path[0];
    if (!variable_instance_exists(_inst, _name) && !darray_contains(dvar_builtins(), _name))
        return _res;

    var _value = variable_instance_get(_inst, _name);
    var _len = darray_length(_path);
    for (var i = 1; i < _len; i++)
    {
        if (!dutils_isuint(_path[i]) || !is_array(_value) || real(_path[i]) >= array_length(_value))
            return _res;
        _value = _value[real(_path[i])];
    }

    _res.ok = true;
    _res.value = _value;
    _res.path = _path;
    return _res;
}

// Rebuilds nested arrays on the way back up, so it works with or without copy-on-write
function dvar_set_nested(_container, _path, _depth, _len, _value)
{
    if (_depth == _len)
        return _value;

    var _i = real(_path[_depth]);
    _container[_i] = dvar_set_nested(_container[_i], _path, _depth + 1, _len, _value);
    return _container;
}

function dvar_write(_inst, _str, _text)
{
    var _cur = dvar_read(_inst, _str);
    if (!_cur.ok)
        return false;

    var _old = _cur.value;
    if (is_array(_old) || is_struct(_old) || is_method(_old))
        return false;

    var _value = _text;
    if (!is_string(_old))
    {
        _value = dutils_parse_strvar(_text);
        if (is_string(_value) && _old != undefined)
            return false;
    }

    var _path = _cur.path;
    var _root = variable_instance_get(_inst, _path[0]);
    variable_instance_set(_inst, _path[0], dvar_set_nested(_root, _path, 1, darray_length(_path), _value));
    return true;
}
