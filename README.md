# FutureTech Academy – AI Customer Service Bot

Telegram bot that answers students' questions in Arabic about courses, prices, branches and policies. Built with n8n, an AI Agent and Supabase as the final practical exam of an n8n Automation course.

![Workflow](screenshots/workflow.png)

## How it works

1. **Telegram Trigger** receives the student's message.
2. **AI Agent** (Google Gemini) decides which tool it needs.
3. **Supabase tools** read the data: `get_courses`, `get_branches`, `get_policies`.
4. **Simple Memory** keeps a separate conversation for each chat ID.
5. **Telegram** sends the answer back to the same student.

The agent is instructed to answer only from the database. If something is not there (for example a course start date), it says so and gives a branch phone number.

## Files

| File | Content |
|---|---|
| `FutureTech_Zaina.json` | n8n workflow |
| `futuretech_supabase.sql` | Tables and data (12 courses, 5 branches, 10 policies) |
| `FutureTech_Bot_Demo.mp4` | Demo video |
| `screenshots/` | Workflow and database |

## Setup

1. Run `futuretech_supabase.sql` once in the Supabase SQL Editor.
2. Import `FutureTech_Zaina.json` into n8n.
3. Add your own credentials: Supabase, Google Gemini and Telegram.
4. Make sure n8n has a public HTTPS URL, then publish the workflow.

No API keys are included in this repository.

## Author

Zaina Albakri – [zainaalbakri.github.io](https://zainaalbakri.github.io/)
