# ===========================================
# 🧩 BrincaTeX Build System
# ===========================================

# Default values (can be overridden via CLI)
STAGE ?= A
THEME ?= animals

# Base paths
SRC_DIR := stage
OUT_DIR := output
DATE    := $(shell date +"%Y%m%d")

# ===========================================
# 🏗️ Build targets
# ===========================================

# Build a single stage (default)
.PHONY: build
build:
	@echo "🚀 Building BrincaTeX stage '$(STAGE)' (theme: $(THEME))..."
	@mkdir -p $(OUT_DIR)
	STAGE=$(STAGE) THEME=$(THEME) \
	lualatex -interaction=nonstopmode -halt-on-error -shell-escape \
		-output-directory=$(OUT_DIR) \
		$(SRC_DIR)/$(shell echo $(STAGE) | tr '[:upper:]' '[:lower:]').tex
	@mv $(OUT_DIR)/$(shell echo $(STAGE) | tr '[:upper:]' '[:lower:]').pdf \
		$(OUT_DIR)/$(DATE)_$(shell echo $(STAGE) | tr '[:upper:]' '[:lower:]')_$(THEME).pdf
	@echo "✅ Done! → $(OUT_DIR)/$(DATE)_$(STAGE)_$(THEME).pdf"

# ===========================================
# 🧾 Build all stages (A, B, C, D)
# ===========================================
.PHONY: build-all
build-all:
	@for s in A B C D; do \
		echo "📄 Building stage $$s..."; \
		$(MAKE) build STAGE=$$s THEME=$(THEME); \
	done

# ===========================================
# 🧹 Cleanup
# ===========================================
.PHONY: clean
clean:
	@echo "🧹 Cleaning temporary files..."
	@rm -f $(OUT_DIR)/*.aux $(OUT_DIR)/*.log $(OUT_DIR)/*.out $(OUT_DIR)/*.toc

.PHONY: cleanall
cleanall: clean
	@echo "🗑️ Removing all generated files..."
	@rm -f $(OUT_DIR)/*.pdf

# ===========================================
# 🧪 Example usages
# ===========================================
# make build STAGE=A THEME=space
# make build STAGE=B THEME=ocean
# make build-all THEME=jungle
# make clean
# make cleanall

