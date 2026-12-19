unit ufrmHREmployeeSearch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.StdCtrls, cxLabel,
  cxCurrencyEdit, cxTextEdit, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxCalendar, PCTPageSetup, PCTPrintPreview, PCTPrint,
  PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, System.Actions,
  Vcl.ActnList, System.StrUtils, dxUIAClasses;

type
  TfrmHREmployeeSearch = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    edtFirstName: TcxTextEdit;
    edtMiddleName: TcxTextEdit;
    edtLastName: TcxTextEdit;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    btnClear: TButton;
    tvSearch: TcxGridDBTableView;
    lvSearch: TcxGridLevel;
    grdSearch: TcxGrid;
    qrySearch: TFDQuery;
    dsSearch: TDataSource;
    tvSearchEmployeeID: TcxGridDBColumn;
    tvSearchFirstName: TcxGridDBColumn;
    tvSearchMiddleName: TcxGridDBColumn;
    tvSearchLastName: TcxGridDBColumn;
    tvSearchBadgeNumber: TcxGridDBColumn;
    tvSearchEmployeeStatus: TcxGridDBColumn;
    tvSearchJobTitle: TcxGridDBColumn;
    tvSearchMainDepartment: TcxGridDBColumn;
    tvSearchManager: TcxGridDBColumn;
    tvSearchHireDate: TcxGridDBColumn;
    tvSearchDepartment: TcxGridDBColumn;
    edtBadgeNumber: TcxTextEdit;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPrintPageSetup: TPCTPageSetup;
    ToolButton4: TToolButton;
    btnNewEmployee: TButton;
    ActionList1: TActionList;
    acNew: TAction;
    procedure edtFirstNamePropertiesChange(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
    procedure tvSearchDblClick(Sender: TObject);
    procedure tvSearchCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvSearchEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure acNewExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure tvSearchEmployeeStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FUserID: string;
    procedure GetMatches(const aFirstName, aMiddleName, aLastName,
      aBadge: String);
    { Private declarations }
  public
    { Public declarations }
    property UserID: string read FUserID write FUserID;
  end;

var
  frmHREmployeeSearch: TfrmHREmployeeSearch;

implementation

{$R *.dfm}

uses udmEmployees, ufrmEmployee;

procedure TfrmHREmployeeSearch.acNewExecute(Sender: TObject);
var
  frmEmployee : TfrmEmployee;
begin
  inherited;
  frmEmployee := TfrmEmployee.Create(Self);
  try
    frmEmployee.EmployeeID := 0;
    frmEmployee.FirstName := edtFirstName.Text;
    frmEmployee.MiddleName := edtMiddleName.Text;
    frmEmployee.LastName := edtLastName.Text;
    frmEmployee.UserID := FUserID;
    frmEmployee.ShowModal;
  finally
    frmEmployee.Release;
    GetMatches(edtFirstName.Text, edtMiddleName.Text, edtLastName.Text, edtBadgeNumber.Text);
  end;
end;

procedure TfrmHREmployeeSearch.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acNew.Enabled := qrySearch.Active and (qrySearch.RecordCount = 0);
end;

procedure TfrmHREmployeeSearch.btnClearClick(Sender: TObject);
begin
  edtFirstName.Clear;
  edtMiddleName.Clear;
  edtLastName.Clear;
  edtBadgeNumber.Clear;
end;

procedure TfrmHREmployeeSearch.edtFirstNamePropertiesChange(Sender: TObject);
begin
  if Length((Sender AS TcxTextEdit).Text) = 0 then
    (Sender AS TcxTextEdit).Style.Color := $00B3B3FF
  else
  begin
    (Sender AS TcxTextEdit).Style.Color := clWindow;
    GetMatches(edtFirstName.Text, edtMiddleName.Text, edtLastName.Text, edtBadgeNumber.Text);
  end;
end;

procedure TfrmHREmployeeSearch.GetMatches(const aFirstName, aMiddleName,
  aLastName, aBadge: String);
begin
  qrySearch.Close;
  qrySearch.ParamByName('FirstName').Value := aFirstName;
  qrySearch.ParamByName('MiddleName').Value := aMiddleName;
  qrySearch.ParamByName('LastName').Value := aLastName;
  qrySearch.ParamByName('Badge').Value := aBadge;
  qrySearch.Open;
end;

procedure TfrmHREmployeeSearch.tvSearchCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmHREmployeeSearch.tvSearchDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID : String;
  frmEmployee : TfrmEmployee;
begin
  inherited;
  if tvSearch.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  iRecordID := tvSearch.Controller.SelectedRecords[0].RecordIndex;
  sID := tvSearch.DataController.GetValue(iRecordID, tvSearchEmployeeID.Index);
  frmEmployee := TfrmEmployee.Create(Self);
  try
    frmEmployee.EmployeeID := StrToIntDef(sID, -1);
    frmEmployee.UserID := FUserID;
    frmEmployee.ShowModal;
  finally
    frmEmployee.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmHREmployeeSearch.tvSearchEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmHREmployeeSearch.tvSearchEmployeeStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if (ContainsText(cellValue, 'Terminated')) then
    aStyle := dmEmployees.styRed
  else
  if (ContainsText(cellValue, 'Active')) then
    aStyle := dmEmployees.styLime
  else
  if (ContainsText(cellValue, 'Leave')) then
    aStyle := dmEmployees.styOnLeave;
end;

end.
