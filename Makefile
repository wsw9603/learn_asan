all:=main main-asan asan_lib/libfoo.so
default: ${all}

foo.o: foo.c foo.h
	gcc -c -fPIC $< -o $@

foo-asan.o: foo.c foo.h
	gcc -c -fPIC -fsanitize=address $< -o $@

lib%.so: %.o
	ld -shared $< -o $@

main: main.o libfoo.so
	gcc $< -o $@ -L. -lfoo

main-asan: main.o libfoo-asan.so
	gcc $< -o $@ -L. -lasan -lfoo-asan

asan_lib/libfoo.so: libfoo-asan.so
	mkdir asan_lib
	cp $< $@

clean:
	rm -rf *.o *.so ${all} asan_lib

export LD_LIBRARY_PATH=.
test1:
	LD_DEBUG=${DEBUG} ./main

test2:
	LD_DEBUG=${DEBUG} ./main-asan

test3:
	LD_DEBUG=${DEBUG} LD_PRELOAD=/lib/x86_64-linux-gnu/libasan.so.8:./asan_lib/libfoo.so ./main
