content: include lib/symbols/openal LICENSE FindOpenAL.cmake

PORT_DIR := $(call port_dir,$(REP_DIR)/ports/openal)

include:
	mkdir -p $@
	cp -r $(PORT_DIR)/include/* $@

lib/symbols/openal:
	$(mirror_from_rep_dir)

LICENSE:
	cp $(PORT_DIR)/src/lib/openal/COPYING $@

FindOpenAL.cmake:
	echo 'set(OpenAL_FOUND True)' > $@
	echo 'set(OPENAL_INCLUDE_DIR "$${CMAKE_CURRENT_LIST_DIR}/include")' >> $@
	echo 'set(OPENAL_LIBRARY ":openal.lib.so")' >> $@
