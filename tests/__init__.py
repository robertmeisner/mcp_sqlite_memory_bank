# Package marker so the test suite imports as `tests.*` (tests import each
# other, e.g. `from tests.test_api import extract_result`). Also prevents a
# stray `tests` package from site-packages (e.g. ultralytics) shadowing this
# directory when the repository root is first on sys.path.
