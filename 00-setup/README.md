# 00. Ortam testi (setup)

- `hello.c` – derleyicinin çalıştığını test eder.
- `leak_demo.c` – bilerek bellek sızıntısı yapar; valgrind'in yakaladığını gösterir.

```bash
make run P=hello
make valgrind P=leak_demo
```
