# Cognitive-Financial Architecture

## Integration entry points

| Task                                                 | Start at                                                                                                                                                                    |
| ---------------------------------------------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Trace framework initialization                       | `HybridCognitiveFinancialFramework.initialize()` in `src/integration/master_integration.py`                                                                                 |
| Inspect AtomSpace-style storage                      | `AtomSpaceCore` and `FinancialAtomSpace` in `src/core/atomspace_bindings.py`                                                                                                |
| Inspect SQLite access or transaction-to-atom mapping | `GnuCashDataAccess` in `src/core/gnucash_access.py` handles data access; `GnuCashAtomBridge` in `src/bridges/opencog_gnucash.py` maps transactions to atom representations. |
| Change ElizaOS/OpenCog adapters                      | `AtomSpaceProvider`, `CogServerAction`, `PLNReasoner`, and `OpenCogAgentTemplate` in `src/bridges/elizaos_opencog.py`                                                       |
| Change ElizaOS financial agent logic                 | `src/bridges/elizaos_gnucash.py` (categorization, expense analysis, budgets, and alerts)                                                                                    |
| Change Scheme integration                            | `src/hypergraph/cognitive-integration.scm`, `src/schemes/`, and `docs/scheme-cognitive-grammar.md`                                                                          |

The Python `AtomSpaceCore` stores atoms and links in dictionaries. The `AtomSpaceProvider` exercised by the bridge smoke test initializes a mock implementation. A passing smoke test does not establish connectivity to, or parity with, an external OpenCog service.

When editing a bridge, trace its input and output through the caller before changing a payload. Run `python3 -B test_integration_basic.py` for changes covered by that test; it exercises provider storage/query, CogServer action, PLN reasoning, and the agent template. For repository-specific adapters, compare the matching files under `src/bridges/`, `src/schemes/`, `src/plugins/`, and `docs/integration/`. Check the templates before editing generated files; see [Repository Discovery](repository-discovery.md).

## BeastMode inference

- `BeastModeEngine` in `beastmode/core/inference_engine.py` defines the request and result types and drives inference. Model loading, batching, and caching are in the other modules under `beastmode/core/`.
- `beastmode/backends/` contains CPU and GPU backends; `beastmode/optimizers/` contains quantization, pruning, and distillation code.
- `CognitiveInferenceAdapter` in `beastmode/cognitive_integration.py` is the adapter to inspect for cognitive inference.
- Start with `beastmode/README.md` and `demo_beastmode.py` for examples. When evaluating a run, record the model format and effective backend: `beastmode/core/model_loader.py` has mock model paths, so a demo completing is not proof of actual acceleration.
