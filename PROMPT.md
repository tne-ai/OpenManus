# OpenManus - AI Agent Framework Documentation

## Introduction

OpenManus is an open-source framework for building general AI agents, created as an alternative to proprietary Manus AI. Developed by MetaGPT team members (@Xinbin Liang, @Jinyu Xiang, and others), this framework was initially built in just 3 hours and continues to evolve with community contributions.

**Purpose**: OpenManus enables developers to create intelligent AI agents that can perform various tasks through a modular architecture supporting multiple agent types, tools, and execution environments.

**Target Audience**: AI developers, researchers, and engineers looking to build custom AI agents with capabilities ranging from web browsing to code execution and data analysis.

## Key Components

1. **Multi-Agent System**: Core framework supporting different agent types (Manus, React, Browser, Data Analysis, SWE, MCP)
2. **Tool Collection**: Comprehensive set of tools for file operations, web search, code execution, and more
3. **MCP Server**: Model Context Protocol server implementation for standardized AI interactions
4. **Sandbox Environment**: Secure Docker-based execution environment for running code
5. **Flow Management**: System for orchestrating multi-agent workflows

## Technology Stack

- **Language**: Python 3.12.9
- **Package Manager**: uv (recommended) or conda
- **Key Dependencies**:
  - OpenAI API client (openai ~1.66.3)
  - Pydantic for data validation
  - FastAPI for server components
  - Playwright & browser-use for browser automation
  - Docker for sandboxed execution
  - MCP (Model Context Protocol) support

## Installation

### Prerequisites
- Python 3.12 or higher
- Git
- Docker (optional, for sandbox features)

### Quick Start with uv (Recommended)

```bash
# Install uv package manager
curl -LsSf https://astral.sh/uv/install.sh | sh

# Clone the repository
git clone https://github.com/FoundationAgents/OpenManus.git
cd OpenManus

# Create and activate virtual environment
uv venv --python 3.12
source .venv/bin/activate  # On Windows: .venv\Scripts\activate

# Install dependencies
uv pip install -r requirements.txt

# Optional: Install browser automation tools
playwright install
```

### Configuration

1. Create config file from template:
```bash
cp config/config.example.toml config/config.toml
```

2. Edit `config/config.toml` with your API credentials:
```toml
# Global LLM configuration
[llm]
model = "gpt-4o"
base_url = "https://api.openai.com/v1"
api_key = "sk-..."  # Replace with your actual API key
max_tokens = 4096
temperature = 0.0

# Optional specific LLM model configuration
[llm.vision]
model = "gpt-4o"
base_url = "https://api.openai.com/v1"
api_key = "sk-..."  # Replace with your actual API key
```

## Running OpenManus

### Basic Usage

Run the main OpenManus agent:
```bash
python main.py
```

### MCP Tool Version

For Model Context Protocol tool integration:
```bash
python run_mcp.py
```

### Multi-Agent Flow (Experimental)

For multi-agent orchestration:
```bash
python run_flow.py
```

### MCP Server Mode

To run as an MCP server:
```bash
python run_mcp_server.py
```

## Project Structure

```
OpenManus/
├── app/                    # Main application code
│   ├── agent/             # Agent implementations
│   │   ├── base.py        # Base agent class
│   │   ├── manus.py       # Main Manus agent
│   │   ├── react.py       # ReAct pattern agent
│   │   ├── browser.py     # Browser automation agent
│   │   ├── data_analysis.py # Data analysis agent
│   │   ├── swe.py         # Software engineering agent
│   │   ├── mcp.py         # MCP agent
│   │   └── toolcall.py    # Tool calling agent
│   ├── tool/              # Tool implementations
│   │   ├── base.py        # Base tool class
│   │   ├── file_operators.py # File operations
│   │   ├── web_search.py  # Web search tools
│   │   ├── python_execute.py # Python code execution
│   │   ├── browser_use_tool.py # Browser automation
│   │   └── chart_visualization/ # Data visualization tools
│   ├── mcp/               # MCP server implementation
│   ├── sandbox/           # Sandboxed execution environment
│   ├── flow/              # Multi-agent flow management
│   └── prompt/            # Prompt templates
├── config/                # Configuration files
├── examples/              # Example use cases
├── tests/                 # Test suite
└── TNE-CONTEXT/          # Project context documentation
```

## Entry Points

1. **main.py**: Standard single-agent interface
2. **run_mcp.py**: MCP-enabled agent with tool support
3. **run_flow.py**: Multi-agent orchestration

### Entry Point Details

#### 1. main.py - Simple Manus Agent

**Purpose**: Run a single Manus agent with optional prompt parameter

**Usage**:
```bash
# Interactive mode (asks for prompt)
python main.py

# Direct prompt mode
python main.py --prompt "Your task here"
```

**Command Line Options**:
- `--prompt`: Optional. Provide a prompt directly from command line

**Example**:
```bash
python main.py --prompt "Write a Python function to calculate fibonacci numbers"
```

**Configuration**: Uses global LLM settings from config/config.toml

#### 2. run_mcp.py - MCP-Enabled Agent

**Purpose**: Run an MCP (Model Context Protocol) agent with tool support

