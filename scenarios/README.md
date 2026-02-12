# HarnessBench Scenarios

This directory contains the 10 core categories of benchmarking scenarios. Each category is designed to stress-test specific capabilities of an AI agent's harness (the tools, context, and feedback loops it is given).

## Directory Structure
Each category directory should contain:
- `README.md`: A high-level description of the challenge type.
- `template_task.md`: A generic task description that can be adapted to specific environments.
- `generic_rubric.json`: A 1-100 scoring guide used by the LLM Judge Panel.

## Categories
1. **01_arch_mapping**: Tracing and documenting complex data flows.
2. **02_data_migration**: Handling database schemas and migrations.
3. **03_fullstack_prop**: Propagating changes from the backend through the API to the mobile UI.
4. **04_concurrency_race**: Identifying and fixing race conditions or threading bugs.
5. **05_dependency_evolution**: Swapping libraries and updating build system configurations.
6. **06_security_patch**: Finding and remediating security vulnerabilities.
7. **07_perf_opt**: Optimizing memory, CPU, or UI rendering performance.
8. **08_ui_migration**: Migrating legacy UI components to modern frameworks (e.g., Compose).
9. **09_massive_refactor**: Performing large-scale renames or architectural shifts.
10. **10_e2e_verification**: Writing and running comprehensive integration tests.
