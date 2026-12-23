namespace Catalog.Api.Infrastructure.ImageProcessing;

public record ProcessingOptions
{
    public int? Width { get; init; }
    public int? Height { get; init; }
    public int? CropX { get; init; }
    public int? CropY { get; init; }
    public int? CropWidth { get; init; }
    public int? CropHeight { get; init; }
    public string? BackgroundColor { get; init; }
    public int? Padding { get; init; }
    public float? Brightness { get; init; }
    public float? Contrast { get; init; }
}