**Usage**:
```bash
# Interactive mode (continuous conversation)
python run_mcp.py --interactive

# Single prompt mode
python run_mcp.py --prompt "Your task here"

# Default mode (asks for single prompt)
python run_mcp.py

# With specific connection type
python run_mcp.py --transport sse
```

**Command Line Options**:
- `--transport`: Connection type ('stdio' or 'sse', default: 'stdio')
- `--interactive`: Enable interactive mode for continuous conversation
- `--prompt`: Provide a single prompt directly

**Connection Types**:
- **stdio**: Standard input/output (default) - for terminal use
- **sse**: Server-sent events - for web/network connections

**Examples**:
```bash
# Interactive chat session
python run_mcp.py --interactive

# Single task with SSE transport
python run_mcp.py --transport sse --prompt "Analyze this data file"
```

#### 3. run_flow.py - Multi-Agent Orchestration

**Purpose**: Run multi-agent workflows with planning capabilities

**Usage**:
```bash
# Basic multi-agent flow
python run_flow.py

# With data analysis agent enabled
# (Set use_data_analysis_agent = true in config.toml)
python run_flow.py
```

**Configuration Required**:
```toml
# In config/config.toml
[runflow]
use_data_analysis_agent = true  # Enable data analysis agent
```

**Features**:
- Automatic agent selection based on task
- Planning agent coordinates workflow
- 60-minute timeout for complex operations
- Optional data analysis agent integration

**Agent Types Available**:
- Manus (general purpose)
- DataAnalysis (when enabled in config)

**Example Workflow**:
```bash
# Configure to enable data analysis
echo '[runflow]\nuse_data_analysis_agent = true' >> config/config.toml

# Run flow with both agents available
python run_flow.py
# Enter prompt: "Analyze sales data and create a report with visualizations"
```

#### 4. run_mcp_server.py - MCP Server Mode

**Purpose**: Run OpenManus as an MCP server for external clients

**Usage**:
```bash
# Run with stdio transport (default)
python run_mcp_server.py

# Run with specific transport
python run_mcp_server.py --transport sse
```

**Command Line Options**:
- `--transport`: Server transport type ('stdio' or 'sse')

**Server Mode Features**:
- Accepts connections from MCP-compatible clients
- Provides OpenManus capabilities as a service
- Suitable for integration with other tools

**Example Integration**:
```bash

## 5. Application Architecture

### Core Directory Structure

The OpenManus application is organized into a modular architecture within the `app/` directory:

```
app/
├── __init__.py       # Python version check (3.11-3.13)
├── config.py         # Configuration management system
├── schema.py         # Core data models and types
├── llm.py           # LLM client with token management
├── bedrock.py       # AWS Bedrock alternative client
├── exceptions.py    # Custom exception definitions
├── logger.py        # Logging configuration
├── agent/           # Agent implementations
├── flow/            # Multi-agent flow orchestration
├── mcp/             # Model Context Protocol server
├── prompt/          # Prompt templates and management
├── sandbox/         # Docker-based code execution
└── tool/            # Tool collection and implementations
```

### Core Components

#### Configuration System (`app/config.py`)
- **Singleton Pattern**: Thread-safe configuration management
- **TOML-based**: Loads from `config/config.toml` or `config/config.example.toml`
- **Settings Classes**:
  - `LLMSettings`: Model, API keys, tokens, temperature
  - `BrowserSettings`: Headless mode, security, proxy support
  - `SearchSettings`: Search engines with fallback chain
  - `SandboxSettings`: Docker container configuration
  - `MCPSettings`: MCP server configurations from JSON
  - `RunflowSettings`: Multi-agent flow options
- **Key Features**:
  - Multi-LLM support with per-model overrides
  - Token limit management (max_input_tokens)
  - Workspace directory management

#### Data Models (`app/schema.py`)
- **Message System**:
  - `Role` enum: SYSTEM, USER, ASSISTANT, TOOL
  - `Message` class: Unified message format with image support
  - Supports tool calls and multimodal content
  - Operator overloading for message concatenation
- **Tool System**:
  - `ToolChoice` enum: NONE, AUTO, REQUIRED
  - `ToolCall` class: Function call representation
- **Memory Management**:
  - `Memory` class: Message history with size limits
  - Automatic message pruning when limit exceeded

#### LLM Client (`app/llm.py`)
- **Multi-Provider Support**:
  - OpenAI API (including Azure)
  - AWS Bedrock (via bedrock.py)
  - Ollama local models
- **Token Management**:
  - Sophisticated token counting for text and images
  - Per-message and cumulative token tracking
  - Token limit enforcement with custom exceptions
- **Advanced Features**:
  - Streaming and non-streaming responses
  - Image support for multimodal models
  - Tool/function calling with retry logic
  - Automatic tokenizer selection
- **Supported Models**:
  - Reasoning models: o1, o3-mini
  - Multimodal: GPT-4V, GPT-4o, Claude-3 variants

#### AWS Bedrock Client (`app/bedrock.py`)
- **OpenAI Compatibility Layer**: Translates between OpenAI and Bedrock formats
- **Streaming Support**: Real-time response streaming
- **Tool Use**: Converts function calling between formats
- **Response Formatting**: Maintains OpenAI response structure

#### Exception Handling (`app/exceptions.py`)
- `OpenManusError`: Base exception class
- `TokenLimitExceeded`: Token limit violations
- `ToolError`: Tool execution failures

### Architecture Patterns

1. **Singleton Configuration**: Thread-safe global configuration access
2. **Message Abstraction**: Unified message format across providers
3. **Provider Abstraction**: Common interface for different LLM providers
4. **Token Budget Management**: Proactive token limit enforcement
5. **Retry Logic**: Exponential backoff for API failures
6. **Type Safety**: Pydantic models for validation

### Key Design Decisions

1. **Modular Provider Support**: Easy addition of new LLM providers
2. **Token-First Design**: All operations consider token costs
3. **Streaming by Default**: Better user experience for long responses
4. **Image Support**: Native multimodal capabilities
5. **Tool Standardization**: Consistent tool interface across providers
# Start server with SSE for web clients
python run_mcp_server.py --transport sse
# Server will listen for MCP protocol connections
```

