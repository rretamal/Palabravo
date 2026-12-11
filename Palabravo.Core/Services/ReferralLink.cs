using System.Globalization;
using System.Text.RegularExpressions;
using Palabravo.Core.Models;

namespace Palabravo.Core.Services;

public static partial class ReferralLink
{
    public static string? PuzzleFromCode(string? code)
    {
        var value = code?.Trim().ToLowerInvariant() ?? "";
        if (int.TryParse(value, out var number) && number is >= 1 and <= 9999) return $"puzzle-{number:00}";
        return PuzzleId().IsMatch(value) || TryGetDailyDate(value, out _) ? value : null;
    }
    public static bool TryGetDailyDate(string id, out DateOnly date)
    {
        date = default;
        return id.StartsWith("daily-", StringComparison.Ordinal) && id.Length == 16
            && DateOnly.TryParseExact(id[6..], "yyyy-MM-dd", CultureInfo.InvariantCulture,
                DateTimeStyles.None, out date);
    }

    public static PuzzleMode ModeFor(string id) => TryGetDailyDate(id, out _)
        ? PuzzleMode.SharedDaily : PuzzleMode.Challenge;

    public static string? Parse(Uri uri) => uri.Scheme == "https" && uri.Host == "palabravo.app" &&
        uri.IsDefaultPort && uri.AbsolutePath.StartsWith("/reto/", StringComparison.Ordinal)
        ? PuzzleFromCode(uri.AbsolutePath[6..]) : null;
    public static string Build(string puzzleId) => $"https://palabravo.app/reto/{Uri.EscapeDataString(puzzleId)}";
    [GeneratedRegex("^puzzle-(0[1-9]|[1-9][0-9]{1,3})$")] private static partial Regex PuzzleId();
}
