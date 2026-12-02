MODULE c09ex08;

IMPORT Out, In, Files, SYSTEM;

VAR
  arq: Files.File;
  valor: REAL;
  pos, tamArq, tamReg, nrRegs: INTEGER;
  resp, pausa: CHAR;

BEGIN
  arq := Files.Open("EXEMPLO3.BIN", "r+b");

  IF (arq # NIL) THEN
    Files.Seek(arq, 0, Files.SeekEnd);
    tamArq := Files.Tell(arq);
    tamReg := SYSTEM.SIZE(REAL);
    nrRegs := tamArq DIV tamReg;

    Out.String("PESQUISA DIRETA E ESCRITA DE VALORES"); Out.Ln;
    Out.Ln;

    IF (nrRegs = 0) THEN
      Out.String("O arquivo esta vazio."); Out.Ln;
    ELSE
      Out.String("O arquivo possui "); Out.Int(nrRegs, 0);
      IF (nrRegs = 1) THEN
        Out.String(" registro."); Out.Ln;
      ELSE
        Out.String(" registros."); Out.Ln;
      END;
    END;

    REPEAT
      Out.Ln;
      Out.String("Entre a posicao a ser pesquisada: ");
      In.Int(pos);

      Out.Ln;
      IF (pos >= 1) & (pos <= nrRegs) THEN
        Files.Seek(arq, (pos - 1) * tamReg, Files.SeekSet);
        Files.Read(arq, valor);
        Out.String("Valor "); Out.Fixed(valor, 0, 2);
        Out.String(" na posicao "); Out.Int(pos, 0);
        Out.Ln;

        Out.Ln;
        Out.String("Entre o novo valor: ");
        In.Real(valor);

        Out.Ln;
        Files.Seek(arq, (pos - 1) * tamReg, Files.SeekSet);
        Files.Write(arq, valor);
        Out.String("Valor "); Out.Fixed(valor, 0, 2);
        Out.String(" gravado na posicao "); Out.Int(pos, 0);
        Out.Ln;
      ELSE
        Out.String("Posicao informada - invalida.");
        Out.Ln;
      END;

      Out.Ln;
      Out.String("Deseja continuar? "); Out.Ln;
      Out.String("[S] Sim ");
      Out.String("[qualquer letra] Nao ");
      Out.String("--> ");
      In.Char(resp);

    UNTIL (resp # 'S') & (resp # 's');
    REPEAT In.Char(resp) UNTIL (resp = 0AX);

    Files.Close(arq);
  ELSE
    Out.String("Arquivo 'EXEMPLO3.BIN' nao encontrado."); Out.Ln;
  END;

  Out.Ln();
  Out.String("Tecle <Enter> para encerrar... ");
  In.Char(pausa)
END c09ex08.
