var size = argument0;
var default_val = argument1;

var res = array_create(size, default_val);
res[size] = undefined;

return (res);
