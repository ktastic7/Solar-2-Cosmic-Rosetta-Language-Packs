"""Include the separate selector's portable tests in normal repository validation."""
from pathlib import Path
import unittest

def load_tests(loader, tests, pattern):
    selector_tests = Path(__file__).resolve().parents[1] / "regional-selector" / "tests"
    tests.addTests(unittest.TestLoader().discover(str(selector_tests), pattern="test_recipe.py"))
    return tests
