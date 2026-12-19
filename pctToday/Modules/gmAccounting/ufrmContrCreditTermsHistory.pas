unit ufrmContrCreditTermsHistory;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, ComCtrls, ToolWin, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  JvExControls, JvGradient, cxDropDownEdit, dxSkinsCore, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, Vcl.ExtCtrls,
  dxScrollbarAnnotations, Data.Win.ADODB, System.Actions, Vcl.ActnList,
  cxCalendar, cxTextEdit, dxUIAClasses;

type
  TfrmContrCreditTermsHistory = class(TForm)
    tlbrButtons: TToolBar;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    tvTerms: TcxGridDBTableView;
    lvTerms: TcxGridLevel;
    grdTerms: TcxGrid;
    tvTermsID: TcxGridDBColumn;
    tvTermsBillTerms: TcxGridDBColumn;
    tvTermsExternalID: TcxGridDBColumn;
    tvTermsComments: TcxGridDBColumn;
    tvTermslast_edit_date: TcxGridDBColumn;
    tvTermslast_edit_user: TcxGridDBColumn;
    datContrCreditTermsHist: TADODataSet;
    dsContrCreditTermsHist: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    procedure tvTermsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvTermsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvTermsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvTermsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvTermsEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvTermsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datContrCreditTermsHistBeforePost(DataSet: TDataSet);
    procedure datContrCreditTermsHistNewRecord(DataSet: TDataSet);
    procedure datContrCreditTermsHistAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
    iID: Integer;                  // contractor ID
    FExternalID: integer;
    FUserID: String;
    FTerms: String;
    procedure SetExternalID(const Value: integer);
    procedure SetUserID(const Value: String);  // True if dataset is in edit or insert
  public
    { Public declarations }
    property ExternalID: integer read FExternalID write SetExternalID;
    property UserID: String read FUserID write SetUserID;
    property Terms: String read FTerms write FTerms;
  end;

var
  frmContrCreditTermsHistory: TfrmContrCreditTermsHistory;

implementation

uses udmAccounting;

{$R *.dfm}

procedure TfrmContrCreditTermsHistory.FormShow(Sender: TObject);
begin
  datContrCreditTermsHist.Close;
  datContrCreditTermsHist.Parameters.ParamByName('ExternalID').Value := FExternalID;
  datContrCreditTermsHist.Open;
end;

procedure TfrmContrCreditTermsHistory.acCancelExecute(Sender: TObject);
begin
  if datContrCreditTermsHist.State in [dsEdit, dsInsert] then datContrCreditTermsHist.Cancel;
end;

procedure TfrmContrCreditTermsHistory.acSaveExecute(Sender: TObject);
begin
  if datContrCreditTermsHist.State in [dsEdit, dsInsert] then datContrCreditTermsHist.Post;
  Close;
end;

procedure TfrmContrCreditTermsHistory.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datContrCreditTermsHist.Active and (datContrCreditTermsHist.State in [dsEdit, dsInsert]));

  acCancel.Enabled :=
    (datContrCreditTermsHist.Active and (datContrCreditTermsHist.State in [dsEdit, dsInsert]));
end;

procedure TfrmContrCreditTermsHistory.datContrCreditTermsHistAfterPost(
  DataSet: TDataSet);
begin
  FTerms := DataSet.FieldByName('BillTerms').AsString;
end;

procedure TfrmContrCreditTermsHistory.datContrCreditTermsHistBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('BillTerms').IsNull then
  begin
    MessageBox(0, 'Please enter a credit term before posting.', 'Enter a Sales Rep', MB_ICONSTOP or MB_OK);
    Exit;
  end;
end;

procedure TfrmContrCreditTermsHistory.datContrCreditTermsHistNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('ExternalID').AsInteger := FExternalID;
  DataSet.FieldByName('last_edit_user').AsString := FUserID;
  DataSet.FieldByName('last_edit_date').AsDateTime := Now;
end;

procedure TfrmContrCreditTermsHistory.tvTermsCanFocusRecord(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
     (ARecord.RecordIndex <> -1) then
    AAllow:= False;
end;

procedure TfrmContrCreditTermsHistory.tvTermsColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmContrCreditTermsHistory.tvTermsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmContrCreditTermsHistory.tvTermsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if TcxGridDBTableView(Sender).Controller.SelectedRowCount <> 0 then AAllow:= False;

  if not TcxGridDBTableView(Sender).DataController.DataSet.Active then
  begin
    AAllow:= False;
    exit;
  end;
end;

procedure TfrmContrCreditTermsHistory.tvTermsEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmContrCreditTermsHistory.tvTermsKeyDown(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if tvTerms.Controller.FocusedRowIndex = -1 then
  begin
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
  end;
end;

procedure TfrmContrCreditTermsHistory.SetExternalID(const Value: integer);
begin
  FExternalID := Value;
end;

procedure TfrmContrCreditTermsHistory.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
