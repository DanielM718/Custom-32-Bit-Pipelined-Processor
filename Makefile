SIM := verilator

VFLAG = --binary --timing --trace

TIME_SCALE = 1ns/1ps
TOP_MODULE = tb_kogge_stone_adder

TIME_SCALE_FLAG = --timescale $(TIME_SCALE)
TOP_MODULE_FLAG = --top-module $(TOP_MODULE)


WAVE := surfer

TARGET_WAVE = dump.vcd

RTL = $(wildcard rtl/*.sv)
INSTRUCTION_SET = $(wildcard rtl/instructionSet/*.sv)
BASIC = $(wildcard rtl/instructionSet/basic/*.sv)
TB = $(wildcard tb/*.sv)
TB_INSTRUCTION_SET = $(wildcard tb/instructionSet/*.sv)

OBJ_DIR = obj_dir/
EXE = $(OBJ_DIR)V$(TOP_MODULE)

all: run

run: $(RTL) $(INSTRUCTION_SET) $(BASIC) $(TB) $(TB_INSTRUCTION_SET)
	$(SIM) $(VFLAG) $(TIME_SCALE_FLAG) $(TOP_MODULE_FLAG) $(RTL) $(INSTRUCTION_SET) $(BASIC) $(TB) $(TB_INSTRUCTION_SET)

sim: $(EXE)
	./$(EXE)

wave: $(TARGET_WAVE)
	$(WAVE) $(TARGET_WAVE)

clean:
	rm -r OBJ_DIR
	rm dump.vcd



