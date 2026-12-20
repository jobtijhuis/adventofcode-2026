from std.collections import Counter
from std.math import iota

def part1(data_in: List[Int]) -> Int32:

    var counter = Counter[Int](data_in)

    var v = SIMD[.int32, 4](1)
    for (i, x) in enumerate(counter.most_common(3)):
        v[i] = Int32(x._value)

    return v.reduce_mul()


def part2(data_in: List[Int]) -> Int32:

    var counter = Counter[Int](data_in)

    var lowest_four = SIMD[.int32, 4](Int32.max)
    var lowest_four_id = SIMD[.int32, 4](1)

    for item in counter.items():
        var value = Int32(item.value)
        var highest = lowest_four.reduce_max()

        if value < highest:
            var idx = lowest_four.eq(highest).select(iota[.int32, 4](), SIMD[.int32, 4](4)).reduce_min()
            lowest_four[Int(idx)] = value
            lowest_four_id[Int(idx)] = Int32(item.key)

    # We only care about the three lowest values
    var highest = lowest_four.reduce_max()
    var idx = lowest_four.eq(highest).select(iota[.int32, 4](), SIMD[.int32, 4](4)).reduce_min()
    lowest_four_id[Int(idx)] = 1

    return lowest_four_id.reduce_mul()



def read_input(path: String) raises -> List[Int]:
    var numbers = List[Int]()
    with open(path, "r") as f:
        for line in f.read().splitlines():
            if line:
                numbers.append(Int(line))
    return numbers^


def main() raises:

    var example_input: List = [57,57,55,57,76,78,57,45,43,78,43,76,43,78,57,45,57,76,43,43,76]

    var input = read_input("day01/input.txt")

    print(part1(input))

    print(part2(input))



