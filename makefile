SOURCES = file.c io.c main.c 
OBJECTS = $(SOURCES:.c=.o)
HEADERS = sdb.h
BIN     = sdb

default: $(BIN) 

.c.o: 
	$(CC) -c $(CFLABGS) $< -o $@

$(BIN): $(OBJECTS) $(HEADERS)
	$(CC) $(OBJECTS) -o $@

clean:
	rm -f $(BIN) $(OBJECTS)
