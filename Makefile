CXX = g++ # compiler
CXXFLAGS = -std=c++11 -lsfml-system -lsfml-window -lsfml-graphics # additional flags
BUILD_DIR = build
TARGET = $(BUILD_DIR)/enemy_defend
SOURCES = src/*.cpp  # source files

all: check-gitignore $(TARGET)

$(TARGET): $(SOURCES) | $(BUILD_DIR)
		$(CXX) $(CXXFLAGS) $^ -o $@

$(BUILD_DIR):
		mkdir -p $(BUILD_DIR)

# Fails if build/ isn't ignored, so build output can't get committed by accident.
check-gitignore:
		@grep -qE '^build/?$$' .gitignore || \
			(echo "error: 'build/' not found in .gitignore" && exit 1)

clean:
		rm -rf $(BUILD_DIR)

.PHONY: all clean check-gitignore
