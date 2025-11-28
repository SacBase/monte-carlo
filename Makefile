SAC2C     = sac2c_p
SAC_FLAGS = -minmtsize 6

.PHONY: all clean

OBJ = monte-carlo_seq monte-carlo_mt monte-carlo_cuda

all: $(OBJ)

%_cuda: %.sac
	$(SAC2C) $(SAC_FLAGS) -t cuda $< -o $@

%_mt: %.sac
	$(SAC2C) $(SAC_FLAGS) -t mt_pth $< -o $@

%_seq: %.sac
	$(SAC2C) $(SAC_FLAGS) -t seq $< -o $@

clean:
	$(RM) $(OBJ) *.o *.i *.c *.ii *.cu
