namespace Catalog.Api.DTOs;

public record ImageProcessingItem(
    string Url,
    int? CropX,
    int? CropY,
    int? CropWidth,
    int? CropHeight);
