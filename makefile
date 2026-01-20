EXE	:= $(shell basename $$PWD)

CXXFLAGS =             \
    -std=c++20         \
    -O0                \
    -D_GLIBCXX_DEBUG   \
    -g                 \
    -ggdb              \
    -W                 \
    -Wall              \
    -Werror            \
    -Wextra            \
    -Wno-uninitialized \
    -Wunused           \
    -fsanitize=address \

.PHONY: clean all run

# all: run

$(EXE): permutations.hpp

run: $(EXE)
	./$(EXE)
	
clean:
	-rm -f $(EXE)



