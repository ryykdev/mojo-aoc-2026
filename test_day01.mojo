from std.testing import assert_equal, assert_false, assert_raises, assert_true, TestSuite
from day01 import solve, solve_part_two
from helpers import parse_list_of_integers

comptime EXAMPLE_INPUT = """57
57
55
57
76
78
57
45
43
78
43
76
43
78
57
45
57
76
43
43
76"""

def test_part_one() raises:

    var example_solution = 186276
    var parsed_input = parse_list_of_integers(EXAMPLE_INPUT)
    var solution =  solve(parsed_input)

    assert_equal(solution, example_solution)

def test_part_two() raises:
    var example_solution = 193050
    var parsed_input = parse_list_of_integers(EXAMPLE_INPUT)
    var solution = solve_part_two(parsed_input)

    assert_equal(solution, example_solution)

def main() raises:
    TestSuite.discover_tests[__functions_in_module()]().run()