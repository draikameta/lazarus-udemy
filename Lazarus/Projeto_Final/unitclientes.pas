unit unitClientes;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, ExtCtrls, ComCtrls,
  Buttons, StdCtrls, DBGrids, unitDataModule;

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
    procedure bitCancelarClick(Sender: TObject);
    procedure bitSairClick(Sender: TObject);
    procedure FormActivate(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure limpaCampos;
    procedure habilitarCampos(valor:Boolean);
    procedure habilitarBotoes(Sender:TObject);
    procedure desabilitarBotoes(Sender:TObject);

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

end;

procedure TFormClientes.bitSairClick(Sender: TObject);
begin
  FormClientes.Close;
end;

procedure TFormClientes.FormActivate(Sender: TObject);
begin
  habilitarBotoes(FormClientes);
end;

procedure TFormClientes.FormCreate(Sender: TObject);
begin
  pgcPaginaUm.ActivePage:=(tbsArquivo);
  valor := false;
end;

procedure TFormClientes.FormShow(Sender: TObject);
begin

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

end.

