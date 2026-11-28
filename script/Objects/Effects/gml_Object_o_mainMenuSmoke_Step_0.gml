event_inherited();
noiseX += lengthdir_x(noiseSpeed, noiseAngle);
noiseY += lengthdir_y(noiseSpeed, noiseAngle);

if (noiseX > noiseSize)
    noiseX = 0;

if (noiseY < -noiseSize)
    noiseY = 0;
