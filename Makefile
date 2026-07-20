TYPST   ?= typst
SRC     := resume.typ
OUT     := out
NAME    := Abraham_Bankole_Resume
VARIANTS := general trading fintech full

.PHONY: all watch clean $(VARIANTS)

all: $(VARIANTS)

$(VARIANTS): %: $(SRC) | $(OUT)
	$(TYPST) compile --input variant=$@ $(SRC) $(OUT)/$(NAME)_$@.pdf
	@echo "  -> $(OUT)/$(NAME)_$@.pdf"

# live rebuild while editing; defaults to the general variant
watch: | $(OUT)
	$(TYPST) watch --input variant=$(or $(V),general) $(SRC) $(OUT)/preview.pdf

$(OUT):
	@mkdir -p $(OUT)

clean:
	rm -rf $(OUT)
