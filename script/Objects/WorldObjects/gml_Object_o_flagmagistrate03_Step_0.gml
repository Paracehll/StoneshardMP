if (instance_exists(owner))
    image_alpha = 1 - ((1 - owner.alphaMin) * (1 - owner.image_alpha));
