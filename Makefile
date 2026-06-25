########################################################################
# GLFW + GLAD Cross-Platform Makefile
########################################################################

CC = g++
CXXFLAGS = -std=c++11 -Wall -Iinclude

APPNAME = myapp
SRCDIR = src
OBJDIR = obj

EXT_CPP = .cpp
EXT_C = .c

SRC_CPP = $(wildcard $(SRCDIR)/*$(EXT_CPP))
SRC_C   = $(wildcard $(SRCDIR)/*$(EXT_C))

OBJ_CPP = $(SRC_CPP:$(SRCDIR)/%$(EXT_CPP)=$(OBJDIR)/%.o)
OBJ_C   = $(SRC_C:$(SRCDIR)/%$(EXT_C)=$(OBJDIR)/%.o)

OBJ = $(OBJ_CPP) $(OBJ_C)

########################################################################
# OS detection
########################################################################

ifeq ($(OS),Windows_NT)
    MKDIR = if not exist $(OBJDIR) mkdir $(OBJDIR)
    RM = del /Q
    EXE = .exe
    LDFLAGS = -Llib -lglfw3dll -lopengl32 -lgdi32
else
    MKDIR = mkdir -p $(OBJDIR)
    RM = rm -f
    EXE =
    LDFLAGS = -lglfw -lGL -ldl -lpthread
endif

########################################################################
# Build
########################################################################

all: $(APPNAME)

$(APPNAME): $(OBJ)
	$(CC) $(CXXFLAGS) -o $@$(EXE) $^ $(LDFLAGS)

$(OBJDIR)/%.o: $(SRCDIR)/%$(EXT_CPP)
	$(MKDIR)
	$(CC) $(CXXFLAGS) -c $< -o $@

$(OBJDIR)/%.o: $(SRCDIR)/%$(EXT_C)
	$(MKDIR)
	$(CC) $(CXXFLAGS) -c $< -o $@

########################################################################
# Clean
########################################################################

.PHONY: clean
clean:
	$(RM) $(OBJDIR)/*.o $(APPNAME)$(EXE)