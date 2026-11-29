MODULE c06ex03;

IMPORT In, Out;

VAR
  a, b: INTEGER;
  pausa: CHAR;

PROCEDURE Troca;
VAR
  x: INTEGER;
BEGIN
  x := a;
  a := b;
  b := x;
END Troca;

BEGIN
  Out.String("Entre um valor para a variavel <A>: ");
  In.Int(a);

  Out.String("Entre um valor para a variavel <B>: ");
  In.Int(b);

  Troca;

  Out.Ln;
  Out.String("Variavel <A> com valor ");
  Out.Int(a, 0); 
  
  Out.Ln;
  Out.String("Variavel <B> com valor ");
  Out.Int(b, 0); 
  Out.Ln;

  Out.Ln;
  Out.String("Tecle <Enter> para encerrar... ");
  In.Char(pausa)
END c06ex03.
