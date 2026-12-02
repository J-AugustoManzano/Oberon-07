MODULE c09ex03;

IMPORT Out, In, Files;

VAR
  arq: Files.File;
  caractere: CHAR;
  pausa: CHAR;

BEGIN
  arq := Files.Open("EXEMPLO1.TXT", "r");

  IF (arq = NIL) THEN
    Out.String("Arquivo 'EXEMPLO1.TXT' nao encontrado.");
    Out.Ln;
  ELSE
    WHILE (~Files.Eof(arq)) DO
      Files.ReadChar(arq, caractere);
      Out.Char(caractere);
    END;
    Out.Ln();

    Files.Close(arq);
  END;

  Out.Ln();
  Out.String("Tecle <Enter> para encerrar... ");
  In.Char(pausa)
END c09ex03.
