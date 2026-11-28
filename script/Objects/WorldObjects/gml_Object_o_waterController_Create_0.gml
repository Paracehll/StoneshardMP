if (instance_number(object_index) > 1)
{
    instance_destroy();
    exit;
}

depth = 0;
rendersArray = [instance_create_depth(x, y, 145, o_waterBottomRender), instance_create_depth(x, y, 115, o_waterMiddleRender), instance_create_depth(x, y, 105, o_waterTopRender)];
rendersArrayLength = array_length(rendersArray);
wavesImageIndex = 0;
wavesImageNumber = 23;
wavesImageSpeed = 0.3;
riverImageIndex = 0;
riverImageNumber = 24;
riverImageSpeed = 0.4;
time = 0;
timeStep = 0.05;
