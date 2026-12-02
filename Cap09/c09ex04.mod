MODULE c09ex04;

IMPORT Out, In, Files;

VAR
  arq: Files.File;
  num: ARRAY 5 OF REAL;
  i: INTEGER;
  pausa: CHAR;

BEGIN
  arq := Files.Open("EXEMPLO2.BIN", "wb");

  IF (arq = NIL) THEN
    Out.String("Arquivo 'EXEMPLO2.BIN' nao foi criado. ");
    Out.String("Verifique permissoes de acesso.");
    Out.Ln;
  ELSE
    Out.String("Arquivo 'EXEMPLO2.BIN' criado com sucesso.");
    Out.Ln;

    Out.Ln;
    Out.String("Informe 5 valores reais:"); Out.Ln;
    Out.Ln;
    FOR i := 0 TO 4 DO
      Out.String("Valor "); Out.Int(i + 1, 0);
      Out.String(" --> ");
      In.Real(num[i]);
    END;

    FOR i := 0 TO 4 DO
      Files.Write(arq, num[i]);
    END;

    Files.Close(arq);

    Out.Ln;
    Out.String("Valores gravados no arquivo 'EXEMPLO2.BIN'.");
    Out.Ln;
  END;

  Out.Ln();
  Out.String("Tecle <Enter> para encerrar... ");
  In.Char(pausa)
END c09ex04.
