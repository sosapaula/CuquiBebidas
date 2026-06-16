namespace Datos.Models;

public class SaleItem
{
    public int Id { get; set; }
    public int SaleId { get; set; }
    public int BeverageId { get; set; }
    public int Quantity { get; set; }
    public decimal UnitPrice { get; set; }

    // Navigation
    public Sale? Sale { get; set; }
    public Beverage? Beverage { get; set; }
}
