using System;
using Microsoft.EntityFrameworkCore.Migrations;

#nullable disable

#pragma warning disable CA1814 // Prefer jagged arrays over multidimensional

namespace Catalog.Api.Migrations
{
    /// <inheritdoc />
    public partial class AddImageProcessing : Migration
    {
        /// <inheritdoc />
        protected override void Up(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.AddColumn<bool>(
                name: "is_processed",
                table: "product_images",
                type: "boolean",
                nullable: false,
                defaultValue: false);

            migrationBuilder.AddColumn<Guid>(
                name: "original_image_id",
                table: "product_images",
                type: "uuid",
                nullable: true);

            migrationBuilder.CreateTable(
                name: "processing_presets",
                columns: table => new
                {
                    id = table.Column<Guid>(type: "uuid", nullable: false),
                    name = table.Column<string>(type: "text", nullable: false),
                    engine_type = table.Column<string>(type: "text", nullable: false),
                    settings = table.Column<string>(type: "jsonb", nullable: false)
                },
                constraints: table =>
                {
                    table.PrimaryKey("pk_processing_presets", x => x.id);
                });

            migrationBuilder.InsertData(
                table: "processing_presets",
                columns: new[] { "id", "engine_type", "name", "settings" },
                values: new object[,]
                {
                    { new Guid("a1b2c3d4-0001-0001-0001-000000000001"), "ImageSharp", "Resize 1000×1000", "{\"width\":1000,\"height\":1000}" },
                    { new Guid("a1b2c3d4-0001-0001-0001-000000000002"), "ImageSharp", "White BG + Padding", "{\"width\":1000,\"height\":1000,\"bgColor\":\"#FFFFFF\",\"padding\":40}" },
                    { new Guid("a1b2c3d4-0001-0001-0001-000000000003"), "ImageSharp", "Color Correction", "{\"width\":1000,\"height\":1000,\"brightness\":1.05,\"contrast\":1.1}" }
                });

            migrationBuilder.CreateIndex(
                name: "ix_product_images_original_image_id",
                table: "product_images",
                column: "original_image_id");
        }

        /// <inheritdoc />
        protected override void Down(MigrationBuilder migrationBuilder)
        {
            migrationBuilder.DropTable(
                name: "processing_presets");

            migrationBuilder.DropIndex(
                name: "ix_product_images_original_image_id",
                table: "product_images");

            migrationBuilder.DropColumn(
                name: "is_processed",
                table: "product_images");

            migrationBuilder.DropColumn(
                name: "original_image_id",
                table: "product_images");
        }
    }
}
