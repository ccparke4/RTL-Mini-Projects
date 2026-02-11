# common.mk - Shared simulation rules (Vivado xsim)
# ============================================================

# Vivado installation path
VIVADO_BIN ?= C:/AMDDesignTools/2025.2/Vivado/bin

# Directories
RTL_DIR   ?= rtl
TB_DIR    ?= tb
BUILD_DIR ?= build

# Auto-detect sources
RTL_SRCS  ?= $(wildcard $(RTL_DIR)/*.sv) $(wildcard $(RTL_DIR)/*.v)
TB_SRCS   ?= $(wildcard $(TB_DIR)/*.sv) $(wildcard $(TB_DIR)/*.v)
ALL_SRCS  := $(RTL_SRCS) $(TB_SRCS)

# Top module (override in exercise Makefile if different)
TB_TOP    ?= $(notdir $(basename $(firstword $(TB_SRCS))))

# Tools
XVLOG := "$(VIVADO_BIN)/xvlog"
XELAB := "$(VIVADO_BIN)/xelab"
XSIM  := "$(VIVADO_BIN)/xsim"

# Output
WDB_FILE := $(BUILD_DIR)/sim_snap.wdb

# ============================================================
# Targets
# ============================================================

.PHONY: sim
sim: $(BUILD_DIR)
	@echo "========================================"
	@echo "  Compiling: $(TB_TOP)"
	@echo "========================================"
	cd $(BUILD_DIR) && $(XVLOG) -sv $(abspath $(ALL_SRCS)) -nolog
	@echo "========================================"
	@echo "  Elaborating..."
	@echo "========================================"
	cd $(BUILD_DIR) && $(XELAB) $(TB_TOP) -debug typical -s sim_snap -nolog
	@echo "========================================"
	@echo "  Running simulation..."
	@echo "========================================"
	cd $(BUILD_DIR) && $(XSIM) sim_snap -runall -nolog | tee sim.log
	@echo "========================================"
	@echo "  Done! Waveform: $(WDB_FILE)"
	@echo "========================================"

# Interactive simulation with GUI
.PHONY: gui
gui: $(BUILD_DIR)
	@echo "Compiling..."
	cd $(BUILD_DIR) && $(XVLOG) -sv $(abspath $(ALL_SRCS)) -nolog
	cd $(BUILD_DIR) && $(XELAB) $(TB_TOP) -debug typical -s sim_snap -nolog
	@echo "Opening Vivado GUI..."
	cd $(BUILD_DIR) && $(XSIM) sim_snap -gui

# Just compile (check syntax)
.PHONY: compile
compile: $(BUILD_DIR)
	cd $(BUILD_DIR) && $(XVLOG) -sv $(abspath $(ALL_SRCS)) -nolog
	@echo "Compile OK!"

$(BUILD_DIR):
	@python -c "import os; os.makedirs('$(BUILD_DIR)', exist_ok=True)"

.PHONY: clean
clean:
	@python -c "import shutil; shutil.rmtree('$(BUILD_DIR)', ignore_errors=True)"

.PHONY: sources
sources:
	@echo "RTL: $(RTL_SRCS)"
	@echo "TB:  $(TB_SRCS)"
