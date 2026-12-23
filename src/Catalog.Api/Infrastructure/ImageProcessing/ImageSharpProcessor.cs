using SixLabors.ImageSharp;
using SixLabors.ImageSharp.Formats.Jpeg;
using SixLabors.ImageSharp.PixelFormats;
using SixLabors.ImageSharp.Processing;

namespace Catalog.Api.Infrastructure.ImageProcessing;

public class ImageSharpProcessor : IImageProcessor
{
    public async Task<Stream> ProcessAsync(Stream input, ProcessingOptions options, CancellationToken ct)
    {
        using var image = await Image.LoadAsync<Rgba32>(input, ct);

        if (options.CropX is not null && options.CropY is not null
            && options.CropWidth is not null && options.CropHeight is not null)
        {
            var rect = new Rectangle(
                options.CropX.Value, options.CropY.Value,
                options.CropWidth.Value, options.CropHeight.Value);

            image.Mutate(x => x.Crop(rect));
        }

        if (options.Brightness is not null)
        {
            image.Mutate(x => x.Brightness(options.Brightness.Value));
        }

        if (options.Contrast is not null)
        {
            image.Mutate(x => x.Contrast(options.Contrast.Value));
        }

        if (options.Width is not null && options.Height is not null)
        {
            var padding = options.Padding ?? 0;
            var targetW = options.Width.Value - padding * 2;
            var targetH = options.Height.Value - padding * 2;

            image.Mutate(x => x.Resize(new ResizeOptions
            {
                Size = new Size(targetW, targetH), Mode = ResizeMode.Pad
            }));

        }

        if (options.BackgroundColor is not null)
        {
            image.Mutate(x => x.BackgroundColor(Color.ParseHex(options.BackgroundColor)));
        }

        var result = new MemoryStream();
        await image.SaveAsync(result, new JpegEncoder
        {
            Quality = 90
        }, ct);

        result.Position = 0;
        return result;
    }
}
