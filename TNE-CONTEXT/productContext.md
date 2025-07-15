# Product Context

This file provides a high-level overview of the project and the expected product that will be created. Initially it is based upon projectBrief.md (if provided) and all other available project-related information in the working directory. This file is intended to be updated as the project evolves, and should be used to inform all other modes of the project's goals and context.
2025-01-09 17:41:13 - Initial creation based on OpenManus codebase analysis

## Project Goal

OpenManus is an open-source framework for building general AI agents. It is designed as an alternative to the proprietary Manus AI agent, democratizing access to autonomous AI agent capabilities. The framework enables the creation of agents that can autonomously execute complex tasks ranging from personalized travel planning to stock analysis.

## Key Features

*   **Multi-Agent Architecture** - Support for various agent types (browser, data analysis, Manus, MCP, React, SWE, toolcall)
*   **MCP (Model Context Protocol) Server** - Implementation for extending AI capabilities through standardized protocols
*   **Comprehensive Tool Collection** - File operations, bash execution, browser automation, web search, chart visualization
*   **Sandbox Execution Environment** - Docker-based safe code execution
*   **Flow Management System** - Orchestration of complex multi-step workflows
*   **Multi-LLM Support** - Compatible with Anthropic, Azure, Google, Ollama, and other LLM providers
*   **Internationalization** - Documentation available in multiple languages (English, Japanese, Korean, Chinese)

## Overall Architecture

*   **Entry Points**: Multiple entry points for different use cases (main.py, run_flow.py, run_mcp_server.py, run_mcp.py)
*   **Core Application** (app/): Modular architecture with distinct components:
    - Agent system for different AI agent implementations
    - Tool collection for various operations
    - MCP server for protocol-based extensions
    - Sandbox for safe code execution
    - Flow management for workflow orchestration
*   **Configuration**: Flexible configuration system supporting multiple LLM providers
*   **Examples**: Real-world use cases demonstrating capabilities
