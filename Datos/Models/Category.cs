namespace Datos.Models;

public class Category
{
    public int Id { get; set; }
    public string Name { get; set; } = null!;

    // Navigation
    public ICollection<Beverage> Beverages { get; set; } = new List<Beverage>();
}
