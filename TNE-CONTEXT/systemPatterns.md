# System Patterns *Optional*

This file documents recurring patterns and standards used in the project.
It is optional, but recommended to be updated as the project evolves.
2025-01-09 17:52:36 - Initial creation during OpenManus analysis

*   [2025-01-09 17:52:36] - Starting to document OpenManus patterns based on initial directory analysis

## Coding Patterns

*   Python-based application using Python 3
*   Modular architecture with separate app/ directory for main application code
*   Agent-based design pattern with multiple specialized agents
*   Tool abstraction pattern for encapsulating various operations
*   Entry point pattern with multiple runners (main.py, run_flow.py, run_mcp_server.py, run_mcp.py)

## Architectural Patterns

*   Multi-agent architecture with specialized agents for different tasks:
    - browser agent - Web interaction and automation
    - data_analysis agent - Data processing and analysis
    - manus agent - Core agent functionality
    - mcp agent - Model Context Protocol integration
    - react agent - React-based interaction patterns
    - swe agent - Software engineering tasks
    - toolcall agent - Tool invocation management
*   Tool collection pattern for extensible functionality
*   MCP server implementation for standardized AI tool communication
*   Sandbox execution pattern for safe code execution
*   Flow management system for orchestrating complex workflows

## Testing Patterns

*   Test directory with subdirectories mirroring app structure
*   Unit tests for individual components
*   Integration tests for agent interactions
*   (More patterns to be documented after code analysis)
