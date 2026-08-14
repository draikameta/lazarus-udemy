unit unitClientes;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, ComCtrls,
  Buttons, StdCtrls, DBGrids, unitDataModule, unitFuncoes, LCLType;

type

  { TFormClientes }

  TFormClientes = class(TForm)
    bitIncluir: TBitBtn;
    bitAlterar: TBitBtn;
    bitExcluir: TBitBtn;
    bitCancelar: TBitBtn;
    bitGravar: TBitBtn;
    bitSair: TBitBtn;
    cbEstado: TComboBox;
    DBGrid1: TDBGrid;
    edCidade: TEdit;
    edID: TEdit;
    edNome: TEdit;
    edDocumento: TEdit;
    edEndereco: TEdit;
    Image1: TImage;
    Label1: TLabel;
    lbDocumento: TLabel;
    lbID: TLabel;
    lbNome: TLabel;
    lbEndereco: TLabel;
    lbCidade: TLabel;
    lbEstado: TLabel;
    pgcPaginaUm: TPageControl;
    Panel1: TPanel;
    tbsDados: TTabSheet;
    tbsArquivo: TTabSheet;
    procedure bitAlterarClick(Sender: TObject);
    procedure bitCancelarClick(Sender: TObject);
    procedure bitExcluirClick(Sender: TObject);
    procedure bitGravarClick(Sender: TObject);
    procedure bitIncluirClick(Sender: TObject);
    procedure bitSairClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure limpaCampos;
    procedure habilitarCampos(valor:Boolean);
    procedure habilitarBotoes(Sender:TObject);
    procedure desabilitarBotoes(Sender:TObject);
    procedure tbsArquivoShow(Sender: TObject);
    procedure bancosParaInterface;

  private

  public

  end;

var
  FormClientes: TFormClientes;
  situacao: integer; // sit = 1 -> incluir // sit = 2 -> alterar
  valor: boolean;

implementation

{$R *.lfm}

{ TFormClientes }

procedure TFormClientes.bitCancelarClick(Sender: TObject);
begin
  tbsArquivo.TabVisible := true;
  pgcPaginaUm.ActivePage;
  habilitarBotoes(FormClientes);
  habilitarCampos(false);
end;

procedure TFormClientes.bitExcluirClick(Sender: TObject);
var
  id_cliente: integer;
begin
  if Application.MessageBox('Confirma a exclusão?','Exclusão',Mb_YesNo + MB_ICONINFORMATION) = idyes then
     begin
       id_cliente := DM.zQryClientes.FieldByName('ID').AsInteger;

       excluirCliente(DM.zQryAux, id_cliente);
     end;
  exibirClientes(DM.zQryClientes);
  tbsDados.TabVisible:=true;
  tbsArquivo.TabVisible:=true;
  pgcPaginaUm.ActivePage:=(tbsArquivo);

end;

procedure TFormClientes.bitAlterarClick(Sender: TObject);
begin
  situacao := 2;
  bancosParaInterface;
  tbsArquivo.TabVisible := false;
  tbsDados.TabVisible := true;
  pgcPaginaUm.ActivePage := (tbsDados);
  habilitarCampos(true);
  desabilitarBotoes(FormClientes);
end;

procedure TFormClientes.bitGravarClick(Sender: TObject);
var
ValorAux: Int64;
Nome, Cidade, Documento, Endereco, Estado: String;
begin
  if Application.MessageBox('Confirma a inclusão?','Confirmação',Mb_YesNo + MB_ICONINFORMATION) = idyes then
  begin
  Nome := Trim(edNome.Text);
  Documento := Trim(edDocumento.Text);
  Cidade := Trim(edCidade.Text);
  Endereco := Trim(edEndereco.Text);
  Estado := Trim(cbEstado.Text);

// validação nome válido
        if Length(Nome) < 3 then
        begin
          ShowMessage('O nome deve ter pelo menos 3 caracteres!');
          edNome.SetFocus;
          Exit;
        end;
// validação documento
        if (Length(Documento) <> 11) and (Length(Documento) <> 14) then
         begin
           ShowMessage('O documento informado é inválido!');
           edDocumento.SetFocus;
           Exit;
         end;
// validação cidade
        if (Length(Cidade) < 3) then
         begin
           ShowMessage('A cidade informada é inválida!');
           edCidade.setFocus;
           Exit;
         end;
// validação endereço
        if (Length(Endereco) < 8) then
         begin
           ShowMessage('O endereço informado é inválido!');
           edEndereco.setFocus;
           Exit;
         end;
