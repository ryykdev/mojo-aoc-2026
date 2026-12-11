
from std.testing import assert_equal, assert_false, assert_raises, assert_true, TestSuite
from day02 import solve, solve_part_two, into_longest_path, steps_to_next
from helpers import parse_list_of_integers

comptime INFINITE_PATH = "roygbv"

def test_part_one() raises:

    var example_solution = 16
    var solution = solve("obbvb")
    assert_equal(solution, example_solution)

    example_solution = 11 
    solution = solve("roygbv")
    assert_equal(solution, example_solution)

    example_solution = 30 
    solution = solve("vbgyor")
    assert_equal(solution, example_solution)
    
    example_solution = 35 
    solution = solve("vvvvvv")
    assert_equal(solution, example_solution)

def test_part_two() raises:
    var example_instructions = "rybryb"
    var example_solution = 32
    var solution = solve_part_two(example_instructions)

    assert_equal(solution, example_solution)

def test_into_longest_path() raises: 
    var example_path = "rybryb"
    var should_path = "rrbbyy"
    var is_path = into_longest_path(example_path)

    assert_equal(is_path, should_path)


def test_steps_to_next() raises:
    var index = 0
    var char = "r"
    var steps_should = 6
    var steps_is = steps_to_next(index, char)
    print(t"steps_is = {steps_is}")

    assert_equal(steps_is, steps_should)

def test_steps_to_next_raises_when_index_bigger_6() raises:
    with assert_raises():
        _ = steps_to_next(7, "r")
    

def main() raises:
    TestSuite.discover_tests[__functions_in_module()]().run()
