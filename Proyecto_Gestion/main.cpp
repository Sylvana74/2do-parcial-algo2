#include "include/GestionApp.h"
#include <iostream>

// Archivo principal de enlace (entry point)
int main() {
    // La instancia de GestionApp aplica la Inversión de Control (IOC)
    GestionApp app;

    // Mostrar los pedidos
    app.MostrarPedidos();

    // Ejemplo de la implementación del CRUD de Proveedores
    app.EjemploCRUDProveedores();

    return 0;
}