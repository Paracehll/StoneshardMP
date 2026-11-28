event_inherited();

with (o_GwynellHouseSecretCellar)
{
    if (image_xscale == 1)
        instance_destroy(other.id);
}
