#ifndef USUARIOS_H
#define USUARIOS_H

#define MAX_USUARIO 32
#define MAX_CLAVE 32
#define MAX_NOMBRE 64

typedef struct {
    char usuario[MAX_USUARIO];
    char clave[MAX_CLAVE];
    char nombre[MAX_NOMBRE];
} Usuario;

Usuario *cargar_usuarios(const char *ruta, int *count);
void liberar_usuarios(Usuario *u);
int autenticar(Usuario *usuarios, int n);

#endif