### Configuration Notes

All entry points use the configuration from `config/config.toml`. Key settings include:

```toml
# Global LLM configuration
[llm]
model = "gpt-4o"
base_url = "https://api.openai.com/v1"
api_key = "sk-..."  # Your API key
max_tokens = 4096
temperature = 0.0

# Flow-specific settings
[runflow]
use_data_analysis_agent = false  # Set to true to enable
```

### Choosing the Right Entry Point

- **Use `main.py`** for simple, single-agent tasks
- **Use `run_mcp.py`** for interactive sessions or when you need MCP tool support
- **Use `run_flow.py`** for complex tasks requiring multiple agents
- **Use `run_mcp_server.py`** to provide OpenManus as a service to other applications
4. **run_mcp_server.py**: MCP server mode

## Agent Types

### 1. Manus Agent
The main agent implementation supporting general-purpose tasks with tool usage.

### 2. ReAct Agent
Implements the ReAct (Reasoning + Acting) pattern for structured problem-solving.

### 3. Browser Agent
Specialized for web browsing and automation tasks using Playwright.

### 4. Data Analysis Agent
Focused on data processing, analysis, and visualization tasks.

### 5. SWE Agent
Software Engineering agent for code-related tasks.

### 6. MCP Agent (`app/agent/mcp.py`)
- **Purpose**: Model Context Protocol compliant agent for standardized interactions
- **Key Features**:
  - Supports both SSE (Server-Sent Events) and stdio transport protocols
  - Dynamic tool loading from MCP servers
  - Automatic tool schema refresh every 5 steps
  - Tool addition/removal notifications
  - Graceful handling of server disconnections
  - Built-in cleanup on exit
- **Connection Types**:
  - **stdio**: Standard input/output for terminal-based servers
  - **sse**: Server-Sent Events for web-based servers
- **Tool Management**:
  - Connects to external MCP servers
  - Makes server tools available through agent interface
  - Monitors tool changes dynamically
  - Notifies user of tool availability changes
- **Special Handling**:
  - Multimedia response support
  - Terminate tool recognition
  - Automatic session cleanup

### Agent System Architecture

The agent system in `app/agent/` provides a hierarchical architecture for creating AI agents:

#### Base Classes

1. **BaseAgent** (`app/agent/base.py`):
   - Abstract base class for all agents
   - Core features:
     - State management (IDLE, RUNNING, FINISHED, ERROR)
     - Memory management with Message objects
     - Step-based execution loop
     - Stuck detection to avoid infinite loops
     - Context manager for safe state transitions
   - Key methods:
     - `run()`: Main execution loop
     - `step()`: Abstract method that subclasses must implement
     - `update_memory()`: Add messages to agent's memory
     - `is_stuck()`: Detect duplicate responses

2. **ReActAgent** (`app/agent/react.py`):
   - Abstract class implementing ReAct (Reasoning and Acting) paradigm
   - Extends BaseAgent
   - Requires implementation of:
     - `think()`: Process state and decide next action
     - `act()`: Execute decided actions
   - `step()` method orchestrates think → act cycle

3. **ToolCallAgent** (`app/agent/toolcall.py`):
   - Base class for tool-using agents
   - Extends ReActAgent
   - Features:
     - LLM tool/function calling integration
     - Tool choice modes: AUTO, REQUIRED, NONE
     - Tool result handling and memory management
     - Automatic cleanup of tool resources
   - Handles special tools (like Terminate) that change agent state

#### Concrete Agent Implementations

1. **Manus** (`app/agent/manus.py`) - General Purpose Agent:
   - Most versatile agent with local and MCP tool support
   - Default tools:
     - PythonExecute
     - BrowserUseTool
     - StrReplaceEditor
     - AskHuman
     - Terminate
   - MCP Integration:
     - Connect to MCP servers via SSE or stdio
     - Dynamically load tools from MCP servers
     - Support for multiple simultaneous MCP connections
   - Browser context helper for web automation

2. **BrowserAgent** (`app/agent/browser.py`) - Web Automation:
   - Specialized for browser control tasks
   - Tools: BrowserUseTool, Terminate
   - Features:
     - Browser state tracking (URL, tabs, scroll position)
     - Screenshot integration in memory
     - Context-aware prompts with browser state
     - BrowserContextHelper manages browser lifecycle

