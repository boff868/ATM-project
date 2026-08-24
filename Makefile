JAVAC ?= javac
JAVA ?= java
BUILD_DIR ?= build/classes
SOURCES := $(shell find src -name '*.java' -type f)

.PHONY: build run check clean

build:
	@mkdir -p $(BUILD_DIR)
	$(JAVAC) -encoding UTF-8 -d $(BUILD_DIR) $(SOURCES)

run: build
	$(JAVA) -cp $(BUILD_DIR) Main

check: build
	@echo "Java compilation passed."

clean:
	@rm -rf build
