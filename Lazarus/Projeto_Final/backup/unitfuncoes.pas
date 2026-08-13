unit unitFuncoes;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, sqldb, ZDataSet;

Procedure exibirClientes(Query:TzQuery);

Procedure incluirCliente(Query:TzQuery; Nome:String;Endereco:String;Cidade:String;UF:String;DOCUMENTO:String);

Procedure alterarCliente(Query:TzQuery; Nome:String;Endereco:String;Cidade:String;UF:String;DOCUMENTO:String;ID:Integer);

Procedure excluirCliente(Query:TzQuery; ID:Integer);

function ValidarNome(const Valor: String): Boolean;

function ValidarDocumento(const Valor: String): Boolean;

implementation

Procedure exibirClientes(Query:TzQuery);
begin
  Query.Close;
  Query.SQL.Clear;
  Query.SQL.Add(' SELECT * FROM CLIENTE ORDER BY ID');
  Query.ExecSQL;
  Query.Open;
end;

Procedure incluirCliente(Query:TzQuery; Nome:String;Endereco:String;Cidade:String;UF:String;DOCUMENTO:String);
begin
Query.Close;
Query.SQL.Clear;
Query.SQL.Add(' INSERT INTO CLIENTE(ID,NOME,ENDERECO,CIDADE,ESTADO,DOCUMENTO)');
Query.SQL.Add(' VALUES (gen_id(id_cliente,1),:NOME,:ENDERECO,:CIDADE,:ESTADO,:DOCUMENTO)');

Query.Params[0].AsString:= Nome;
Query.Params[1].AsString:= Endereco;
Query.Params[2].AsString:= Cidade;
Query.Params[3].AsString:= UF;
Query.Params[4].AsString:= DOCUMENTO;

Query.ExecSQL;
end;

Procedure alterarCliente(Query:TzQuery; Nome:String;Endereco:String;Cidade:String;UF:String;DOCUMENTO:String; ID:Integer);
begin
  Query.Close;
  Query.SQL.Clear;
  Query.SQL.Add(' UPDATE CLIENTE SET NOME=:NOME,ENDERECO=:ENDERECO,CIDADE=:CIDADE,ESTADO=:ESTADO, DOCUMENTO=:DOCUMENTO WHERE ID=:ID');

  Query.Params[0].AsString:= Nome;
  Query.Params[1].AsString:= Endereco;
  Query.Params[2].AsString:= Cidade;
  Query.Params[3].AsString:= UF;
  Query.Params[4].AsString:= DOCUMENTO;
  Query.Params[5].AsInteger:= ID;

  Query.ExecSQL;
end;

Procedure excluirCliente(Query:TzQuery; ID:Integer);
begin
  Query.Close;
  Query.SQL.Clear;
  Query.SQL.Add(' DELETE FROM CLIENTE WHERE ID ID=:ID');

  Query.Params[0].AsInteger:= ID;

  Query.ExecSQL;
end;

// validações cadastro

function ValidarNome(const Valor: String): Boolean; // nome
begin
  Result := Length(Trim(Valor)) >= 3;
end;

function ValidarDocumento(const Valor: String): Boolean; // documento
var
  Aux: Integer;
  Limpo: String;
begin
  Limpo := Trim(Valor);
  if (Length(Limpo) <> 11) and (Length(Limpo) <> 13) then
    Exit(False);
  Result := TryStrToInt(Limpo, Aux);
end;

function ValidarCidade(const Valor: String): Boolean;
begin
end;





end.

