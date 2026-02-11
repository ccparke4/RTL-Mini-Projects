# SV Practice - Root Makefile (Vivado xsim)
# ============================================================
# Usage:
#   make list               - Show all exercises
#   make run EX=01_div_by_n - Run specific exercise
#   make gui EX=01_div_by_n - Run with waveform GUI
#   make new NAME=my_design - Create new exercise
#   make clean              - Clean all builds

EXERCISES_DIR := exercises
BUILD_DIR     := build

.PHONY: help
help:
	@echo ""
	@echo "SV Practice Repository (Vivado xsim)"
	@echo "===================================="
	@echo ""
	@echo "Commands:"
	@echo "  make list           - List all exercises"
	@echo "  make run EX=name    - Simulate exercise"
	@echo "  make gui EX=name    - Simulate with waveform GUI"
	@echo "  make new NAME=name  - Create new exercise"
	@echo "  make clean          - Clean all builds"
	@echo ""
	@echo "Examples:"
	@echo "  make run EX=01_div_by_n"
	@echo "  make gui EX=01_div_by_n"
	@echo "  make new NAME=02_edge_detect"
	@echo ""

.PHONY: list
list:
	@echo ""
	@echo "Available Exercises:"
	@echo "===================="
	@python -c "import os; [print(f'  {d}') for d in sorted(os.listdir('$(EXERCISES_DIR)')) if os.path.isdir(os.path.join('$(EXERCISES_DIR)', d)) and d != 'template']"
	@echo ""

.PHONY: run
run:
ifndef EX
	@echo "ERROR: Specify exercise with EX=name"
	@$(MAKE) list
	@exit 1
endif
	$(MAKE) -C $(EXERCISES_DIR)/$(EX) sim BUILD_DIR=$(abspath $(BUILD_DIR))/$(EX)

.PHONY: gui
gui:
ifndef EX
	@echo "ERROR: Specify exercise with EX=name"
	@exit 1
endif
	$(MAKE) -C $(EXERCISES_DIR)/$(EX) gui BUILD_DIR=$(abspath $(BUILD_DIR))/$(EX)

.PHONY: new
new:
ifndef NAME
	@echo "ERROR: Specify name with NAME=name"
	@exit 1
endif
	@echo "Creating new exercise: $(NAME)"
	@python -c "import shutil; shutil.copytree('$(EXERCISES_DIR)/template', '$(EXERCISES_DIR)/$(NAME)')"
	@echo "Created $(EXERCISES_DIR)/$(NAME)/"

.PHONY: clean
clean:
	@python -c "import shutil; shutil.rmtree('$(BUILD_DIR)', ignore_errors=True)"
	@python -c "import os; os.makedirs('$(BUILD_DIR)', exist_ok=True)"
	@echo "Cleaned."
