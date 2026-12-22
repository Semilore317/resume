TYPST   ?= typst
SRC     := resume.typ
OUT     := out
NAME    := Abraham_Bankole_Resume
VARIANTS := general trading optiver autodesk fintech career_fair meta_pe meta_network jump_systems jump_ui linux_systems python_engineering
WITH_DIR := $(OUT)/with-instructor
WITHOUT_DIR := $(OUT)/without-instructor
WITH_PDFS := $(VARIANTS:%=$(WITH_DIR)/$(NAME)_%.pdf)
WITHOUT_PDFS := $(VARIANTS:%=$(WITHOUT_DIR)/$(NAME)_%.pdf)
DRIVE_LATEST ?= G:/My Drive/Resume/Latest

.PHONY: all with-instructor without-instructor publish-drive watch clean $(VARIANTS)

all: with-instructor without-instructor

with-instructor: $(WITH_PDFS)

without-instructor: $(WITHOUT_PDFS)

# Build every resume variant and publish clearly named copies to Google Drive.
# Drive for desktop exposes streamed files to Windows, so PowerShell performs
# the final copy even when make itself is running inside WSL.
publish-drive: all
	powershell.exe -NoProfile -ExecutionPolicy Bypass -File scripts/publish-to-drive.ps1 -Destination "$(DRIVE_LATEST)" -Variants "$(VARIANTS)"

$(WITH_DIR)/$(NAME)_%.pdf: $(SRC)
	@mkdir -p $(WITH_DIR)
	$(TYPST) compile --input variant=$* --input instructor=with $(SRC) $@
	@echo "  -> $@"

$(WITHOUT_DIR)/$(NAME)_%.pdf: $(SRC)
	@mkdir -p $(WITHOUT_DIR)
	$(TYPST) compile --input variant=$* --input instructor=without $(SRC) $@
	@echo "  -> $@"

$(VARIANTS): %: $(WITHOUT_DIR)/$(NAME)_%.pdf

# live rebuild while editing; defaults to the general variant
watch: | $(OUT)
	$(TYPST) watch --input variant=$(or $(V),general) $(SRC) $(OUT)/preview.pdf

$(OUT):
	@mkdir -p $(OUT)

clean:
	rm -rf $(OUT)
