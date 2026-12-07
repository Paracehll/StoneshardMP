if (inputValue != 0)
    instanceDepthUpdate(currentInstance, inputValue);

if (cancelValue)
{
    currentIndex = 0;
    currentInstance = -4;
    state = 0;
    exit;
}
