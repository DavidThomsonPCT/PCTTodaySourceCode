unit ufrmEmployeeWarnings;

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
  TfrmEmployeeWarnings = class(TForm)
    dsEmpVerbals: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnNew: TToolButton;
    edtFullName: TcxDBTextEdit;
    Label1: TLabel;
    dsEmployee: TDataSource;
    tvPoints: TcxGridDBTableView;
    lvPoints: TcxGridLevel;
    grdPoints: TcxGrid;
    tvPointsID: TcxGridDBColumn;
    tvPointsEmployeeID: TcxGridDBColumn;
    tvPointsFullName: TcxGridDBColumn;
    tvPointsReason: TcxGridDBColumn;
    tvPointsIssuedBy: TcxGridDBColumn;
    tvPointsIssuedByFullName: TcxGridDBColumn;
    tvPointsIssuedDate: TcxGridDBColumn;
    tvPointsLoggedBy: TcxGridDBColumn;
    tvPointsLoggedDate: TcxGridDBColumn;
    qryEmpVerbals: TFDQuery;
    qryEmployee: TFDQuery;
    tvPointsExpireDate: TcxGridDBColumn;
    tvPointsWarningType: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure tvPointsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPointsDblClick(Sender: TObject);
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
  frmEmployeeWarnings: TfrmEmployeeWarnings;

implementation

{$R *.dfm}

uses udmEmployees, ufrmEmployeeWarningsDEF;

{ TfrmEmployeePoints }

procedure TfrmEmployeeWarnings.btnNewClick(Sender: TObject);
var
  frmEmployeeWarningsDEF: TfrmEmployeeWarningsDEF;
begin
  Screen.Cursor := crHourGlass;
  frmEmployeeWarningsDEF := TfrmEmployeeWarningsDEF.Create(self);
  try
    frmEmployeeWarningsDEF.ID := 0;
    frmEmployeeWarningsDEF.EmployeeID := FEmployeeID;
    frmEmployeeWarningsDEF.UserID := FUserID;
    frmEmployeeWarningsDEF.ShowModal;
  finally
    frmEmployeeWarningsDEF.Release;
    GetData;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmEmployeeWarnings.FormShow(Sender: TObject);
begin
  GetData;
end;

procedure TfrmEmployeeWarnings.GetData;
begin
  qryEmployee.Close;
  qryEmployee.ParamByName('EmployeeID').Value := FEmployeeID;
  qryEmployee.Open;

  qryEmpVerbals.Close;
  qryEmpVerbals.ParamByName('EmployeeID').Value := FEmployeeID;
  qryEmpVerbals.Open;
end;

procedure TfrmEmployeeWarnings.SetEmployeeID(const Value: integer);
begin
  FEmployeeID := Value;
end;

procedure TfrmEmployeeWarnings.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmEmployeeWarnings.tvPointsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID, sEmployeeID: String;
  frmEmployeeWarningsDEF: TfrmEmployeeWarningsDEF;
begin
  Screen.Cursor := crHourGlass;
  iRecordID := tvPoints.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvPoints.DataController.GetValue(iRecordID, tvPointsID.Index));
  sEmployeeID := VarToStr(tvPoints.DataController.GetValue(iRecordID, tvPointsEmployeeID.Index));

  frmEmployeeWarningsDEF := TfrmEmployeeWarningsDEF.Create(self);
  try
    frmEmployeeWarningsDEF.EmployeeID := StrToIntDef(sEmployeeID,0);
    frmEmployeeWarningsDEF.ID := StrToIntDef(sID,0);
    frmEmployeeWarningsDEF.UserID := FUserID;
    frmEmployeeWarningsDEF.ShowModal;
  finally
    frmEmployeeWarningsDEF.Release;
  end;
  GetData;
  Screen.Cursor := crDefault;
end;

procedure TfrmEmployeeWarnings.tvPointsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
