unit unitDataModule;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, DB, ZConnection, ZDataset;

type

  { TDM }

  TDM = class(TDataModule)
    dsAux: TDataSource;
    dsClientes: TDataSource;
    ZConnection1: TZConnection;
    zQryClientes: TZQuery;
    zQryAux: TZQuery;
  private

  public

  end;

var
  DM: TDM;

implementation

{$R *.lfm}

end.

