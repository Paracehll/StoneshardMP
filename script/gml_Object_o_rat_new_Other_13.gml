percent = scr_approach(percent, 100, spd);
percentNormalized = percent / 100;
x = lerp(startX, endX, percentNormalized);
y = lerp(startY, endY, percentNormalized);
