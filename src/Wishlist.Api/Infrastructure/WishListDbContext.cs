using Microsoft.EntityFrameworkCore;
using Wishlist.Api.Domain;

namespace Wishlist.Api.Infrastructure;

public class WishListDbContext(DbContextOptions<WishListDbContext> options) : DbContext(options)
{
    public DbSet<WishlistItem> WishlistItems => Set<WishlistItem>();

    protected override void OnModelCreating(ModelBuilder modelBuilder)
    {
        modelBuilder.Entity<WishlistItem>(e => {
            e.HasKey(i => i.Id);
            e.HasIndex(i => i.CustomerId);
            e.Property(i => i.Price).HasPrecision(18, 2);
        });
    }
}