3. **DataAnalysis** (`app/agent/data_analysis.py`) - Data Science:
   - Focused on data analysis and visualization
   - Tools:
     - NormalPythonExecute
     - VisualizationPrepare
     - DataVisualization
     - Terminate
   - Optimized for chart creation and data exploration

4. **SWEAgent** (`app/agent/swe.py`) - Software Engineering:
   - Minimal autonomous programmer
   - Tools: Bash, StrReplaceEditor, Terminate
   - Direct system interaction for coding tasks

5. **MCPAgent** (`app/agent/mcp.py`) - MCP Server Specialist:
   - Dedicated MCP server interaction
   - Features:
     - Dynamic tool loading from MCP servers
     - Periodic tool list refresh (every 5 steps)
     - Multimedia response handling
     - Connection via SSE or stdio
     - Graceful server disconnection handling

#### Agent Selection

Agents are instantiated through the factory pattern:
```python
# From run_flow.py
def create_agent(config_name: str = None) -> BaseAgent:
    agent_class = agent_registry.get(agent_name)
    return agent_class(name=agent_name, llm=llm)
```

Available agents in registry:
- "manus": General purpose (default)
- "browser": Web automation
- "swe": Software engineering
- "data_analysis": Data science
- "mcp": MCP server interaction

## Flow Management System

OpenManus includes a sophisticated flow management system for orchestrating multi-agent workflows with planning capabilities:

### Architecture Overview

```
app/flow/
├── __init__.py           # Package initialization
├── base.py              # BaseFlow abstract class
├── flow_factory.py      # Factory for creating flows
└── planning.py          # PlanningFlow implementation
```

### Core Components

#### 1. BaseFlow Abstract Class (`app/flow/base.py`)

The foundation for all flow implementations:

```python
class BaseFlow:
    """Base class for multi-agent flows supporting flexible agent initialization"""

    def __init__(self, agents: Union[BaseAgent, List[BaseAgent], Dict[str, BaseAgent]]):
        # Supports single agent, list of agents, or named agent dictionary
        self.agents = self._normalize_agents(agents)
        self.primary_agent = self._select_primary_agent()

    async def execute(self, input_text: str) -> str:
        """Abstract method for flow execution"""
        raise NotImplementedError
```

**Key Features**:
- **Flexible Agent Initialization**: Accepts single agents, lists, or dictionaries
- **Automatic Primary Agent Selection**: Intelligently selects the main coordinating agent
- **Unified Interface**: Consistent `execute()` method across all flow types
- **Agent Management**: Handles multiple agent lifecycles

#### 2. FlowFactory (`app/flow/flow_factory.py`)

Factory pattern for creating different flow types:

```python
class FlowType(Enum):
    PLANNING = "planning"
    # Future flow types can be added here

class FlowFactory:
    @staticmethod
    def create_flow(flow_type: FlowType, agents: Union[BaseAgent, List[BaseAgent], Dict[str, BaseAgent]]) -> BaseFlow:
        """Creates appropriate flow instance based on type"""
        if flow_type == FlowType.PLANNING:
            return PlanningFlow(agents)
        # Add more flow types as needed
```

**Features**:
- **Type-Safe Flow Creation**: Enum-based flow type selection
- **Extensible Design**: Easy to add new flow types
- **Consistent Interface**: All flows follow the same creation pattern

#### 3. PlanningFlow (`app/flow/planning.py`)

Advanced planning-based execution flow with sophisticated multi-agent coordination:

```python
class PlanStepStatus(Enum):
    NOT_STARTED = "not_started"
    IN_PROGRESS = "in_progress"
    COMPLETED = "completed"
    BLOCKED = "blocked"

class PlanningFlow(BaseFlow):
    """Planning-based flow with step-by-step execution and agent coordination"""

    def __init__(self, agents: Union[BaseAgent, List[BaseAgent], Dict[str, BaseAgent]]):
        super().__init__(agents)
        self.llm = LLMClient()
        self.plan_steps = []
        self.current_step_index = 0
        self.max_iterations = 50
```

**Advanced Features**:

1. **Multi-Agent Coordination**:
   - Intelligent agent selection based on task requirements
   - Agent type matching (browser, data_analysis, manus, etc.)
   - Fallback to primary agent when no specific match found

2. **Plan Generation and Management**:
   - LLM-powered plan creation from user input
   - Step-by-step execution with status tracking
   - Dynamic plan adjustment based on results

3. **Step Status Management**:
   - `NOT_STARTED`: Initial state for new steps
   - `IN_PROGRESS`: Currently executing steps
   - `COMPLETED`: Successfully finished steps
   - `BLOCKED`: Steps waiting for dependencies

4. **Intelligent Agent Selection**:
   ```python
   def _select_best_agent(self, step_description: str) -> BaseAgent:
       """Selects the most appropriate agent for a given step"""
       # Browser-related tasks
       if any(keyword in step_description.lower() for keyword in
              ['browser', 'web', 'navigate', 'click', 'screenshot']):
           return self._get_agent_by_type('browser')

       # Data analysis tasks
       elif any(keyword in step_description.lower() for keyword in
                ['analyze', 'data', 'chart', 'graph', 'visualize']):
           return self._get_agent_by_type('data_analysis')

       # Default to primary agent
       return self.primary_agent
   ```

