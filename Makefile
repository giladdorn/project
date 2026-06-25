########################################################################
####################### Makefile (GLFW + GLAD) ########################
########################################################################

# Compiler settings
CC = g++
CXXFLAGS = -std=c++11 -Wall -Iinclude
LDFLAGS = -Llib -lglfw3dll -lopengl32 -lgdi32

# App settings
APPNAME = myapp
SRCDIR = src
OBJDIR = obj

EXT_CPP = .cpp
EXT_C = .c

########################################################################
# Sources
########################################################################

SRC_CPP = $(wildcard $(SRCDIR)/*$(EXT_CPP))
SRC_C   = $(wildcard $(SRCDIR)/*$(EXT_C))

OBJ_CPP = $(SRC_CPP:$(SRCDIR)/%$(EXT_CPP)=$(OBJDIR)/%.o)
OBJ_C   = $(SRC_C:$(SRCDIR)/%$(EXT_C)=$(OBJDIR)/%.o)

OBJ = $(OBJ_CPP) $(OBJ_C)

DEP = $(OBJ:$(OBJDIR)/%.o=%.d)

########################################################################
# Build
########################################################################

all: $(APPNAME)

$(APPNAME): $(OBJ)
	$(CC) $(CXXFLAGS) -o $@ $^ $(LDFLAGS)

########################################################################
# Compile rules (Windows-safe)
########################################################################

$(OBJDIR)/%.o: $(SRCDIR)/%$(EXT_CPP)
	if not exist $(OBJDIR) mkdir $(OBJDIR)
	$(CC) $(CXXFLAGS) -c $< -o $@

$(OBJDIR)/%.o: $(SRCDIR)/%$(EXT_C)
	if not exist $(OBJDIR) mkdir $(OBJDIR)
	$(CC) $(CXXFLAGS) -c $< -o $@

########################################################################
# Clean
########################################################################

.PHONY: clean
clean:
	del /Q $(OBJDIR)\*.o 2>nul
	del /Q $(APPNAME).exe 2>nul

.PHONY: cleandep
cleandep:
	del /Q $(DEP) 2>nul