import Batteries.Data.List.Basic

def top3 (cmp : Nat → Nat → Bool) : List Nat → List Nat :=
  (·.filterMap List.head?) ∘ (·.take 3) ∘ (·.mergeSort (cmp ·.length ·.length)) ∘ (·.splitBy (· == ·)) ∘ (·.mergeSort)

#eval show IO Unit from do
  let input ← IO.FS.readFile "day01/input.txt"
  let nums := (input.split Char.isWhitespace).toList.filterMap (fun s => s.copy.toNat?)
  let most := top3 (· >= ·) nums
  let least := top3 (· <= ·) nums
  IO.println s!"top numbers: {most}"
  IO.println s!"bottom numbers: {least}"
  IO.println s!"most: {most.foldl (· * ·) 1}"
  IO.println s!"least: {least.foldl (· * ·) 1}"
