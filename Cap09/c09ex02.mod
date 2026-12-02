MODULE c09ex02;

IMPORT Out, In, Files;

VAR
  arq: Files.File;
  i, tamArq: INTEGER;
  mensagem: ARRAY 256 OF CHAR;
  pausa, caractere: CHAR;

BEGIN
  arq := Files.Open("EXEMPLO1.TXT", "a");

  IF (arq = NIL) THEN
    Out.String("Arquivo 'EXEMPLO1.TXT' nao pode ser aberto.");
    Out.Ln;
  ELSE
    Files.Seek(arq, 0, Files.SeekEnd);
    tamArq := Files.Tell(arq);

    Out.String("Informe uma mensagem:");
    Out.Ln;
    Out.String("--> ");

    i := 0;
    REPEAT
      In.Char(caractere);
      IF (caractere # 0DX) & (caractere # 0AX) THEN
        IF (i < (LEN(mensagem) - 1)) THEN
          mensagem[i] := caractere;
          INC(i);
        END;
      END;
    UNTIL (caractere = 0DX) OR (caractere = 0AX);
    mensagem[i] := 0X;

    IF (tamArq > 0) THEN
      Files.WriteLn(arq);
    END;

    i := 0;
    WHILE (mensagem[i] # 0X) DO
      Files.WriteChar(arq, mensagem[i]);
      INC(i);
    END;

    Files.Close(arq);
  END;

  Out.Ln();
  Out.String("Tecle <Enter> para encerrar... ");
  In.Char(pausa)
END c09ex02.
