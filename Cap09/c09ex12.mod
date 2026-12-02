MODULE c09ex12;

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
  pausa, caracter: CHAR;

BEGIN
  arq := Files.Open("EXEMPLO5.BIN", "rb");

  IF (arq # NIL) THEN
    Out.String("RELATORIO DE REGISTROS DE DADOS PESSOAIS"); Out.Ln;
    Out.Ln;

    Out.String("Nome");
    Out.String("                                     ");
    Out.String("Idade"); Out.Ln;
    Out.Ln;

    WHILE (~Files.Eof(arq)) DO
      Files.Read(arq, tamNome);

      FOR i := 0 TO tamNome - 1 DO
        Files.ReadChar(arq, caracter);
        IF (i < (LEN(regPessoa.nome) - 1)) THEN
          regPessoa.nome[i] := caracter;
        END;
      END;

      IF (tamNome < LEN(regPessoa.nome)) THEN
        regPessoa.nome[tamNome] := 0X;
      ELSE
        regPessoa.nome[LEN(regPessoa.nome) - 1] := 0X;
      END;

      Files.Read(arq, regPessoa.idade);

      Out.String(regPessoa.nome);
      FOR i := 0 TO (41 - tamNome) - 1 DO
        Out.Char(' ');
      END;
      Out.Int(regPessoa.idade, 5); Out.Ln;
    END;

    Files.Close(arq);
  ELSE
    Out.String("Arquivo 'EXEMPLO5.BIN' nao encontrado."); Out.Ln;
  END;

  Out.Ln();
  Out.String("Tecle <Enter> para encerrar... ");
  In.Char(pausa)
END c09ex12.
