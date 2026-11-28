event_inherited();

if (positionIsValid)
{
    previousX = nextX;
    previousY = nextY;
    nextX = owner.stX;
    nextY = owner.stY;
}
else
{
    nextX = owner.stX;
    nextY = owner.stY;
    previousX = nextX;
    previousY = nextY;
    velocity = irandom_range(1, 10) * choose(-1, 1);
    positionIsValid = true;
}

velocity += (abs(nextX - previousX) * random_range(speedMin, speedMax));
velocity += (-weight * (angle - angleRest));
velocity += (-damping * velocity);
velocity += (sign(velocity) * random_range(velocityMin, velocityMax) * global.spriteangle);
angle += velocity;

if (angleHasCollision && angle < angleRest)
{
    angle = angleRest;
    velocity *= -0.5;
}

image_angle = angle;
