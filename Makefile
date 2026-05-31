CC = cc
CFLAGS = -g
PICFLAGS = -fPIC
LDFLAGS = -L. -Wl,-rpath=.
AR = ar
ARFLAGS = rs

BIN_DIR = bin
INC_DIR = include
LIB_DIR = lib
SRC_DIR = src

vpath %.c $(SRC_DIR)
vpath %.h $(INC_DIR)
vpath %.a %.so $(LIB_DIR)

.SUFFIXES = .c .o .a .so

.PHONY: all install clean

%.o: %.c
	$(CC) $(CFLAGS) -I$(INC_DIR) -c $< -o $@

%: %.o libjp.a libgr.so
	$(CC) $(LDFLAGS) -o $(BIN_DIR)/$@ $^

pg.o pr.o: CFLAGS += $(PICFLAGS)

lib%.a:
	$(AR) $(ARFLAGS) $@ $^

lib%.so:
	$(CC) -shared -o $@ $^

thebeatles: thebeatles.o $(LIB_DIR)/libjp.a $(LIB_DIR)/libgr.so
thebatles.o: thebeatles.c

pj.o: pj.c
pg.o: pg.c
pr.o: pr.c
pp.o: pp.c

$(LIB_DIR)/libgr.so: pg.o pr.o
$(LIB_DIR)/libjp.a: pj.o pp.o

all: install

install: thebeatles

clean:
	rm -f $(BIN_DIR)/thebeatles *.o $(LIB_DIR)/*.a $(LIB_DIR)/*.so
