using Catalog.Api.DTOs;
using MediatR;

namespace Catalog.Api.Features.Products.Commands.Images.ProcessImages;

public static class ProcessImagesEndpoint
{
    public record ProcessImagesRequest(
        Guid PresetId,
        IEnumerable<ImageProcessingItem> Images);

    public static async Task<IResult> Handle(
        Guid id,
        Guid variantId,
        ProcessImagesRequest request,
        ISender sender,
        CancellationToken ct)
    {
        var urls = await sender.Send(
            new ProcessImagesCommand(variantId, request.PresetId, request.Images), ct);

        if (!urls.Any())
        {
            return Results.NotFound();
        }

        return Results.Ok(new { urls });
    }
}
