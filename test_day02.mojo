
from std.testing import assert_equal, assert_false, assert_raises, assert_true, TestSuite
from day02 import solve
from helpers import parse_list_of_integers

comptime EXAMPLE_INPUT = "roygbv"

def test_part_one() raises:

    var example_solution = 16
    var solution = solve("obbvb", EXAMPLE_INPUT)
    assert_equal(solution, example_solution)

    example_solution = 11 
    solution = solve("roygbv", EXAMPLE_INPUT)
    assert_equal(solution, example_solution)

    example_solution = 30 
    solution = solve("vbgyor", EXAMPLE_INPUT)
    assert_equal(solution, example_solution)
    
    example_solution = 35 
    solution = solve("vvvvvv", EXAMPLE_INPUT)
    assert_equal(solution, example_solution)

# def test_part_two() raises:
#     var example_solution = 193050
#     var parsed_input = parse_list_of_integers(EXAMPLE_INPUT)
#     var solution = solve_part_two(parsed_input)

#     assert_equal(solution, example_solution)

def main() raises:
    TestSuite.discover_tests[__functions_in_module()]().run()
