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
    Separator1: TToolButton;
    btnNew: TToolButton;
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
    procedure btnNewClick(Sender: TObject);
    procedure tvVerbalsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvVerbalsDblClick(Sender: TObject);
  private
    { Private declarations }
    FEmployeeID: integer;
    FUserID: String;
    procedure SetEmployeeID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure GetData;
  public
    { Public declarations }
    property EmployeeID: integer read FEmployeeID write SetEmployeeID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmEmployeeVerbals: TfrmEmployeeVerbals;

implementation

{$R *.dfm}

uses udmEmployees, ufrmEmployeeVerbalsDEF;

{ TfrmEmployeePoints }

procedure TfrmEmployeeVerbals.btnNewClick(Sender: TObject);
var
  frmEmployeeVerbalsDEF: TfrmEmployeeVerbalsDEF;
begin
  Screen.Cursor := crHourGlass;
  frmEmployeeVerbalsDEF := TfrmEmployeeVerbalsDEF.Create(self);
  try
    frmEmployeeVerbalsDEF.ID := 0;
    frmEmployeeVerbalsDEF.EmployeeID := FEmployeeID;
    frmEmployeeVerbalsDEF.UserID := FUserID;
    frmEmployeeVerbalsDEF.ShowModal;
  finally
    frmEmployeeVerbalsDEF.Release;
    GetData;
  end;
  Screen.Cursor := crDefault;
end;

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

procedure TfrmEmployeeVerbals.SetEmployeeID(const Value: integer);
begin
  FEmployeeID := Value;
end;

procedure TfrmEmployeeVerbals.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmEmployeeVerbals.tvVerbalsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID, sEmployeeID: String;
  frmEmployeeVerbalsDEF: TfrmEmployeeVerbalsDEF;
begin
  Screen.Cursor := crHourGlass;
  iRecordID := tvVerbals.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvVerbals.DataController.GetValue(iRecordID, tvVerbalsID.Index));
  sEmployeeID := VarToStr(tvVerbals.DataController.GetValue(iRecordID, tvVerbalsEmployeeID.Index));

  frmEmployeeVerbalsDEF := TfrmEmployeeVerbalsDEF.Create(self);
  try
    frmEmployeeVerbalsDEF.EmployeeID := StrToIntDef(sEmployeeID,0);
    frmEmployeeVerbalsDEF.ID := StrToIntDef(sID,0);
    frmEmployeeVerbalsDEF.UserID := FUserID;
    frmEmployeeVerbalsDEF.ShowModal;
  finally
    frmEmployeeVerbalsDEF.Release;
  end;
  GetData;
  Screen.Cursor := crDefault;
end;

procedure TfrmEmployeeVerbals.tvVerbalsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
