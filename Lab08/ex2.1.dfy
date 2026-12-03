function SumTo(n: nat): nat
  decreases n
  ensures SumTo(n) == n * (n + 1) / 2
{
  if n == 0 then
    0
  else
    n + SumTo(n - 1)
}
