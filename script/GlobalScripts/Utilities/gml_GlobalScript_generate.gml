function generate()
{
    for (var i = 0; i < width; i++)
    {
        for (var j = 0; j < height; j++)
        {
            var zz = getPerlinNoise_2D(i, j, 100);
            perlinWeightArray[i][j] = (70 + zz) - (j * 7) - (i * 4);
        }
    }
}
