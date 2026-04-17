## Simple Benchmark

| data          | tool        | user | sys |  cpu | total | rate      | ratio |
|:-------------:|:-----------:|:----:|:---:|:----:|:-----:|:---------:|:-----:|
| 1G dummy data | grep        | 10.9 | 0.1 |  99% | 10.98 |  93 MiB/s | (1.0) |
| 1G dummy data | grep64zkana |  1.4 | 0.1 | 100% |  1.50 | 683 MiB/s |  7.3x |
| 28 MiB text   | grep        |  0.4 | 0.0 |  98% |  0.37 |  77 MiB/s | (1.0) |
| 28 MiB text   | grep64zkana |  0.2 | 0.0 | 100% |  0.25 | 110 MiB/s |  1.4x |
