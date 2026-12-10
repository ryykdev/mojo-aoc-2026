
from helpers import parse_list_of_integers, read_file
from std.os import abort

comptime INFINITE_PATH = "roygbv"

def main():
    var day = 2
    print(t"Advent of Code Challenge - Day {day}\nSolution:")
    try:
        var robot = read_file(day) 
        print(solve(robot, INFINITE_PATH))
    except err:
        abort(String(err))

    # print(t"Advent of Code Challenge - Day {day}\nPart 2 Solution:")
    # try:
    #     var file = read_file(day) 
    #     var list = parse_list_of_integers(file)
    #     print(solve_part_two("a", "b"))
    # except err:
    #     abort(String(err))

def solve(robot: String, path: String) -> Int:
    """Take the robot's instructions and count it's progression on the infinite path.
    """
    var steps = 0
    var index = 1 # start after first "r" char
    var path_len = path.count_codepoints() 
    for r in robot:

        while True:
            var p = path[codepoint=index]
            steps += 1
            index = 0 if index >= path_len else index+1 
            if index == path_len:
                index = 0
            if r == p:
                break  
                 
    return steps 

# def solve_part_two(robot: String, path: String) -> Int:
#     """
#     """

#     return 0 