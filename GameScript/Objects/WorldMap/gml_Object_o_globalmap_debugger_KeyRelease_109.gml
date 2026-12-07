drawIndex--;

if (drawIndex < 0)
    drawIndex = array_length(map) - 1;

drawLayer = map[drawIndex];
