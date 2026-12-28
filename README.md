# FutureTech Academy – AI Customer Service Bot

Telegram bot that answers students' questions in Arabic about courses, prices, branches and policies. Built with n8n, an AI Agent, MCP and Supabase as the final practical exam of an n8n Automation course.

## Architecture

```
Student (Telegram)
      |
FutureTech_Zaina  ->  AI Agent (Google Gemini + Memory)
      |
  MCP Client
      |
mcp_FutureTech    ->  get_courses / get_branches / get_policies
      |
   Supabase
```

### 1. Bot workflow

![Bot workflow](screenshots/workflow_bot.png)

- **Telegram Trigger** receives the student's message.
- **AI Agent** understands the question and chooses the right tool.
- **Simple Memory** keeps a separate conversation for each chat ID.
- **MCP Client** connects the agent to the MCP server.
- **Telegram** sends the answer back to the same student.

### 2. MCP server workflow

![MCP server workflow](screenshots/workflow_mcp_server.png)

| Tool | Supabase table | Used for |
|---|---|---|
| `get_courses` | `courses` | Prices, duration, level, enrollment status |
| `get_branches` | `branches` | Addresses, phones, working hours |
| `get_policies` | `policies_faqs` | Payment, installments, refund, certificates |

### 3. Database

![Courses table](screenshots/supabase_courses.png)

The agent is instructed to answer only from the database. If something is not there (for example a course start date), it says so and gives a branch phone number.

## Repository structure

```
workflows/
  FutureTech_Zaina.json      Telegram bot and AI Agent
  mcp_FutureTech.json        MCP server with the Supabase tools
database/
  futuretech_supabase.sql    Tables and data (12 courses, 5 branches, 10 policies)
demo/
  FutureTech_Bot_Demo.mp4    Demo video
screenshots/
```

## Setup

1. Run `database/futuretech_supabase.sql` once in the Supabase SQL Editor.
2. Import `workflows/mcp_FutureTech.json` into n8n, add your Supabase credential and publish it.
3. Import `workflows/FutureTech_Zaina.json` and add your Telegram and Google Gemini credentials.
4. In **MCP Client**, check that the endpoint matches your n8n address (default: `http://localhost:5678/mcp/mcp_FutureTech`).
5. Telegram needs a public HTTPS URL to reach n8n. Set it, then publish the bot workflow.

No API keys are included in this repository.

## Author

Zaina Albakri – [zainaalbakri.github.io](https://zainaalbakri.github.io/)
