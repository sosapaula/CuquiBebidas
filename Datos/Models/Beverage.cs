namespace Datos.Models;

public class Beverage
{
    public int Id { get; set; }
    public string Name { get; set; } = null!;
    public decimal Price { get; set; }
    public int CategoryId { get; set; }

    // Navigation
    public Category? Category { get; set; }
    public Inventory? Inventory { get; set; }
}
