draw_self();
image_angle += angleShift;

if (lifeTime <= lifeTimePeak)
    image_alpha = alphaMax * (lifeTime / lifeTimePeak);
else if (lifeTime > lifeTimePeak)
    image_alpha = alphaMax * (1 - ((lifeTime - lifeTimePeak) / lifeTimePeak));

lifeTime++;

if (lifeTime > lifeTimeMax)
    instance_destroy();
