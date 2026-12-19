unit ufrmEmployeeVerbals;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxDBLookupComboBox, cxCalendar,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, Vcl.ExtCtrls,
  Vcl.ComCtrls, Vcl.ToolWin, System.Actions, Vcl.ActnList, Datasnap.DBClient,
  Datasnap.Provider, cxContainer, cxTextEdit, cxDBEdit, Vcl.StdCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmEmployeeVerbals = class(TForm)
    dsEmpVerbals: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    edtFullName: TcxDBTextEdit;
    Label1: TLabel;
    dsEmployee: TDataSource;
    tvVerbals: TcxGridDBTableView;
    lvVerbals: TcxGridLevel;
    grdVerbals: TcxGrid;
    tvVerbalsID: TcxGridDBColumn;
    tvVerbalsEmployeeID: TcxGridDBColumn;
    tvVerbalsFullName: TcxGridDBColumn;
    tvVerbalsReason: TcxGridDBColumn;
    tvVerbalsIssuedBy: TcxGridDBColumn;
    tvVerbalsIssuedByFullName: TcxGridDBColumn;
    tvVerbalsIssuedDate: TcxGridDBColumn;
    tvVerbalsLoggedBy: TcxGridDBColumn;
    tvVerbalsLoggedDate: TcxGridDBColumn;
    qryEmpVerbals: TFDQuery;
    qryEmployee: TFDQuery;
    tvVerbalsExpireDate: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvVerbalsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
    FEmployeeID: integer;
    FUserID: String;
    procedure GetData;
  public
    { Public declarations }
    property EmployeeID: integer read FEmployeeID write FEmployeeID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmEmployeeVerbals: TfrmEmployeeVerbals;

implementation

{$R *.dfm}

uses udmManagerEmployees;

{ TfrmEmployeePoints }

procedure TfrmEmployeeVerbals.FormShow(Sender: TObject);
begin
  GetData;
end;

procedure TfrmEmployeeVerbals.GetData;
begin
  qryEmployee.Close;
  qryEmployee.ParamByName('EmployeeID').Value := FEmployeeID;
  qryEmployee.Open;

  qryEmpVerbals.Close;
  qryEmpVerbals.ParamByName('EmployeeID').Value := FEmployeeID;
  qryEmpVerbals.Open;
end;

procedure TfrmEmployeeVerbals.tvVerbalsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
