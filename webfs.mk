THISDIR:=$(dir $(abspath $(lastword $(MAKEFILE_LIST))))

include paths.mk

USE_HEATSHRINK ?= yes
GZIP_COMPRESSION ?= no

HTML_PATH ?= html
webpages.espfs: $(HTML_PATH) $(LIBRTLHTTPD_PATH)espfs/mkespfsimage/mkespfsimage
	cd html; find . | $(THISDIR)$(LIBRTLHTTPD_PATH)espfs/mkespfsimage/mkespfsimage > $(THISDIR)$(BIN_DIR)/webpages.espfs; cd ..
	
	
$(LIBRTLHTTPD_PATH)espfs/mkespfsimage/mkespfsimage: $(LIBRTLHTTPD_PATH)espfs/mkespfsimage/
	$(MAKE) -C $(LIBRTLHTTPD_PATH)espfs/mkespfsimage USE_HEATSHRINK="$(USE_HEATSHRINK)" GZIP_COMPRESSION="$(GZIP_COMPRESSION)"
	
clean:
	$(MAKE) -C $(LIBRTLHTTPD_PATH)espfs/mkespfsimage/ -f Makefile clean
	rm -rf $(THISDIR)$(BIN_DIR)/webpages.espfs
