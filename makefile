EXE	     := $(shell basename $$PWD)
DEBUG    := $(EXE)-dbg
CXX      := $(HOME)/local/gcc-16.2.0/bin/g++
TAGFILE  := cxxtags.vi
CXXFLAGS :=            \
    -std=c++23         \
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

%: %.cpp
	$(CXX) -DDEBUG=0 $(CXXFLAGS) $< -o $@

%-dbg: %.cpp
	$(CXX) -DDEBUG=1 $(CXXFLAGS) $< -o $@

.PHONY: clean all tags exe debug

exe: $(EXE)

debug: $(DEBUG)

tags:
	rm -f $(TAGFILE) && ctags --excmd=number  --recurse --sort=1 --c++-kinds=+p --fields=+iaS --extras=+q --language-force=C++ -f $(TAGFILE) $(realpath -m .)

all: exe debug tags

clean:
	-rm -f $(EXE)
	-rm -f $(DEBUG)
	-rm -f $(TAGFILE)

