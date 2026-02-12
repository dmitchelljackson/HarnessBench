# HarnessBench: AI Harness Benchmarking Tool

## Overview
HarnessBench is a specialized benchmarking tool designed to evaluate and optimize the **harnesses** in which AI agents operate. While many benchmarks focus on the raw intelligence of LLMs/VLMs, HarnessBench posits that the quality, granularity, and feedback loops of the tools and environment provided to the agent are critical determinants of performance.

The goal is to allow developers to treat agent harness code as a black box and generate metrics that drive iterative improvement—potentially enabling agents to self-improve by optimizing their own toolsets.

## Core Evaluation Strategy
- **Scoring**: Instead of binary Pass/Fail, scenarios are evaluated on a **1-100 scale**.
- **The Panel**: A panel of LLM Judges (e.g., Claude 3.5 Sonnet, GPT-4o, Gemini 1.5 Pro) evaluates the agent's performance against a per-scenario **Rubric**.
- **Real-World Environments**: Scenarios are built on top of **large-scale, open-source codebases**.

## Selected Environments
We have selected 10 large-scale, open-source projects to serve as our benchmarking "Labs." These represent a diverse range of tech stacks including C++, Rust, Go, PHP, .NET, Ruby on Rails, and Native Mobile.

See [ENVIRONMENTS.md](ENVIRONMENTS.md) for the full list and detailed justifications.

## Focus Areas
- **Mobile (Android & iOS)**: Testing agents in real-world mobile development and interaction scenarios.
- **Backend**: Evaluating API interaction, database management, and system-level tasks.
- **Tooling Evaluation**: Measuring the impact of tool definitions, error messaging, and environment feedback.

## Initial Scenarios (Brainstorming)
We are defining 10 high-impact scenarios per stack (Android, iOS, Backend) that test navigation, refactoring, and feature implementation in complex environments.
