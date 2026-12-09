BUILD_DIR ?= build
CMAKE     ?= cmake
CTEST     ?= ctest

.PHONY: all genulens python test clean configure

all: genulens

configure:
	$(CMAKE) -S . -B $(BUILD_DIR)

genulens: configure
	$(CMAKE) --build $(BUILD_DIR) --target genulens
	cp $(BUILD_DIR)/genulens ./genulens

python: configure
	$(CMAKE) --build $(BUILD_DIR) --target genulens_python

test: genulens
	$(CMAKE) --build $(BUILD_DIR) --target test_core
	$(CMAKE) --build $(BUILD_DIR) --target genulens_python || true
	$(CTEST) --test-dir $(BUILD_DIR) --output-on-failure

clean:
	rm -rf $(BUILD_DIR)
	rm -f genulens *.o *~