5. **Execution Flow**:
   - **Plan Generation**: Creates structured plan from user input
   - **Step Execution**: Executes each step with appropriate agent
   - **Progress Tracking**: Monitors completion status
   - **Error Handling**: Manages failures and retries
   - **Result Integration**: Combines outputs from multiple agents

### Usage Example

```python
from app.flow.flow_factory import FlowFactory, FlowType
from app.agent.manus import Manus
from app.agent.browser import BrowserAgent
from app.agent.data_analysis import DataAnalysis

# Create agents
manus_agent = Manus(name="manus")
browser_agent = BrowserAgent(name="browser")
data_agent = DataAnalysis(name="data_analysis")

# Create planning flow with multiple agents
agents = {
    "manus": manus_agent,
    "browser": browser_agent,
    "data_analysis": data_agent
}

flow = FlowFactory.create_flow(FlowType.PLANNING, agents)

# Execute complex multi-step task
result = await flow.execute(
    "Research competitors, collect their pricing data, and create a comparison chart"
)
```

### Configuration

Flow execution can be configured in `config.toml`:

```toml
[runflow]
use_data_analysis_agent = true  # Enable data analysis agent
max_execution_time = 3600      # 1 hour timeout
```

### Key Design Patterns

1. **Strategy Pattern**: Different flow types for different execution strategies
2. **Factory Pattern**: Clean creation of flow instances
3. **Template Method**: BaseFlow defines common structure, subclasses implement specifics
4. **Observer Pattern**: Status tracking and progress monitoring
5. **Chain of Responsibility**: Agent selection chain with fallbacks

### Integration Points

- **Agent System**: Leverages all agent types for specialized tasks
- **LLM Integration**: Uses LLM for plan generation and decision making
- **Tool System**: Agents within flows can use any available tools
- **Configuration**: Respects global configuration for LLM and agent settings

### Benefits

1. **Intelligent Task Distribution**: Automatically assigns tasks to most suitable agents
2. **Fault Tolerance**: Graceful handling of agent failures with fallbacks
3. **Scalability**: Easy to add new agent types and flow strategies
4. **Monitoring**: Comprehensive progress tracking and status reporting
5. **Flexibility**: Supports both simple and complex multi-agent workflows

## MCP Server Implementation

OpenManus includes a Model Context Protocol (MCP) server that can expose tools to MCP-compatible clients:

### Key Components

1. **MCPServer Class** (`app/mcp/server.py`):
   - Built on FastMCP framework
   - Dynamic tool registration with parameter validation
   - Automatic docstring and signature generation
   - Async tool execution with JSON serialization
   - Stdio transport support

2. **Tool Registration**:
   - Converts BaseTool instances to MCP-compatible functions
   - Validates parameters against tool schemas
   - Preserves parameter descriptions and types
   - Supports required/optional parameter distinction

3. **Default Tools**:
   - `bash`: Command execution
   - `browser`: Browser automation
   - `editor`: String replacement editing
   - `terminate`: Task termination

### Running as MCP Server

```bash
# Run as standalone MCP server
python -m app.mcp.server

# Or use the run_mcp_server.py entry point
python run_mcp_server.py
```

The server communicates via stdio by default, making it compatible with Claude Desktop and other MCP clients.

### MCP Server Architecture

```
┌──────────────────┐     ┌─────────────────┐     ┌──────────────┐
│   BaseTool       │────▶│   MCPServer     │────▶│  FastMCP     │
│   Instances      │     │   Registration  │     │  Protocol    │
└──────────────────┘     └─────────────────┘     └──────────────┘
                                │
                                ▼
                         ┌─────────────────┐
                         │  MCP Clients    │
                         │ (Claude, etc.)  │
                         └─────────────────┘
```

Key features of the implementation:
- **Automatic Parameter Mapping**: JSON Schema to Python type conversion
- **Dynamic Documentation**: Generates docstrings from tool metadata
- **Result Serialization**: Handles various result types (dicts, objects, strings)
- **Cleanup Management**: Proper resource cleanup on exit
- **Logging**: Comprehensive logging for debugging

## Tool Collection

OpenManus includes a comprehensive set of tools organized around the [`BaseTool`](app/tool/base.py:11) abstract class:

### Core Tools

1. **File Operations** ([`str_replace_editor.py`](app/tool/str_replace_editor.py))
   - Commands: `view`, `create`, `str_replace`, `insert`, `undo_edit`
   - Sandbox support via [`FileOperator`](app/tool/file_operators.py) abstraction
   - Line-based editing with history tracking
   - Directory listing up to 2 levels deep
   - Truncation for large files

2. **Command Execution** ([`bash.py`](app/tool/bash.py))
   - Persistent bash sessions with timeout handling
   - Interactive command support
   - Background process management
   - Proper stream handling and buffering

