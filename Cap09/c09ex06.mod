MODULE c09ex06;

IMPORT Out, In, Files;

VAR
  arq: Files.File;
  valor: REAL;
  resp, pausa: CHAR;

BEGIN
  arq := Files.Open("EXEMPLO3.BIN", "ab");

  IF (arq # NIL) THEN
    Out.String("CADASTRO SEQUENCIAL DE VALORES"); Out.Ln;

    REPEAT
      Out.Ln;
      Out.String("Entre um valor: ");
      In.Real(valor);

      Files.Write(arq, valor);

      Out.Ln;
      Out.String("Deseja continuar? "); Out.Ln;
      Out.String("[S] Sim ");
      Out.String("[qualquer letra] Nao ");
      Out.String("--> ");
      In.Char(resp);

    UNTIL (resp # 'S') & (resp # 's');

    Files.Close(arq);
  ELSE
    Out.String("Arquivo 'EXEMPLO3.BIN' nao pode ser aberto. ");
    Out.String("Verifique permissoes."); Out.Ln;
  END;
  REPEAT In.Char(resp) UNTIL (resp = 0AX);

  Out.Ln();
  Out.String("Tecle <Enter> para encerrar... ");
  In.Char(pausa)
END c09ex06.
