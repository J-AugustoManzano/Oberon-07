MODULE c09ex01;

IMPORT Out, In, Files;

VAR
  arq: Files.File;
  pausa: CHAR;

BEGIN
  arq := Files.Open("EXEMPLO1.TXT", "w");

  IF (arq = NIL) THEN
    Out.String("Erro ao criar o arquivo.");
    Out.Ln;
  ELSE
    Out.String("Arquivo criado com sucesso.");
    Out.Ln;
    Files.Close(arq);
  END;

  Out.Ln();
  Out.String("Tecle <Enter> para finalizar... ");
  In.Char(pausa)
END c09ex01.
