function SumFromTo(a: int, b: int): int
  requires a <= b
  decreases b - a
  ensures SumFromTo(a, b) == (a + b) * (b - a + 1) / 2
{
  if a == b then
    a
  else
    a + SumFromTo(a + 1, b)
}
