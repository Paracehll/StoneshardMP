# Skill animation synchronization

Run `dotnet run -c Release --project tests/SkillAnimations` from the repository root with .NET 10.
The harness uses the production player interpolation, effect manager, stream and packet bodies.
It substitutes in-memory instances and a recorded transport for GameMaker and the network.

The packet count covers 32 stationary sprites advancing one frame per tick for 60 ticks,
starting together in an ordinary scan. Creation hooks can also send a first frame immediately.
Moving projectiles, changing opacity and manual frame changes require additional samples.

## In-game checks

Restart both games with protocol 5023. Try these from each side of a shared room:

1. Walk, turn, aim a charged skill, then cancel. Check the direction and both charge layers.
2. Cast Impulse, fire a projectile and use Melting Ray. Watch the caster's lean, the projectile
   or beam and the target flash. Check that damage and cooldowns apply once.
3. Repeat with simulated network delay and overlapping casts. Check for frozen frames,
   flashes that play twice, and effects left after changing floors or disconnecting.
