namespace Catalog.Api.Infrastructure.ImageProcessing;

public interface IImageProcessor
{
    Task<Stream> ProcessAsync(Stream input, ProcessingOptions options, CancellationToken ct);
}
