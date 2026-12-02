MODULE c09ex10;

IMPORT Out, In, Files;

VAR
  arq: Files.File;
  mensagem: ARRAY 256 OF CHAR;
  i, tamMsg: INTEGER;
  pausa, caractere: CHAR;

BEGIN
  arq := Files.Open("EXEMPLO4.BIN", "rb");

  IF (arq # NIL) THEN
    WHILE (~Files.Eof(arq)) DO
      Files.Read(arq, tamMsg);

      FOR i := 0 TO tamMsg - 1 DO
        Files.ReadChar(arq, caractere);
        IF (i < (LEN(mensagem) - 1)) THEN
          mensagem[i] := caractere;
        END;
      END;

      IF (tamMsg < LEN(mensagem)) THEN
        mensagem[tamMsg] := 0X;
      ELSE
        mensagem[LEN(mensagem) - 1] := 0X;
      END;

      Out.String("Mensagem: "); Out.String(mensagem); Out.Ln;
    END;

    Files.Close(arq);
  ELSE
    Out.String("Arquivo 'EXEMPLO4.BIN' nao encontrado."); Out.Ln;
  END;

  Out.Ln();
  Out.String("Tecle <Enter> para encerrar... ");
  In.Char(pausa)
END c09ex10.
