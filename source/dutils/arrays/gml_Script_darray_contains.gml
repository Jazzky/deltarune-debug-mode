var lst = argument0;
var data = argument1;

for (var i = 0; i < array_length(lst); i++)
{
    if (lst[i] == data)
        return true;
}

return false;
