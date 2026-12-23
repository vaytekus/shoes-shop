using Catalog.Api.DTOs;
using MediatR;

namespace Catalog.Api.Features.Products.Commands.Images.ProcessImages;

public record ProcessImagesCommand(
    Guid VariantId,
    Guid PresetId,
    IEnumerable<ImageProcessingItem> Images) : IRequest<IEnumerable<string>>;