// validação estado
        if (Length(Estado) < 2) then
         begin
           ShowMessage('O estado informado é inválido!');
           cbEstado.setFocus;
           Exit;
         end;
    case situacao of
    1: // incluir
      begin // case 1
      if not TryStrToInt64(Documento, ValorAux) then
         begin
           ShowMessage('O documento deve conter apenas números!');
           edDocumento.SetFocus;
           Exit;
         end;
        incluirCliente(DM.zQryAux,edNome.text,edEndereco.text,edCidade.text,cbEstado.Text,edDocumento.text);
      end;
    2: // alterar
      begin // case 2
      if not TryStrToInt64(Documento, ValorAux) then
         begin
           ShowMessage('O documento deve conter apenas números!');
           edDocumento.SetFocus;
           Exit;
         end;
        alterarCliente(DM.zQryAux,edNome.text,edEndereco.text,edCidade.text,cbEstado.text,edDocumento.text,StrToInt(edID.text));
      end;
    end; // case
  end; // if

  tbsDados.TabVisible:=true;
  tbsArquivo.TabVisible:=true;
  pgcPaginaUm.ActivePage:=(tbsArquivo);
  tbsArquivo.setFocus;
  habilitarBotoes(FormClientes);
  habilitarCampos(false);
  situacao:= -1;
end; // procedure

procedure TFormClientes.bitIncluirClick(Sender: TObject);
begin
  tbsArquivo.TabVisible := false;
  tbsDados.TabVisible := true;
  pgcPaginaUm.ActivePage := (tbsDados);
  situacao := 1;
  limpaCampos;
  habilitarCampos(true);
  desabilitarBotoes(FormClientes);

  edNome.SetFocus;
end;

procedure TFormClientes.bitSairClick(Sender: TObject);
begin
  FormClientes.Close;
end;

procedure TFormClientes.FormActivate(Sender: TObject);
begin
  habilitarBotoes(FormClientes);
  habilitarCampos(false);
end;

procedure TFormClientes.FormCreate(Sender: TObject);
begin
  pgcPaginaUm.ActivePage:=(tbsArquivo);
  valor := false;
end;

procedure TFormClientes.FormShow(Sender: TObject);
begin
  situacao:= -1;
  try
    exibirClientes(DM.zQryClientes);
    ShowMessage(IntToStr(Label1.caption));
  except
    ShowMessage('Erro ao acessar o banco de dados!');
    Exit;
  end;
end;

procedure TFormClientes.limpaCampos;
begin
  edID.Caption:='';
  edNome.Caption:='';
  edEndereco.Caption:='';
  edDocumento.Caption:='';
  edCidade.Caption:='';
  cbEstado.ItemIndex:=-1;

end;

procedure TFormClientes.habilitarCampos(valor:Boolean);
begin

  edNome.Enabled:= valor;
  edEndereco.Enabled:= valor;
  edDocumento.Enabled:= valor;
  edCidade.Enabled:= valor;
  cbEstado.Enabled:= valor;
  edID.Enabled:=true;
  edID.ReadOnly:=true;

end;

procedure TFormClientes.habilitarBotoes(Sender:TObject);
begin

  bitIncluir.Enabled:= true;
  bitAlterar.Enabled:= true;
  bitExcluir.Enabled:= true;
  bitCancelar.Enabled:= false;
  bitGravar.Enabled:= false;
  bitSair.Enabled:= true;

end;

procedure TFormClientes.desabilitarBotoes(Sender:TObject);
begin

  bitIncluir.Enabled:= false;
  bitAlterar.Enabled:= false;
  bitExcluir.Enabled:= false;
  bitCancelar.Enabled:= true;
  bitGravar.Enabled:= true;
  bitSair.Enabled:= false;

end;

procedure TFormClientes.tbsArquivoShow(Sender: TObject);
begin
  try
    exibirClientes(DM.zQryClientes);
  except
    ShowMessage('Erro ao acessar o banco de dados!');
    Exit;
  end;

end;

procedure TFormClientes.bancosParaInterface;
begin
  edID.text := DM.zQryClientes.FieldByName('ID').AsString;
  edNome.text := DM.zQryClientes.FieldByName('NOME').AsString;
  edDocumento.text := DM.zQryClientes.FieldByName('DOCUMENTO').AsString;
  edCidade.text := DM.zQryClientes.FieldByName('CIDADE').AsString;
  edEndereco.text := DM.zQryClientes.FieldByName('ENDERECO').AsString;
  cbEstado.text := DM.zQryClientes.FieldByName('ESTADO').AsString;
end;



end.

