Este directorio contiene artefactos para la base de datos generada con Entity Framework Core.

Archivos generados:
- db/initial.sql    -> Script SQL resultado de la migración inicial
- Diagrams/ER_Diagram.puml -> PlantUML con el DER (ER)
- Diagrams/Sequence_RealizarVenta.puml -> Diagrama de secuencia del caso de uso

Instrucciones rápidas:
1. Restaurar paquetes: dotnet restore
2. Aplicar migraciones (si quieres recrear la BD): dotnet ef database update --project Datos --startup-project CuquiBebidas --context Datos.ApplicationDbContext
3. Para exportar los .puml a PDF puedes usar PlantUML local o https://www.plantuml.com/ — por ejemplo:
   plantuml -tpdf Diagrams/ER_Diagram.puml