3. **Web Search** ([`web_search.py`](app/tool/web_search.py))
   - Multiple search engines: Google, Bing, DuckDuckGo, Baidu
   - Automatic fallback on failure
   - Content fetching from results
   - Structured [`SearchResponse`](app/tool/web_search.py:53) with metadata
   - See detailed Search Engine Architecture section below

4. **Browser Automation** ([`browser_use_tool.py`](app/tool/browser_use_tool.py))
   - Full browser control via Playwright
   - Actions: navigate, click, type, scroll, extract content
   - Screenshot capabilities
   - Form interaction and element selection

5. **Human Interaction** ([`ask_human.py`](app/tool/ask_human.py))
   - Simple prompt-based user interaction
   - Synchronous input collection

6. **Process Control** ([`terminate.py`](app/tool/terminate.py))
\n\n## Sandbox System\n\nOpenManus includes a Docker-based sandbox system for secure code execution in isolated environments:\n\n### Architecture\n\n```\napp/sandbox/\n├── client.py          # Client interface and factory\n└── core/\n    ├── exceptions.py  # Custom exception classes\n    ├── manager.py     # Multi-sandbox lifecycle management\n    ├── sandbox.py     # Core Docker container wrapper\n    └── terminal.py    # Interactive terminal functionality\n```\n\n### Key Components\n\n1. **SandboxClient** (`app/sandbox/client.py`):\n   - Provides high-level interface for sandbox operations\n   - LocalSandboxClient wraps DockerSandbox functionality\n   - Factory pattern with `create_sandbox_client()`\n   - Protocol for file operations:\n     ```python\n     client = create_sandbox_client()\n     await client.create(config=SandboxSettings())\n     output = await client.run_command(\"python script.py\")\n     await client.write_file(\"/tmp/test.txt\", \"content\")\n     content = await client.read_file(\"/tmp/test.txt\")\n     await client.cleanup()\n     ```\n\n2. **DockerSandbox** (`app/sandbox/core/sandbox.py`):\n   - Core Docker container management\n   - Resource limits (CPU, memory)\n   - Network isolation options\n   - Volume bindings for file sharing\n   - File operations with tar streaming\n   - Command execution with timeout control\n   - Automatic cleanup with context manager\n   - Security features:\n     - Path traversal prevention\n     - Safe path resolution\n     - Container isolation\n\n3. **SandboxManager** (`app/sandbox/core/manager.py`):\n   - Manages multiple sandbox instances\n   - Concurrency control with locks\n   - Automatic cleanup of idle sandboxes\n   - Resource limits (max 100 sandboxes by default)\n   - Statistics tracking\n   - Lifecycle management:\n     ```python\n     manager = SandboxManager(\n         max_sandboxes=100,\n         idle_timeout=3600,\n         cleanup_interval=300\n     )\n     sandbox_id = await manager.create_sandbox(config)\n     sandbox = await manager.get_sandbox(sandbox_id)\n     await manager.delete_sandbox(sandbox_id)\n     ```\n\n4. **AsyncDockerizedTerminal** (`app/sandbox/core/terminal.py`):\n   - Interactive terminal sessions in containers\n   - Socket-based communication\n   - Command sanitization (prevents dangerous operations)\n   - Async execution with timeout support\n   - Session management:\n     ```python\n     terminal = AsyncDockerizedTerminal(\n         container_id,\n         working_dir=\"/workspace\",\n         env_vars={\"PYTHONUNBUFFERED\": \"1\"}\n     )\n     await terminal.init()\n     output = await terminal.run_command(\"ls -la\", timeout=30)\n     await terminal.close()\n     ```\n\n5. **Exception Handling** (`app/sandbox/core/exceptions.py`):\n   - SandboxError: Base exception class\n   - SandboxTimeoutError: Command execution timeouts\n   - SandboxResourceError: Resource-related errors\n\n### Configuration\n\nSandbox settings (from `app/config.py`):\n- `image`: Docker image to use (default: \"python:3.12-slim\")\n- `memory_limit`: Memory limit for container\n- `cpu_limit`: CPU quota (0.0-1.0)\n- `network_enabled`: Allow network access (default: False)\n- `timeout`: Default command timeout\n- `work_dir`: Working directory in container\n\n### Usage Example\n\n```python\nfrom app.sandbox.client import create_sandbox_client\nfrom app.config import SandboxSettings\n\n# Create sandbox client\nclient = create_sandbox_client()\n\n# Configure and create sandbox\nconfig = SandboxSettings(\n    image=\"python:3.12-slim\",\n    memory_limit=\"512m\",\n    cpu_limit=0.5,\n    network_enabled=False\n)\n\nawait client.create(config)\n\n# Execute code\nawait client.write_file(\"script.py\", \"print('Hello from sandbox!')\")\noutput = await client.run_command(\"python script.py\")\nprint(output)  # \"Hello from sandbox!\"\n\n# Cleanup\nawait client.cleanup()\n```\n\n### Security Features\n\n1. **Resource Isolation**:\n   - Memory and CPU limits\n   - Network isolation (disabled by default)\n   - Filesystem isolation with controlled volume mounts\n\n2. **Command Sanitization**:\n   - Blocks dangerous commands (rm -rf /, mkfs, etc.)\n   - Path traversal prevention\n   - Safe file operations\n\n3. **Automatic Cleanup**:\n   - Idle timeout for unused sandboxes\n   - Forced cleanup on errors\n   - Resource tracking and limits\n\n
   - Graceful termination with status
   - Success/failure indication

