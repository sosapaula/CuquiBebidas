using Microsoft.EntityFrameworkCore;
using Microsoft.EntityFrameworkCore.Design;

namespace Datos;

public class DesignTimeDbContextFactory : IDesignTimeDbContextFactory<ApplicationDbContext>
{
    public ApplicationDbContext CreateDbContext(string[] args)
    {
        var optionsBuilder = new DbContextOptionsBuilder<ApplicationDbContext>();
        // Archivo SQLite local en la carpeta del proyecto
        optionsBuilder.UseSqlite("Data Source=cuqui.db");
        return new ApplicationDbContext(optionsBuilder.Options);
    }
}
