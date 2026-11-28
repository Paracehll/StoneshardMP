var count = 0;
var activeObj = -4;
var wall = -4;
var wallArary = [4071, 4074, 4075, 4076, 4077, 4079];

for (var i = 0; i < array_length(wallArary); i++)
{
    wall = instance_position(x, y, wallArary[i]);
    
    if (wall)
        break;
}

if (destroy && wall)
{
    if (wall)
        instance_destroy(wall);
    
    if (frameNumber == -1 && spawnObj == -4)
        instance_destroy();
}

if (spawnObj == -4)
{
    if (wall)
        activeObj = wall;
}
else
{
    activeObj = instance_create_depth(x - 13, y - 13, 0, spawnObj);
    
    if (frameNumber == -1)
        instance_destroy();
}

if (frameNumber != -1 && activeObj)
{
    activeObj.image_index = frameNumber;
    instance_destroy();
}

count++;

if (count >= 5000)
    instance_destroy();
