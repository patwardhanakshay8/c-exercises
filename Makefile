CC=gcc
CFLAGS=-Wall -Wextra -std=c11 -g

FILE?=src/main.c
TARGET=$(basename $(notdir $(FILE)))
BUILD_DIR=build
OUTPUT=$(BUILD_DIR)/$(TARGET)

all:
	mkdir -p $(BUILD_DIR)
	$(CC) $(CFLAGS) $(FILE) -o $(OUTPUT)

run: all
	./$(OUTPUT)

debug: all
	gdb ./$(OUTPUT)

valgrind: all
	valgrind --leak-check=full ./$(OUTPUT)

clean:
	rm -rf $(BUILD_DIR)