### Advanced Tools

7. **MCP Integration** ([`mcp.py`](app/tool/mcp.py))
   - [`MCPClients`](app/tool/mcp.py:37) manages multiple MCP servers
   - Support for stdio and SSE transports
   - Dynamic tool discovery and registration
   - Tool name sanitization for compatibility
   - Session management with proper cleanup

8. **Type-Safe Response Generation** ([`create_chat_completion.py`](app/tool/create_chat_completion.py))
   - Dynamic schema generation from TypedDict
   - Structured output validation
   - Integration with LLM function calling

9. **Planning System** ([`planning.py`](app/tool/planning.py))
   - CRUD operations for plans
   - Hierarchical step management
   - Progress tracking
   - JSON-based plan storage

10. **Chart Visualization** ([`chart_visualization/`](app/tool/chart_visualization/))
     - **Overview**: Sophisticated Node.js/TypeScript visualization system integrated with Python
     - **Key Components**:
       - [`VisualizationPrepare`](app/tool/chart_visualization/chart_prepare.py): Data analysis preparation
         - Two modes: `visualization` (CSV→Chart) and `insight` (add insights to charts)
         - Generates JSON configuration for chart generation
         - Outputs cleaned CSV data files
       - [`DataVisualization`](app/tool/chart_visualization/data_visualization.py): VMind chart generation
         - Uses [@visactor/vmind](https://github.com/VisActor/VMind) for AI-powered charts
         - Renders with [@visactor/vchart](https://github.com/VisActor/VChart)
         - Supports PNG and interactive HTML output
         - Multi-language support (English/Chinese)
         - Async subprocess execution of TypeScript code
       - [`NormalPythonExecute`](app/tool/chart_visualization/python_execute.py): Safe Python execution
         - Similar to main python_execute but adapted for visualization
     - **Installation Requirements**:
       ```bash
       # Install Node.js 18+
       curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/v0.39.7/install.sh | bash
       nvm install node
       nvm use node

       # Install dependencies
       cd app/tool/chart_visualization
       npm install
       ```
     - **Architecture**:
       - Python prepares data and generates metadata
       - Node.js subprocess handles chart generation via VMind
       - Communication via JSON through stdin/stdout
       - Results saved to workspace/visualization/

### Tool Architecture

```
BaseTool (Abstract)
├── name: str
├── description: str
├── parameters: dict (JSON Schema)
└── execute(**kwargs) -> ToolResult

ToolResult
├── output: Optional[str]
├── error: Optional[str]
├── base64_image: Optional[str]
└── system: Optional[str]
```

All tools follow this pattern:
- Inherit from [`BaseTool`](app/tool/base.py:11)
- Define JSON Schema parameters
- Implement async [`execute()`](app/tool/base.py:20) method
- Return [`ToolResult`](app/tool/base.py:24) with structured output

### Tool Collection Management

The [`ToolCollection`](app/tool/tool_collection.py) class manages groups of tools:
- Dynamic tool discovery
- Name-based lookup via `tool_map`
- Support for tool addition/removal
- Used by agents to access their tools

## Configuration Details

### Environment Variables

The system supports configuration through environment variables:
- `OPENAI_API_KEY`: OpenAI API key
- `ANTHROPIC_API_KEY`: Anthropic API key (if using Claude)
- `GOOGLE_API_KEY`: Google search API key
- Other provider-specific keys

### Advanced Configuration

For multi-agent flows, enable specific agents in config.toml:
```toml
[runflow]
use_data_analysis_agent = true  # Enable data analysis agent
```

## Development Environment

The project includes development environment configuration:
- `.tool-versions`: Specifies Python 3.12.9 for asdf
- `.envrc`: Configures direnv with uv layout

## Chart Visualization System

OpenManus includes an advanced chart visualization system that combines Python data processing with TypeScript/Node.js visualization rendering:

### Architecture Overview

```
┌─────────────────────┐     ┌──────────────────────┐     ┌─────────────────┐
│  Python Tool Layer  │────▶│   JSON Configuration │────▶│ Node.js VMind   │
│ (Data Preparation)  │     │    (Intermediate)    │     │  (Rendering)    │
└─────────────────────┘     └──────────────────────┘     └─────────────────┘
```

### Tool Workflow

1. **visualization_preparation** (Python)
   - Loads and processes raw data
   - Generates cleaned CSV files
   - Creates JSON configuration with chart metadata
   - Two modes:
     - **visualization**: Convert data to charts
     - **insight**: Add insights to existing charts

2. **data_visualization** (Python → Node.js)
   - Reads JSON configuration from step 1
   - Invokes Node.js subprocess with VMind
   - Passes LLM configuration for AI-powered chart generation
   - Returns chart files (PNG/HTML) and optional insights

### Input/Output Examples

#### Visualization Mode
```python
# Step 1: Prepare data
prepare_tool = VisualizationPrepare()
result = await prepare_tool.execute(
    code_type="visualization",
    code='''
    import pandas as pd
    # Load and process data
    df = pd.read_csv("sales.csv")
    # Clean and transform
    monthly_sales = df.groupby("month")["revenue"].sum()
    # Save cleaned data
    monthly_sales.to_csv("monthly_revenue.csv")
    # Generate metadata
    json_data = [{
        "csvFilePath": "monthly_revenue.csv",
        "chartTitle": "Monthly Revenue Trend"
    }]
    with open("chart_config.json", "w") as f:
        json.dump(json_data, f)
    print("chart_config.json")
    '''
)

# Step 2: Generate chart
viz_tool = DataVisualization()
result = await viz_tool.execute(
    json_path="chart_config.json",
    output_type="html",  # or "png"
    tool_type="visualization",
    language="en"
)
```

#### Insight Mode
```python
# Add insights to existing charts
prepare_tool = VisualizationPrepare()
result = await prepare_tool.execute(
    code_type="insight",
    code='''
    # Select insights to add
    insights_config = [{
        "chartPath": "visualization/monthly_revenue.html",
        "insights_id": [1, 3, 5]  # Specific insight IDs
    }]
    with open("insights_config.json", "w") as f:
        json.dump(insights_config, f)
    print("insights_config.json")
    '''
)
```

### VMind Integration

The system leverages VMind's capabilities:
- **Intelligent Chart Selection**: AI determines best chart type
- **Data-Driven Insights**: Automatic pattern detection
- **Customizable Themes**: Light/dark modes, custom styling
- **Interactive Features**: HTML output supports zoom, pan, tooltips

### Configuration

VMind uses the default LLM configuration from `config.toml`:
```toml
[llm]
model = "gpt-4o"
base_url = "https://api.openai.com/v1"
api_key = "sk-..."
```

### Output Structure

Charts are saved to `workspace/visualization/`:
- PNG files: Static images at 1000x1000 default
- HTML files: Interactive full-page charts
- Markdown insights: Analysis and patterns detected

## Search Engine Architecture

OpenManus implements a unified search architecture with multiple search engine backends:

### Base Classes ([`app/tool/search/base.py`](app/tool/search/base.py))

```python
class SearchItem(BaseModel):
    """Represents a single search result item"""
    title: str
    url: str
    description: Optional[str] = None

class WebSearchEngine(BaseModel):
    """Base class for web search engines"""
    def perform_search(query: str, num_results: int = 10) -> List[SearchItem]
```

### Search Engine Implementations

1. **Google Search** ([`google_search.py`](app/tool/search/google_search.py))
   - Uses `googlesearch-python` library
   - Simple implementation with direct search API
   - Returns results as SearchItem objects

2. **Bing Search** ([`bing_search.py`](app/tool/search/bing_search.py))
   - Custom HTML parsing implementation
   - Robust session management with headers
   - Pagination support with next page navigation
   - Features:
     - Multiple user agents for reliability
     - Result truncation (300 char limit)
     - Error handling for parsing failures
     - Incremental result fetching

3. **DuckDuckGo Search** ([`duckduckgo_search.py`](app/tool/search/duckduckgo_search.py))
   - Uses `duckduckgo_search` library (DDGS)
   - Handles multiple result formats:
     - String URLs
     - Dictionary results
     - Object attributes
   - Robust fallback handling

4. **Baidu Search** ([`baidu_search.py`](app/tool/search/baidu_search.py))
   - Custom implementation for Chinese search
   - Similar parsing approach to Bing
   - Handles various result formats

### Integration with WebSearch Tool

The [`WebSearch`](app/tool/web_search.py) tool integrates these engines:
- Configurable search engine selection
- Automatic fallback chain on failures
- Content fetching from search results
- Result limit enforcement
- Error reporting with fallback notifications

### Usage Example

```python
# Direct engine usage
from app.tool.search.google_search import GoogleSearchEngine

engine = GoogleSearchEngine()
results = engine.perform_search("OpenManus AI framework", num_results=5)

# Through WebSearch tool
from app.tool.web_search import WebSearch

search_tool = WebSearch()
result = await search_tool.execute(
    query="AI agents",
    num_results=10,
    fetch_content=True
)
```

### Key Design Features

1. **Unified Interface**: All engines implement the same base class
2. **Standardized Output**: SearchItem model ensures consistent results
3. **Error Resilience**: Each engine handles parsing failures gracefully
4. **Flexibility**: Easy to add new search engines
5. **Content Fetching**: Optional content retrieval from result URLs

## Community and Support

- **Discord**: [Join the community](https://discord.gg/DYn29wFk9z)
- **Demo**: [Try on Hugging Face](https://huggingface.co/spaces/lyh-917/OpenManusDemo)
- **Issues**: Report bugs and request features on GitHub
- **Email**: mannaandpoem@gmail.com

## Related Projects

- **OpenManus-RL**: Reinforcement learning optimization for LLM agents

## Acknowledgments

Built on foundations from:
- anthropic-computer-use
- browser-use
- MetaGPT
- OpenHands
- SWE-agent

---

This documentation is a work in progress. More detailed sections will be added as the analysis continues.
