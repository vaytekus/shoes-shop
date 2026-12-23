using System.Text.Json;
using Catalog.Api.Domain;
using Catalog.Api.Infrastructure;
using Catalog.Api.Infrastructure.ImageProcessing;
using MediatR;
using Microsoft.EntityFrameworkCore;
using IImageProcessor=Catalog.Api.Infrastructure.ImageProcessing.IImageProcessor;

namespace Catalog.Api.Features.Products.Commands.Images.ProcessImages;

public class ProcessImagesHandler(
    CatalogDbContext db,
    BlobStorageService blobService,
    IImageProcessor processor) : IRequestHandler<ProcessImagesCommand, IEnumerable<string>>
{
    public async Task<IEnumerable<string>> Handle(ProcessImagesCommand request, CancellationToken ct)
    {
        var preset = await db.ProcessingPresets
            .FirstOrDefaultAsync(p => p.Id == request.PresetId, ct);

        if (preset is null)
        {
            return Enumerable.Empty<string>();
        }

        var settings = JsonSerializer.Deserialize<PresetSettings>(preset.Settings,
            new JsonSerializerOptions { PropertyNameCaseInsensitive = true })!;

        var processedUrls = new List<string>();

        foreach (var item in request.Images)
        {
            var originalImage = await db.ProductImages
              .FirstOrDefaultAsync(i => i.Url == item.Url && !i.IsProcessed, ct);

            if (originalImage is null)
            {
              continue;
            }

            await using var inputStream = await blobService.DownloadAsync(item.Url, ct);

            var options = new ProcessingOptions
            {
              Width = settings.Width,
              Height = settings.Height,
              BackgroundColor = settings.BgColor,
              Padding = settings.Padding,
              Brightness = settings.Brightness,
              Contrast = settings.Contrast,
              CropX = item.CropX,
              CropY = item.CropY,
              CropWidth = item.CropWidth,
              CropHeight = item.CropHeight,
            };

            await using var outputStream = await processor.ProcessAsync(inputStream, options, ct);

            var originalUri = new Uri(item.Url);
            var originalPath = originalUri.AbsolutePath;
            var ext = Path.GetExtension(originalPath);
            var nameWithoutExt = originalPath[..^ext.Length];
            var processedBlobName = $"{nameWithoutExt}_processed{ext}"
              .TrimStart('/').Substring(blobService.ContainerName.Length + 1);

            var processedUrl = await blobService.UploadStreamAsync(
              outputStream, processedBlobName, "image/jpeg", ct);

            var processedImage = new ProductImage
            {
              Id = Guid.NewGuid(),
              VariantId = request.VariantId,
              Url = processedUrl,
              SortOrder = originalImage.SortOrder,
              OriginalImageId = originalImage.Id,
              IsProcessed = true,
            };

            db.ProductImages.Add(processedImage);
            processedUrls.Add(processedUrl);
        }

        await db.SaveChangesAsync(ct);
        return processedUrls;
    }
}
internal record PresetSettings
{
    public int? Width { get; init; }
    public int? Height { get; init; }
    public string? BgColor { get; init; }
    public int? Padding { get; init; }
    public float? Brightness { get; init; }
    public float? Contrast { get; init; }
}