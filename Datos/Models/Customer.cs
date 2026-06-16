namespace Datos.Models;

public class Customer
{
    public int Id { get; set; }
    public string FullName { get; set; } = null!;
    public string? Email { get; set; }

    // Navigation
    public ICollection<Sale> Sales { get; set; } = new List<Sale>();
}
