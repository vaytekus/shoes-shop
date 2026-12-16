using Microsoft.EntityFrameworkCore;
using Wishlist.Api.Domain;

namespace Wishlist.Api.Infrastructure;

public class WishlistRepository(WishListDbContext context) : IWishlistRepository
{
    public async Task<CustomerWishlist?> GetWishlistAsync(string customerId, CancellationToken ct = default)
    {
        var items = await context.WishlistItems
            .AsNoTracking()
            .Where(i => i.CustomerId == customerId)
            .ToListAsync(ct);

        return items.Count == 0
            ? null
            : new CustomerWishlist{CustomerId = customerId, Items = items};
    }

    public async Task<CustomerWishlist> SaveWishlistAsync(CustomerWishlist wishlist, CancellationToken ct = default)
    {
        var existing = await context.WishlistItems
            .Where(i => i.CustomerId == wishlist.CustomerId)
            .ToListAsync(ct);

        context.WishlistItems.RemoveRange(existing);

        var newItems = wishlist.Items
            .Select(i => new WishlistItem
            {
                Id = Guid.NewGuid(),
                CustomerId = wishlist.CustomerId,
                ProductId = i.ProductId,
                ProductName = i.ProductName,
                Price = i.Price,
                ImageUrl = i.ImageUrl,
                Section = i.Section,
                CategoryName = i.CategoryName,
            })
            .ToList();

        await context.WishlistItems.AddRangeAsync(newItems, ct);
        await context.SaveChangesAsync(ct);

        return new CustomerWishlist{CustomerId = wishlist.CustomerId, Items = newItems};
    }

    public async Task DeleteWishlistAsync(string customerId, CancellationToken ct = default)
    {
        await context.WishlistItems
            .Where(i => i.CustomerId == customerId)
            .ExecuteDeleteAsync(ct);
    }
}
