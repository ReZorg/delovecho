# Python Integration Configuration

## ElizaOS runtime

Start with `create_default_elizaos_config()` in `src/elizaos/integration.py`. Pass an `elizaos` dictionary to `HybridCognitiveFinancialFramework` in `src/integration/master_integration.py`. See `demo_elizaos_complete.py` for an example of the configuration shape, not a production deployment recipe.

| Section      | Supported keys or entries to inspect                                                                                                                                   |
| ------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `models`     | `openai`, `anthropic`, `gemini`: `enabled`, `model_name`, `api_key`.                                                                                                   |
| `connectors` | `discord` and `telegram`: `enabled`, `bot_token`; Discord also uses `application_id`.                                                                                  |
| `memory`     | `db_path`, `max_memory_items`, `retention_days`, `importance_threshold`. The default path in the config factory is `data/elizaos_memory.db`.                           |
| `dashboard`  | `host`, `port`, `debug`. The config factory defaults to `0.0.0.0:3000`, but `_run_server()` in `src/elizaos/dashboard.py` runs a mock loop and does not bind a server. |

`ElizaOSFramework` checks `OPENAI_API_KEY`, `ANTHROPIC_API_KEY`, and `GEMINI_API_KEY` for enabled providers. Its connector initialization checks `DISCORD_API_TOKEN`, `DISCORD_APPLICATION_ID`, and `TELEGRAM_BOT_TOKEN`. Enable only the clients a task needs; prefer mocks for provider or connector tests that do not need live calls.

## GnuCash data

The Python framework reads the `gnucash.database_path` config entry and defaults to `data/gnucash_demo.sqlite`. This path is passed to `GnuCashDataAccess`, which opens SQLite and can create a mock database if the file is missing. Use a disposable database or a copy of a test book; do not point demos at live financial records. The native XML/SQL backends are a separate layer under `libgnucash/backend/`.

## Environment template

`.env.template` lists example OpenCog endpoints, ElizaOS settings, a GnuCash file path, and discovery settings. Before setting an example variable, check whether the entry point reads it. In particular, the framework's SQLite path comes from the config dictionary above, not automatically from `GNUCASH_FILE_PATH`. Discovery uses `GITHUB_TOKEN` from the environment, not a token committed to the repository.
