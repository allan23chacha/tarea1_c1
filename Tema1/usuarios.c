#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "usuarios.h"

#define LINEA 256

Usuario *cargar_usuarios(const char *ruta, int *count) {
    FILE *f = fopen(ruta, "r");
    if (!f) {
        *count = 0;
        return NULL;
    }

    Usuario *arr = NULL;
    char linea[LINEA];
    int n = 0;

    while (fgets(linea, sizeof(linea), f)) {
        if (strchr(linea, '\n'))
            *strchr(linea, '\n') = '\0';

        char *u = strtok(linea, ",");
        char *c = strtok(NULL, ",");
        char *nomb = strtok(NULL, ",");

        if (!u || !c)
            continue;

        arr = realloc(arr, sizeof(Usuario) * (n + 1));

        strncpy(arr[n].usuario, u, MAX_USUARIO - 1);
        arr[n].usuario[MAX_USUARIO - 1] = '\0';

        strncpy(arr[n].clave, c, MAX_CLAVE - 1);
        arr[n].clave[MAX_CLAVE - 1] = '\0';

        if (nomb)
            strncpy(arr[n].nombre, nomb, MAX_NOMBRE - 1);
        else
            arr[n].nombre[0] = '\0';

        arr[n].nombre[MAX_NOMBRE - 1] = '\0';
        n++;
    }

    fclose(f);
    *count = n;
    return arr;
}

void liberar_usuarios(Usuario *u) {
    if (u)
        free(u);
}

int autenticar(Usuario *usuarios, int n) {
    if (!usuarios || n == 0) {
        printf("No hay usuarios cargados.\n");
        return 0;
    }

    char user[MAX_USUARIO];
    char pass[MAX_CLAVE];

    for (int intento = 1; intento <= 3; intento++) {
        printf("Usuario: ");
        if (!fgets(user, sizeof(user), stdin))
            return 0;
        if (strchr(user, '\n'))
            *strchr(user, '\n') = '\0';

        printf("Clave: ");
        if (!fgets(pass, sizeof(pass), stdin))
            return 0;
        if (strchr(pass, '\n'))
            *strchr(pass, '\n') = '\0';

        for (int i = 0; i < n; i++) {
            if (strcmp(user, usuarios[i].usuario) == 0 &&
                strcmp(pass, usuarios[i].clave) == 0) {

                printf("Bienvenido, %s\n", usuarios[i].nombre);
                return 1;
            }
        }

        printf("Credenciales incorrectas. Intento %d/3\n", intento);
    }

    printf("Demasiados intentos. Cerrando programa.\n");
    return 0;
}
