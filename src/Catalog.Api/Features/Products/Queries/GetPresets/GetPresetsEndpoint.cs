using Catalog.Api.Infrastructure;
using Microsoft.EntityFrameworkCore;

namespace Catalog.Api.Features.Products.Queries.GetPresets;

public static class GetPresetsEndpoint
{
    public static async Task<IResult> Handle(CatalogDbContext db, CancellationToken ct)
    {
        var presets = await db.ProcessingPresets
            .Select(p => new { p.Id, p.Name, p.EngineType, p.Settings })
            .ToListAsync(ct);

        return Results.Ok(presets);
    }
}
