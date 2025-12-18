import std/strutils, std/strformat, std/typeinfo
import parseutils


proc rem(n: int, M: int): int = ((n mod M) + M) mod M
proc readPassword(): int =
  var
    position = 50
    count = 0
    file: File
  if open(file, "input", fmRead):
    while not endOfFile(file):
      var line = readLine(file)
      # Read data here, e.g., a character or a line
      var
        num = parseInt(line[1..len(line)-1])
        sign = (if line[0] == 'L': -1 else: 1)
        moves = position + sign * (num mod 100)
        move= rem(moves,100)
        multiples = num div 100
      count += multiples
      echo count
      echo &"{line} to point at {move}"
      if (moves > 99 or moves < 0) and position != 0:
        count += 1
      elif move == 0:
        count += 1
      position = rem(moves,100)
    close(file)
    return count
  else:
    echo "Cannot open file"
    return 0
let total = readPassword()
echo total
