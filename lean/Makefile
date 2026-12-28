BLUE=\033[0;34m
NC=\033[0m  # No Color
COV?=false
SRC_DIR=src


.PHONY: lint
lint:
	lake lint


.PHONY: test
test:
	lake build

test_%:
	@$(MAKE) test $(MFLAGS)

.PHONY: clean
clean:
	lake clean
