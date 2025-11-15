#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "productos.h"

#define LINEA 512

Producto *cargar_productos(const char *ruta, int *count) {
    FILE *f = fopen(ruta, "r");
    if (!f) {
        *count = 0;
        return NULL;
    }

    Producto *arr = NULL;
    char linea[LINEA];
    int n = 0;

    while (fgets(linea, sizeof(linea), f)) {
        if (strchr(linea, '\n'))
            *strchr(linea, '\n') = '\0';

        char *cod = strtok(linea, ",");
        char *nom = strtok(NULL, ",");
        char *cant = strtok(NULL, ",");
        char *costo = strtok(NULL, ",");
        char *precio = strtok(NULL, ",");

        if (!cod || !nom || !cant || !costo || !precio)
            continue;

        arr = realloc(arr, sizeof(Producto) * (n + 1));

        strncpy(arr[n].codigo, cod, sizeof(arr[n].codigo) - 1);
        arr[n].codigo[sizeof(arr[n].codigo) - 1] = '\0';

        strncpy(arr[n].nombre, nom, sizeof(arr[n].nombre) - 1);
        arr[n].nombre[sizeof(arr[n].nombre) - 1] = '\0';

        arr[n].cantidad = atoi(cant);
        arr[n].costo = atof(costo);
        arr[n].precio = atof(precio);

        n++;
    }

    fclose(f);
    *count = n;
    return arr;
}

void guardar_productos(const char *ruta, Producto *arr, int n) {
    FILE *f = fopen(ruta, "w");
    if (!f) {
        perror("No se pudo escribir producto.txt");
        return;
    }

    for (int i = 0; i < n; i++) {
        fprintf(f, "%s,%s,%d,%.2f,%.2f\n",
            arr[i].codigo,
            arr[i].nombre,
            arr[i].cantidad,
            arr[i].costo,
            arr[i].precio
        );
    }

    fclose(f);
}

Producto *buscar_producto_por_codigo(Producto *arr, int n, const char *codigo) {
    for (int i = 0; i < n; i++) {
        if (strcmp(arr[i].codigo, codigo) == 0)
            return &arr[i];
    }
    return NULL;
}

void liberar_productos(Producto *p) {
    if (p)
        free(p);
}
