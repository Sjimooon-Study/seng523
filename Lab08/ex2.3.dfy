function Pow2(k: nat): nat
  decreases k
  ensures Pow2(k) >= 1
  ensures k > 0 ==> Pow2(k) % 2 == 0
{
  if k == 0 then
    1
  else
    2 * Pow2(k - 1)
}
