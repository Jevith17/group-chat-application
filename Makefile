CC = gcc
CFLAGS = -Wall -Wextra -pthread -Iinclude
SRC_COMMON = src/common/socketutil.c

CLIENT_SRC = src/client/main.c
SERVER_SRC = src/server/main.c

BUILD_DIR = build
BIN_DIR = bin

CLIENT_OBJ = $(BUILD_DIR)/client.o
SERVER_OBJ = $(BUILD_DIR)/server.o
COMMON_OBJ = $(BUILD_DIR)/socketutil.o

CLIENT_BIN = $(BIN_DIR)/client
SERVER_BIN = $(BIN_DIR)/server

all: directories $(CLIENT_BIN) $(SERVER_BIN)

directories:
	mkdir -p $(BUILD_DIR)
	mkdir -p $(BIN_DIR)

$(BUILD_DIR)/client.o: $(CLIENT_SRC)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD_DIR)/server.o: $(SERVER_SRC)
	$(CC) $(CFLAGS) -c $< -o $@

$(BUILD_DIR)/socketutil.o: $(SRC_COMMON)
	$(CC) $(CFLAGS) -c $< -o $@

$(CLIENT_BIN): $(CLIENT_OBJ) $(COMMON_OBJ)
	$(CC) $(CFLAGS) $^ -o $@

$(SERVER_BIN): $(SERVER_OBJ) $(COMMON_OBJ)
	$(CC) $(CFLAGS) $^ -o $@

clean:
	rm -rf $(BUILD_DIR) $(BIN_DIR)

run-server: $(SERVER_BIN)
	./$(SERVER_BIN)

run-client: $(CLIENT_BIN)
	./$(CLIENT_BIN)

.PHONY: all clean directories run-server run-client
