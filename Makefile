TYPST      := typst
ROOT       := .
FONT_PATH  := template/fonts
BUILD_DIR  := build
DECKS      := $(notdir $(wildcard decks/*))

.PHONY: all clean list watch $(DECKS)

all: $(DECKS)

$(BUILD_DIR):
	@mkdir -p $(BUILD_DIR)

# Main deck compiles to build/slides.pdf; other decks compile to build/<deck>.pdf
main: | $(BUILD_DIR)
	$(TYPST) compile --root $(ROOT) --font-path $(FONT_PATH) decks/main/slides.typ $(BUILD_DIR)/slides.pdf

$(filter-out main,$(DECKS)): | $(BUILD_DIR)
	$(TYPST) compile --root $(ROOT) --font-path $(FONT_PATH) decks/$@/slides.typ $(BUILD_DIR)/$@.pdf

# Example: make watch DECK=top5-competitors
DECK ?= main
watch: | $(BUILD_DIR)
	@OUT=$(if $(filter main,$(DECK)),slides,$(DECK)); \
	$(TYPST) watch --root $(ROOT) --font-path $(FONT_PATH) decks/$(DECK)/slides.typ $(BUILD_DIR)/$$OUT.pdf

list:
	@echo "Available decks: $(DECKS)"

clean:
	rm -rf $(BUILD_DIR) site
