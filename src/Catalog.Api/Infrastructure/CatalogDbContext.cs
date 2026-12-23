using Catalog.Api.Domain;
using Microsoft.EntityFrameworkCore;

namespace Catalog.Api.Infrastructure;

public class CatalogDbContext(DbContextOptions<CatalogDbContext> options) : DbContext(options)
{
    public DbSet<Product> Products => Set<Product>();
    public DbSet<Category> Categories => Set<Category>();
    public DbSet<ProductVariant> ProductVariants => Set<ProductVariant>();
    public DbSet<ProductImage> ProductImages => Set<ProductImage>();
    public DbSet<ProductSize> ProductSizes => Set<ProductSize>();
    public DbSet<ProductReview> ProductReviews => Set<ProductReview>();
    public DbSet<ProcessingPreset> ProcessingPresets => Set<ProcessingPreset>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.ApplyConfigurationsFromAssembly(typeof(CatalogDbContext).Assembly);

        modelBuilder.Entity<ProcessingPreset>(e => {
            e.HasKey(p => p.Id);
            e.Property(p => p.Settings).HasColumnType("jsonb");
        });

        modelBuilder.Entity<ProductImage>(e => {
            e.Property(i => i.IsProcessed).HasDefaultValue(false);
            e.HasIndex(i => i.OriginalImageId);
        });

        modelBuilder.Entity<ProcessingPreset>().HasData(
            new ProcessingPreset
            {
                Id = Guid.Parse("a1b2c3d4-0001-0001-0001-000000000001"),
                Name = "Resize 1000×1000",
                EngineType = "ImageSharp",
                Settings = """{"width":1000,"height":1000}"""
            },
            new ProcessingPreset
            {
                Id = Guid.Parse("a1b2c3d4-0001-0001-0001-000000000002"),
                Name = "White BG + Padding",
                EngineType = "ImageSharp",
                Settings = """{"width":1000,"height":1000,"bgColor":"#FFFFFF","padding":40}"""
            },
            new ProcessingPreset
            {
                Id = Guid.Parse("a1b2c3d4-0001-0001-0001-000000000003"),
                Name = "Color Correction",
                EngineType = "ImageSharp",
                Settings = """{"width":1000,"height":1000,"brightness":1.05,"contrast":1.1}"""
            }
            );
    }
}
