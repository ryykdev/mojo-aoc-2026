
from helpers import parse_list_of_integers, read_file
from std.os import abort

comptime INFINITE_PATH = "roygbv"

def main() raises:
    var day = 2
    var robot: String
    try:
        robot = read_file(day) 
    except err:
        abort(String(err))

    print(t"Advent of Code Challenge - Day {day}\nSolution:")
    print(solve(robot))
    print(t"Advent of Code Challenge - Day {day}\nPart 2 Solution:")
    print(solve_part_two(robot))

def solve(robot: String) -> Int:
    """Take the robot's instructions and count it's progression on a path.
    """
    var steps = 0
    var index = 1 # start after first "r" char
    var path_len = INFINITE_PATH.count_codepoints() 
    # vbgyor
    for r in robot:
        # roygbv 
        while True:
            var p = INFINITE_PATH[codepoint=index]
            steps += 1
            index = 0 if index >= path_len else index+1 
            if index == path_len:
                index = 0
            if r == p:
                break # break out of the while loop for the next robot instruction

    return steps 

def solve_part_two(mut robot: String) raises -> Int:
    """Rearrange robot instructions as to get the highest step count.
    """
    var new_instructions = into_longest_path(robot)
    var solution = solve(new_instructions)

    return solution 

def into_longest_path(mut robot: String) raises -> String:
    """Sort the chars so the robot takes the longest path.
    
    Note to self: The approach can be optimized greatly, on an other day. 
    """
    var list: List[String] = [] 
    var candidate= ("", 0) 
    var index = 0
    while robot.count_codepoints() > 0:
        # comparing all char's step_lengths
        for ch in robot: # which char has the highest step count
            var steps = steps_to_next(index % 6, ch)
            if steps >= candidate[1]: 
                candidate = (String(ch), steps)

        list.append(candidate[0])
        # roygbv 
        #         5 + 6  
        index = index + candidate[1] % 6 # update current position on path  
        var candidate_pos = robot.find(candidate[0])
        # remove the char from the robot instructions
        var updated_robot = String(robot[codepoint=0:candidate_pos], robot[codepoint=candidate_pos + 1 :],)
        robot = updated_robot
        candidate = ("", 0) # reset for next loop

    var new_instruct: String = ""
    new_instruct.reserve_bytes(len(list))
    for item in list:
        new_instruct += (item)
    
    return new_instruct


def steps_to_next(idx: Int, ch: StringSpan) raises -> Int:
    """Gives the amount of steps from index until char.
    """
    if idx > 6: raise("index cannot be bigger than 6 (the len of the infinite path)")

    # idx = 0 ; ch = "r"

    # roygbvroygbv
    #      ^     
    var path = INFINITE_PATH + INFINITE_PATH

    var steps = 0
    for n in range(1, 7):
        var path_char = path[codepoint=idx+n]
        if ch == path_char: 
            steps = n
            break


    return steps
        
