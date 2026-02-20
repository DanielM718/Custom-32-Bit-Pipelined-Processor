SIM := verilator

VFLAG := --binary --timing --trace

TIME_SCALE := 1ns/1ps
TOP_MODULE := tb_instruction_fetch

TIME_SCALE_FLAG := --timescale $(TIME_SCALE)
TOP_MODULE_FLAG := --top-module $(TOP_MODULE)


WAVE := surfer

TARGET_WAVE := dump.vcd

RTL := $(shell find rtl -type f -name "*.sv")
TB := $(shell find tb -type f -name "*.sv")

OBJ_DIR = obj_dir/
EXE = $(OBJ_DIR)V$(TOP_MODULE)

all: run

run: $(RTL) $(TB) 
	$(SIM) $(VFLAG) $(TIME_SCALE_FLAG) $(TOP_MODULE_FLAG) $(RTL) $(TB) 

sim: $(EXE)
	./$(EXE)

wave: $(TARGET_WAVE)
	$(WAVE) $(TARGET_WAVE)

clean:
	rm -rf $(OBJ_DIR)
	rm -f $(TARGET_WAVE)



