function Median3(a: int, b: int, c: int): (m: int)
  // m is one of the inputs, and lies between the other two
  ensures m == a || m == b || m == c
  ensures (m == a ==> (b <= a <= c) || (c <= a <= b))
  ensures (m == b ==> (a <= b <= c) || (c <= b <= a))
  ensures (m == c ==> (a <= c <= b) || (b <= c <= a))
{
  if (b <= a <= c) || (c <= a <= b) then a
  else if (a <= b <= c) || (c <= b <= a) then b
  else c
}


method Main(args: seq<string>)
{
  var realArgs := args;
  if |realArgs| > 0 && realArgs[0] == "dotnet" {
    realArgs := realArgs[1..];
  }

  if |realArgs| < 3 {
    print "Usage: ex1.4_solution <x> <y> <z>\n";
    return;
  }

  var x := ParseInt(realArgs[0]);
  var y := ParseInt(realArgs[1]);
  var z := ParseInt(realArgs[2]);
  var med := Median3(x, y, z);
  print med, "\n";
}


method ParseInt(s: string) returns (n: int)
{
  var i := 0;
  var sign := 1;
  n := 0;

  if |s| == 0 {
    return;
  }

  if s[0] == '-' {
    sign := -1;
    i := 1;
  } else if s[0] == '+' {
    i := 1;
  }

  while i < |s|
  {
    var c := s[i] as int;
    var d := c - ('0' as int);

    if d < 0 || d > 9 {
      n := 0;
      return;
    }

    n := n * 10 + d;
    i := i + 1;
  }

  n := sign * n;
}
