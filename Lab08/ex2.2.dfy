function Fact(n: nat): nat
  decreases n
  ensures Fact(n) >= 1
  ensures Fact(n) >= n
{
  if n == 0 then
    1
  else
    n * Fact(n - 1)
}
