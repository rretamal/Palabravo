using Palabravo.Core.Services;

namespace Palabravo.Tests;

public sealed class ReferralLinkTests
{
    [Theory]
    [InlineData("https://palabravo.app/reto/puzzle-07", "puzzle-07")]
    [InlineData("https://palabravo.app/reto/07", "puzzle-07")]
    [InlineData("https://palabravo.app/reto/daily-2026-12-11", "daily-2026-12-11")]
    [InlineData("https://palabravo.app/reto/daily-2026-02-29", null)]
    [InlineData("https://palabravo.app/reto/daily-2026-12-11/extra", null)]
    [InlineData("https://palabravo.app:444/reto/daily-2026-12-11", null)]
    [InlineData("https://evil.example/reto/puzzle-07", null)]
    [InlineData("http://palabravo.app/reto/puzzle-07", null)]
    [InlineData("https://palabravo.app/reto/puzzle-31", "puzzle-31")]
    [InlineData("https://palabravo.app/reto/puzzle-07/extra", null)]
    public void Accepts_only_valid_challenge_identifiers_on_the_canonical_https_host(string url, string? expected) =>
        Assert.Equal(expected, ReferralLink.Parse(new Uri(url)));
    [Theory]
    [InlineData("daily-2026-12-11", Palabravo.Core.Models.PuzzleMode.SharedDaily)]
    [InlineData("puzzle-07", Palabravo.Core.Models.PuzzleMode.Challenge)]
    public void Shared_daily_does_not_use_the_current_daily_or_path_mode(string id, Palabravo.Core.Models.PuzzleMode expected)
    {
        Assert.Equal(id, ReferralLink.Parse(new Uri(ReferralLink.Build(id))));
        Assert.Equal(expected, ReferralLink.ModeFor(id));
    }
}
