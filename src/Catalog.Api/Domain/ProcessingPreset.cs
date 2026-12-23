namespace Catalog.Api.Domain;

public class ProcessingPreset
{
    public Guid Id { get; set; }
    public string Name { get; set; } = null!;
    public string EngineType { get; set; } = "ImageSharp";
    public string Settings { get; set; } = null!;
}
