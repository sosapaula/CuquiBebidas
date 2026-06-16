CREATE TABLE IF NOT EXISTS "__EFMigrationsHistory" (
    "MigrationId" TEXT NOT NULL CONSTRAINT "PK___EFMigrationsHistory" PRIMARY KEY,
    "ProductVersion" TEXT NOT NULL
);

BEGIN TRANSACTION;

CREATE TABLE "Categories" (
    "Id" INTEGER NOT NULL CONSTRAINT "PK_Categories" PRIMARY KEY AUTOINCREMENT,
    "Name" TEXT NOT NULL
);

CREATE TABLE "Customers" (
    "Id" INTEGER NOT NULL CONSTRAINT "PK_Customers" PRIMARY KEY AUTOINCREMENT,
    "FullName" TEXT NOT NULL,
    "Email" TEXT NULL
);

CREATE TABLE "Beverages" (
    "Id" INTEGER NOT NULL CONSTRAINT "PK_Beverages" PRIMARY KEY AUTOINCREMENT,
    "Name" TEXT NOT NULL,
    "Price" TEXT NOT NULL,
    "CategoryId" INTEGER NOT NULL,
    CONSTRAINT "FK_Beverages_Categories_CategoryId" FOREIGN KEY ("CategoryId") REFERENCES "Categories" ("Id") ON DELETE RESTRICT
);

CREATE TABLE "Sales" (
    "Id" INTEGER NOT NULL CONSTRAINT "PK_Sales" PRIMARY KEY AUTOINCREMENT,
    "Date" TEXT NOT NULL,
    "CustomerId" INTEGER NOT NULL,
    "Total" TEXT NOT NULL,
    CONSTRAINT "FK_Sales_Customers_CustomerId" FOREIGN KEY ("CustomerId") REFERENCES "Customers" ("Id") ON DELETE CASCADE
);

CREATE TABLE "Inventories" (
    "Id" INTEGER NOT NULL CONSTRAINT "PK_Inventories" PRIMARY KEY AUTOINCREMENT,
    "BeverageId" INTEGER NOT NULL,
    "Quantity" INTEGER NOT NULL,
    CONSTRAINT "FK_Inventories_Beverages_BeverageId" FOREIGN KEY ("BeverageId") REFERENCES "Beverages" ("Id") ON DELETE CASCADE
);

CREATE TABLE "SaleItems" (
    "Id" INTEGER NOT NULL CONSTRAINT "PK_SaleItems" PRIMARY KEY AUTOINCREMENT,
    "SaleId" INTEGER NOT NULL,
    "BeverageId" INTEGER NOT NULL,
    "Quantity" INTEGER NOT NULL,
    "UnitPrice" TEXT NOT NULL,
    CONSTRAINT "FK_SaleItems_Beverages_BeverageId" FOREIGN KEY ("BeverageId") REFERENCES "Beverages" ("Id") ON DELETE RESTRICT,
    CONSTRAINT "FK_SaleItems_Sales_SaleId" FOREIGN KEY ("SaleId") REFERENCES "Sales" ("Id") ON DELETE CASCADE
);

CREATE INDEX "IX_Beverages_CategoryId" ON "Beverages" ("CategoryId");

CREATE UNIQUE INDEX "IX_Inventories_BeverageId" ON "Inventories" ("BeverageId");

CREATE INDEX "IX_SaleItems_BeverageId" ON "SaleItems" ("BeverageId");

CREATE INDEX "IX_SaleItems_SaleId" ON "SaleItems" ("SaleId");

CREATE INDEX "IX_Sales_CustomerId" ON "Sales" ("CustomerId");

INSERT INTO "__EFMigrationsHistory" ("MigrationId", "ProductVersion")
VALUES ('20260616132750_InitialCreate', '8.0.0');

COMMIT;

