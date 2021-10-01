content: LICENSE

PORT_DIR := $(call port_dir,$(REP_DIR)/ports/doom3)

LICENSE:
	cp $(PORT_DIR)/src/app/doom3/COPYING.txt $@
