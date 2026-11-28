imageIndex += imageSpeed;

if (imageIndex >= imageIndexMax)
    imageIndex = 0;

shadowIndex = imageIndexMax + 1 + imageIndex;
event_inherited();
