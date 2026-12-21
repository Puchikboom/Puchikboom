# Portfolio Starter — Batch 1

Three original projects for Daniela Frías Ibarra to review, run locally and publish independently.

| Repository | Runtime | Tests |
|---|---|---|
| wordpress-security-auditor | Node.js 20+ | 3 |
| website-qa-auditor | Python 3.10+ | 3 |
| typed-api-contract-checker | Node.js 24+ | 4 |

All ten tests passed in the authoring environment (Node.js 24 and Python 3.12). The checks use local fixtures or mock responses, not live targets. GitHub Actions workflows are included but not executed until pushed.

## Publish on your own computer
Review the code and chosen visibility first. Ensure Git and GitHub CLI are installed and authenticated as Puchikboom, and that your Git author configuration is set.

```bash
gh auth status
bash publish.sh --public
```

Type PUBLISH at the prompt. To keep the new repositories private instead, pass --private. Existing remote repositories are skipped; if an unexpected error occurs, the script stops. Nothing is deleted or force-pushed. If interrupted after a local repository is initialized, review that repository before restarting. The script has not been executed against GitHub.

These projects are initial working implementations, not evidence of prior employment or production experience. Review and understand them before showcasing them in interviews.
