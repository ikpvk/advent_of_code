# Advent of Code 2026 — Progress

## Day 1 ✅

**Files:** `day_1.rb`, `day_1_input.txt`

| Part | Task | Answer |
|------|------|--------|
| 1 | Multiply the 3 **most** common IDs | `50516100` |
| 2 | Multiply the 3 **least** common IDs | `65444400` |

**Approach:** read lines → count each ID → sort by count → take last 3 (part 1) or first 3 (part 2) → convert IDs to integers → multiply.

### Ruby learned

- `File.readlines("file.txt", chomp: true)`: read a file into an array of strings, one per line
- Method names are case-sensitive and lowercase (`readlines`, not `readLines`)
- Variables: `name = value`
- `p` for debugging (shows quotes and brackets), `puts` for clean output
- String interpolation: `"Result: #{value}"` (double quotes only)
- `array.tally`: count occurrences into a hash (`{"a" => 2, "b" => 1}`)
- Hashes: key → value pairs, `hash["key"]`
- Blocks: `{ |a, b| ... }` (code handed to a method, run on each item)
- `sort_by { |key, value| value }`: sort (smallest first), returns an array of pairs
- `array.first(n)` / `array.last(n)`
- `map { ... }`: build a new array from what the block returns
- `"185".to_i`: string to integer
- `reduce { |running, n| running * n }`: combine items (also `reduce(:*)`)
- Chaining methods: `sort_inputs.first(3).map { ... }`

### Mistakes to remember

- Calling `reduce` with `*` on `[id, count]` pairs gives `TypeError: no implicit conversion of Array into Integer`. Use `map` to turn them into numbers first.

### Not done

- Didn't run the puzzle's example input through the script (expected `186276` for part 1, `193050` for part 2).
