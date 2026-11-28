# Repository Discovery and Generated Integrations

## Workflow and data flow

`.github/workflows/repo-discovery.yml` is named **Repository Discovery and Integration**. It runs on a daily schedule (02:00 UTC) or manual dispatch. The job uses Python 3.11, installs `requests` and `PyGithub`, supplies the workflow's `GITHUB_TOKEN` to discovery, and has a conditional pull-request step based on `git diff --quiet`.

To reproduce the script sequence from an **elizoscog** checkout, use a disposable worktree or review the generated diff before keeping it:

```bash
# In an active Python virtual environment:
python -m pip install requests PyGithub
python scripts/discover_repos.py opencog
python scripts/discover_repos.py elizaOS
python scripts/generate_checklists.py
python scripts/update_docs.py
git status --short
```

1. `discover_repos.py` writes `data/repositories/opencog_repos.json` and `data/repositories/elizaos_repos.json`. Without `GITHUB_TOKEN`, or when discovery returns no repositories, the script uses fallback data. An offline run with no token can check generation, but is not a fresh inventory.
2. `generate_checklists.py` reads those JSON files and writes `docs/integration/opencog_features.md` and `docs/integration/elizaos_features.md`. It skips absent inputs.
3. `update_docs.py` updates `TODO-OC.md` and `TODO-ES.md` when the corresponding JSON inputs exist, and writes `docs/integration/README.md`.

## Generating or extending adapters

The scheduled job does not run `scripts/generate_integrations.py`. That is a separate generator for adapter scaffolding:

- Inspect `IntegrationGenerator.generate_all_integrations()`. It reads `opencog_analysis.json` and `elizaos_analysis.json` from `docs/integration/`, not the scheduled job's catalog JSON. It writes plugin, Scheme, bridge, and documentation files for entries with high or medium checklist priority.
- `IntegrationGenerator.__init__()` hardcodes `/home/runner/work/elizoscog/elizoscog`. Changing the working directory does not redirect it. Before running locally, adjust the base path in a disposable copy of the generator and checkout; it opens destination files for writing and can overwrite matching files.
- Do not confuse `scripts/discover_repos.py` with `scripts/discover_repositories.py`. The scheduled workflow calls the former.

## Related checks

`.github/workflows/test-integration.yml` (**Test Integration Scripts**) runs the documentation and checklist scripts and exercises cognitive flowchart scripts. It is filtered to pushes to `main` or `copilot/*`, and PRs targeting `main`. Check these filters before treating a missing run as a failure.
