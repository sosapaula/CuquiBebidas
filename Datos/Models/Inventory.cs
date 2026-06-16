namespace Datos.Models;

public class Inventory
{
    public int Id { get; set; }
    public int BeverageId { get; set; }
    public int Quantity { get; set; }

    // Navigation
    public Beverage? Beverage { get; set; }
}
