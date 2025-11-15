CC = gcc
CFLAGS = -Wall -Wextra -std=c11 -g

SRCDIR = src
OBJDIR = obj
BINDIR = bin

TARGET = $(BINDIR)/tienda

SOURCES = $(SRCDIR)/main.c $(SRCDIR)/usuarios.c $(SRCDIR)/productos.c
OBJECTS = $(patsubst $(SRCDIR)/%.c,$(OBJDIR)/%.o,$(SOURCES))

all: dirs $(TARGET)

dirs:
	mkdir -p $(OBJDIR) $(BINDIR)

$(OBJDIR)/%.o: $(SRCDIR)/%.c
	$(CC) $(CFLAGS) -c $< -o $@

$(TARGET): $(OBJECTS)
	$(CC) $(CFLAGS) $^ -o $@

clean:
	rm -rf $(OBJDIR) $(BINDIR)
