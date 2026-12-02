MODULE c09ex11;

IMPORT Out, In, Files;

CONST
  ComprimentoNome = 64;

TYPE
  Pessoa = RECORD
    nome: ARRAY ComprimentoNome OF CHAR;
    idade: INTEGER
  END;

VAR
  arq: Files.File;
  regPessoa: Pessoa;
  i, tamNome: INTEGER;
  resp, pausa, caracter: CHAR;

BEGIN
  arq := Files.Open("EXEMPLO5.BIN", "ab");

  IF (arq # NIL) THEN
    Out.String("CADASTRO DE REGISTRO DE DADOS PESSOAIS"); Out.Ln;

    REPEAT
      Out.Ln;
      Out.String("Entre nome ....: ");
      i := 0;
      REPEAT
        In.Char(caracter);
        IF (caracter # 0DX) & (caracter # 0AX) THEN
          IF (i < (LEN(regPessoa.nome) - 1)) THEN
            regPessoa.nome[i] := caracter;
            INC(i);
          END;
        END;
      UNTIL (caracter = 0DX) OR (caracter = 0AX);
      regPessoa.nome[i] := 0X;
      tamNome := i;

      Out.String("Entre idade ...: ");
      In.Int(regPessoa.idade);

      Files.Write(arq, tamNome);
      i := 0;
      WHILE (regPessoa.nome[i] # 0X) DO
        Files.WriteChar(arq, regPessoa.nome[i]);
        INC(i);
      END;
      Files.Write(arq, regPessoa.idade);

      Out.Ln;
      Out.String("Deseja continuar? [S] Sim ");
      Out.String("[qualquer letra] Nao --> ");
      In.Char(resp);
      REPEAT In.Char(caracter) UNTIL (caracter = 0AX);

    UNTIL (resp # 'S') & (resp # 's');

    Files.Close(arq);
  ELSE
    Out.String("Arquivo 'EXEMPLO5.BIN' nao pode ser aberto."); 
    Out.Ln;
  END;

  Out.Ln();
  Out.String("Tecle <Enter> para encerrar... ");
  In.Char(pausa)
END c09ex11.
