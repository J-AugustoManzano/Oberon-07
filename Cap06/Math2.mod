MODULE Math2;

CONST
  PI* = 3.1415926535;
  E*  = 2.7182818284;

(* Converte REAL para INTEGER (truncamento) *)
PROCEDURE int*(x: REAL): INTEGER;
VAR
  resp: INTEGER;
BEGIN
  IF (x >= 0.0) THEN
    resp := FLOOR(x)
  ELSE
    resp := -FLOOR(-x)
  END;
  RETURN resp
END int;

(* Função para valor absoluto *)
PROCEDURE abs*(x: INTEGER): INTEGER;
VAR
  resp: INTEGER;
BEGIN
  IF (x < 0) THEN
    resp := -x
  ELSE
    resp := x
  END;
  RETURN resp
END abs;

(* Arredondamento para cima *)
PROCEDURE ceil*(x: REAL): INTEGER;
VAR
  resp: INTEGER;
BEGIN
  resp := FLOOR(x);
  IF (x > FLT(resp)) THEN
    resp := resp + 1
  END;
  RETURN resp
END ceil;

(* Arredondamento para baixo *)
PROCEDURE floor*(x: REAL): INTEGER;
BEGIN
  RETURN FLOOR(x)
END floor;

(* Fibonacci com recursão de cauda *)
PROCEDURE FibonacciBase(n, x, y: INTEGER): INTEGER;
VAR
  resp: INTEGER;
BEGIN
  IF (n = 0) THEN
    resp := x
  ELSIF (n = 1) THEN
    resp := y
  ELSE
    resp := FibonacciBase(n - 1, y, x + y)
  END;
  RETURN resp
END FibonacciBase;

PROCEDURE fibonacci*(n: INTEGER): INTEGER;
BEGIN
  RETURN FibonacciBase(n, 0, 1)
END fibonacci;

(* Fatorial com recursão de cauda *)
PROCEDURE FactorialBase(n, acc: INTEGER): INTEGER;
VAR
  resp: INTEGER;
BEGIN
  IF (n = 0) THEN
    resp := acc
  ELSE
    resp := FactorialBase(n - 1, n * acc)
  END;
  RETURN resp
END FactorialBase;

PROCEDURE factorial*(n: INTEGER): INTEGER;
BEGIN
  RETURN FactorialBase(n, 1)
END factorial;

(* Soma acumulada de 1 até n com recursão de cauda *)
PROCEDURE SummaryBase(n, acc: INTEGER): INTEGER;
VAR
  resp: INTEGER;
BEGIN
  IF (n = 0) THEN
    resp := acc
  ELSE
    resp := SummaryBase(n - 1, acc + n)
  END;
  RETURN resp
END SummaryBase;

PROCEDURE summary*(n: INTEGER): INTEGER;
BEGIN
  RETURN SummaryBase(n, 0)
END summary;

END Math2.
