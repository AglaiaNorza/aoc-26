import Batteries.Data.List.Basic

def top3 : List Nat → List Nat :=
  (·.filterMap List.head?) ∘ (·.take 3) ∘ (·.mergeSort (·.length >= ·.length)) ∘ (·.splitBy (· == ·)) ∘ (·.mergeSort)

#eval show IO Unit from do
  let input ← IO.FS.readFile "day01/input.txt"
  let nums := (input.split Char.isWhitespace).toList.filterMap (fun s => s.copy.toNat?)
  let res := top3 nums
  IO.println s!"numbers: {res}"
  let sol := res.foldl (· * ·) 1
  IO.println s!"solution: {sol}"
