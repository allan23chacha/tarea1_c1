#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <time.h>

#include "usuarios.h"
#include "productos.h"

#define PRODUCTOS_FILE "data/producto.txt"
#define VENTAS_FILE "data/ventas.txt"
#define VENDEDORES_FILE "data/vendedores.txt"

typedef struct {
    char codigo[64];
    char nombre[128];
    int cantidad;
    double costo;
    double precio;
} ItemVenta;

int obtener_ultimo_num_factura(const char *ruta) {
    FILE *f = fopen(ruta, "r");
    if (!f) return 0;

    char linea[512];
    int ultimo = 0;

    while (fgets(linea, sizeof(linea), f)) {
        if (strlen(linea) < 2) continue;

        char *num = strtok(linea, ",");
        if (num) {
            int valor = atoi(num);
            if (valor > ultimo) ultimo = valor;
        }
    }

    fclose(f);
    return ultimo;
}

void fecha_actual(char *buffer, size_t tam) {
    time_t t = time(NULL);
    struct tm *tm_info = localtime(&t);
    strftime(buffer, tam, "%Y-%m-%d", tm_info);
}

int main() {
    int nusuarios;
    Usuario *usuarios = cargar_usuarios(VENDEDORES_FILE, &nusuarios);

    if (!autenticar(usuarios, nusuarios)) {
        liberar_usuarios(usuarios);
        return 0;
    }

    liberar_usuarios(usuarios);

    int nprod;
    Producto *productos = cargar_productos(PRODUCTOS_FILE, &nprod);

    if (!productos) {
        printf("No hay productos cargados.\n");
        return 1;
    }

    ItemVenta *items = NULL;
    int nitems = 0;

    char entrada[256];

    while (1) {
        printf("\nIngrese código del producto (o 'fin' para terminar): ");
        if (!fgets(entrada, sizeof(entrada), stdin)) break;

        if (strchr(entrada, '\n'))
            *strchr(entrada, '\n') = '\0';

        if (strcmp(entrada, "fin") == 0) break;

        Producto *p = buscar_producto_por_codigo(productos, nprod, entrada);

        if (!p) {
            printf("Producto no encontrado.\n");
            continue;
        }

        printf("Producto: %s | Stock: %d | Precio: %.2f\n",
            p->nombre, p->cantidad, p->precio);

        printf("Cantidad a vender: ");
        if (!fgets(entrada, sizeof(entrada), stdin)) break;

        int qty = atoi(entrada);

        if (qty <= 0) {
            printf("Cantidad inválida.\n");
            continue;
        }

        if (qty > p->cantidad) {
            printf("Stock insuficiente.\n");
            continue;
        }

        items = realloc(items, sizeof(ItemVenta) * (nitems + 1));

        strncpy(items[nitems].codigo, p->codigo, sizeof(items[nitems].codigo));
        strncpy(items[nitems].nombre, p->nombre, sizeof(items[nitems].nombre));

        items[nitems].cantidad = qty;
        items[nitems].costo = p->costo;
        items[nitems].precio = p->precio;

        nitems++;

        printf("Producto agregado.\n");
    }

    if (nitems == 0) {
        printf("No se ingresaron productos.\n");
        liberar_productos(productos);
        return 0;
    }

    int ultimo = obtener_ultimo_num_factura(VENTAS_FILE);
    int factura = ultimo + 1;

    char fecha[32];
    fecha_actual(fecha, sizeof(fecha));

    printf("\n=== FACTURA %d ===\n", factura);
    printf("Fecha: %s\n", fecha);

    double total = 0;

    for (int i = 0; i < nitems; i++) {
        double subtotal = items[i].cantidad * items[i].precio;
        total += subtotal;
        printf("%s | %s | %d x %.2f = %.2f\n",
            items[i].codigo,
            items[i].nombre,
            items[i].cantidad,
            items[i].precio,
            subtotal);
    }

    printf("TOTAL: %.2f\n", total);

    printf("\nConfirmar venta? (s/n): ");
    if (!fgets(entrada, sizeof(entrada), stdin)) return 0;

    if (entrada[0] != 's' && entrada[0] != 'S') {
        printf("Venta cancelada.\n");
        liberar_productos(productos);
        free(items);
        return 0;
    }

    for (int i = 0; i < nitems; i++) {
        Producto *p = buscar_producto_por_codigo(productos, nprod, items[i].codigo);
        if (p) p->cantidad -= items[i].cantidad;
    }

    guardar_productos(PRODUCTOS_FILE, productos, nprod);

    FILE *fv = fopen(VENTAS_FILE, "a");

    if (!fv) {
        perror("Error abriendo ventas.txt");
    } else {
        for (int i = 0; i < nitems; i++) {
            fprintf(fv, "%d,%s,%s,%d,%.2f,%.2f,%s\n",
                factura,
                items[i].codigo,
                items[i].nombre,
                items[i].cantidad,
                items[i].costo,
                items[i].precio,
                fecha
            );
        }

        fclose(fv);
    }

    printf("\nVenta registrada correctamente.\n");

    liberar_productos(productos);
    free(items);

    return 0;
}
