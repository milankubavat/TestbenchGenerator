# TestbenchGenerator

[![svlang-lint](https://github.com/milankubavat/TestbenchGenerator/actions/workflows/svlang-lint.yml/badge.svg)](https://github.com/milankubavat/TestbenchGenerator/actions/workflows/svlang-lint.yml)
![SystemVerilog](https://img.shields.io/badge/SystemVerilog-IEEE_1800--2023-blue)
![UVM](https://img.shields.io/badge/UVM-1.2-2ea44f)
![SV++](https://img.shields.io/badge/Simulator-SV++-6f42c1)
![svlang](https://img.shields.io/badge/Linter-svlang_0_errors-brightgreen)

Generate a clean SystemVerilog/UVM block-level testbench setup with Python, pre-verified against **[SV++](https://github.com/mayurkubavat/svpp)** and **[svlang](https://github.com/mayurkubavat/svlang)** (`0 errors`, 100% UVM Methodology Guide conformance).

## Quick Start

```sh
# Lint base UVM templates using .svlang/project.json
svlang lint --strict-waivers --conformance

# Run base_test or sample_test on SV++
cd env
sv++ -uvm -f tb_svpp.f --top top +UVM_TESTNAME=sample_test
```
