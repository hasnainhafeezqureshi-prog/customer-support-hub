# Customer Support Hub

Turns complaint form entries into tracked support tickets and a weekly report.
Built with n8n, Supabase (PostgreSQL), HubSpot, Gmail and Google Sheets.
A practice project.

## What it does
1. Saves each complaint from a form to the database.
2. Creates or updates the customer in HubSpot and opens a ticket.
3. Emails the customer a ticket number.
4. Syncs HubSpot contacts to the database, page by page.
5. Updates ticket status and adds a weekly report row.
6. Logs failed runs and sends an email alert.

## Files
| File | Purpose |
|---|---|
| sql/schema.sql | Database tables |
| sql/queries.sql | Practice queries |
| workflows/01-intake.json | Form to ticket |
| workflows/02-ticket-sync.json | Contact sync with pagination |
| workflows/03-weekly-report.json | Status sync and report |
| workflows/04-error-handler.json | Error log and alert |
| workflows/rate-limit-test.json | Batch updates for rate limits |

## Setup
1. Run sql/schema.sql in Supabase.
2. Import the workflows into n8n.
3. Add Postgres, HubSpot, Gmail and Google Sheets credentials.
4. Set the alert email and report sheet, then publish.

## Known limits
- Submitting the same complaint twice creates two tickets.
- Any HubSpot stage other than Closed counts as open.

## Screenshots
![Intake](screenshots/01_workflow.png)
![Intake](screenshots/02_workflow.png)
![Intake](screenshots/03_workflow.png)
![Intake](screenshots/04_workflow.png)
![Intake](screenshots/sheets.png)
![Intake](screenshots/rate_workflow.png)