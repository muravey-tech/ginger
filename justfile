ant := "ant"
src := "./src"
std := "../ant/std"

build:
    clang -c {{std}}/intrinsics.c -o intrinsics.o
    {{ant}} {{src}}/main.ant \
        {{src}}/bytecode.ant \
        {{src}}/value.ant \
        {{src}}/vm.ant \
        {{src}}/scan.ant \
        {{src}}/compiler.ant \
        {{std}}/alloc.ant \
        {{std}}/io.ant \
        {{std}}/string.ant \
        {{std}}/sys.ant \
        {{std}}/fs.ant \
        --linker-flags="intrinsics.o" \
        --print-inner timings \
        -o main
    rm main.o
    rm intrinsics.o
