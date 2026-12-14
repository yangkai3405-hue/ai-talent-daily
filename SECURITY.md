# Security Policy

## Do not commit secrets

Never commit:

- Feishu/Lark app IDs or app secrets
- User or bot tokens
- Chat IDs for private groups
- API keys
- Local logs
- Message IDs
- Personal contact information

Use environment variables for runtime configuration.

## Reporting a vulnerability

If you find a security issue, please open a private GitHub security advisory rather than posting exploit details publicly.

## Operational safety

- Keep Feishu sending opt-in.
- Do not run generated commands from untrusted prompts.
- Review generated reports before sending them to a broad audience.
- Store credentials in your platform's approved secret manager, not in this repository.
