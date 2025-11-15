#ifndef PRODUCTOS_H
#define PRODUCTOS_H

typedef struct {
    char codigo[64];
    char nombre[128];
    int cantidad;
    double costo;
    double precio;
} Producto;

Producto *cargar_productos(const char *ruta, int *count);
void guardar_productos(const char *ruta, Producto *arr, int n);
Producto *buscar_producto_por_codigo(Producto *arr, int n, const char *codigo);
void liberar_productos(Producto *p);

#endif
