
def parse_list_of_integers(input: String) raises -> List[Int]:
    var lines = List[Int]()
    for line in input.splitlines():
        lines.append(Int(line))
    return lines^ # return owned list

def read_file(day: Int) raises -> String: 
    var path = String(t"data/day0{day}.txt") if day < 10 else String(t"data/day{day}.txt")
    with open(path, "r") as f:
        return f.read()