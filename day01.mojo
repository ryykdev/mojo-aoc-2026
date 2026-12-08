from helpers import parse_list_of_integers, read_file
from std.os import abort

def main():
    var day = 1
    print(t"Advent of Code Challenge - Day {day}\nSolution:")
    try:
        var file = read_file(day) 
        var list = parse_list_of_integers(file)
        print(solve(list))
    except err:
        abort(String(err))

    print(t"Advent of Code Challenge - Day {day}\nPart 2 Solution:")
    
    try:
        var file = read_file(day) 
        var list = parse_list_of_integers(file)
        print(solve_part_two(list))
    except err:
        abort(String(err))

def solve(input: List[Int]) -> Int:
    """Take the 3 most common IDs and multiply them.
    """
    var dict = Dict[Int, Int]()
    for n in input:
        dict[n] = dict.get(n, 0) +1

    # print(dict)

    var first = (0, 0)
    var second = (0, 0)
    var third = (0, 0)


    for item in dict.items():
        if item.value >= first[1]:
            third = second
            second = first
            first = (item.key, item.value)
        elif item.value >= second[1]:
            third = second
            second = (item.key, item.value)
        elif item.value >= third[1]:
            third = (item.key, item.value)
        # print(first)
        # print(second)
        # print(third)
    
    var multiplication = first[0] * second[0] * third[0]
    
    return multiplication 


def solve_part_two(input: List[Int]) -> Int:
    """Take the 3 least common IDs and multiply them.
    """
    var dict = Dict[Int, Int]()
    for n in input:
        dict[n] = dict.get(n, 0) +1

    # print(dict)

    var first = (Int.MAX, Int.MAX)
    var second = (Int.MAX, Int.MAX)
    var third = (Int.MAX, Int.MAX)

    for item in dict.items():
        if item.value <= first[1]:
            third = second
            second = first
            first = (item.key, item.value)
        elif item.value <= second[1]:
            third = second
            second = (item.key, item.value)
        elif item.value <= third[1]:
            third = (item.key, item.value)
        # print(first)
        # print(second)
        # print(third)
    
    return first[0] * second[0] * third[0]