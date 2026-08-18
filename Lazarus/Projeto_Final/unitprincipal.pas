unit unitPrincipal;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, DB, Forms, Controls, Graphics, Dialogs, ExtCtrls, Buttons,
  Menus, ZDataset, LR_Class, LR_DBSet, unitClientes, unitDataModule,
  unitFuncoes;

type

  { TFormPrincipal }

  TFormPrincipal = class(TForm)
    bitRelatorio: TBitBtn;
    bitCliente: TBitBtn;
    dsRelatorio: TDataSource;
    frDBDataSet1: TfrDBDataSet;
    frReport1: TfrReport;
    MainMenu1: TMainMenu;
    miCadastros: TMenuItem;
    miRelatorios: TMenuItem;
    miCadastroClientes: TMenuItem;
    miRelatorioClientes: TMenuItem;
    pnlTopo: TPanel;
    zQryRelatorio: TZQuery;
    procedure bitClienteClick(Sender: TObject);
    procedure bitRelatorioClick(Sender: TObject);
    procedure miCadastroClientesClick(Sender: TObject);
    procedure miRelatorioClientesClick(Sender: TObject);
  private

  public

  end;

var
  FormPrincipal: TFormPrincipal;

implementation

{$R *.lfm}

{ TFormPrincipal }

procedure TFormPrincipal.bitClienteClick(Sender: TObject);
begin
  try
    Application.CreateForm(TFormClientes, FormClientes);
    FormClientes.ShowModal;
  finally
    FormClientes.Free;
  end;
end;

procedure TFormPrincipal.bitRelatorioClick(Sender: TObject);
begin
  try
    exibirClientes(zQryRelatorio);
    zQryRelatorio.Open;
    frReport1.LoadFromFile('RelatorioClientes.lrf');
    frReport1.ShowReport;
    zQryRelatorio.Close;
  except
    ShowMessage('Erro ao gerar o relatório de clientes!');
    Exit;
  end;
end;

procedure TFormPrincipal.miCadastroClientesClick(Sender: TObject);
begin
  try
    Application.CreateForm(TFormClientes, FormClientes);
    FormClientes.ShowModal;
  finally
    FormClientes.Free;
  end;
end;

procedure TFormPrincipal.miRelatorioClientesClick(Sender: TObject);
begin
  try
    exibirClientes(zQryRelatorio);
    zQryRelatorio.Open;
    frReport1.LoadFromFile('RelatorioClientes.lrf');
    frReport1.ShowReport;
    zQryRelatorio.Close;
  except
    ShowMessage('Erro ao gerar o relatório de clientes!');
    Exit;
  end;
end;

end.

