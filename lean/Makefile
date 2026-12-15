BLUE=\033[0;34m
NC=\033[0m  # No Color
COV?=false
SRC_DIR=src


.PHONY: test
test:
	./test_runner

test_%:
	@$(MAKE) test $(MFLAGS)

.PHONY: clean
clean:
	@rm -rf $(BUILD_DIR) test_runner problems.f90
