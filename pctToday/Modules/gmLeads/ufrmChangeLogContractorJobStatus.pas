unit ufrmChangeLogContractorJobStatus;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, System.StrUtils,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxDBLookupComboBox, cxTextEdit, cxCalendar, ToolWin,
  ADODB, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, System.Actions, Vcl.ActnList, cxCurrencyEdit,
  cxDropDownEdit, System.UITypes;

type
  TfrmChangeLogContractorJobStatus = class(TForm)
    tvChange: TcxGridDBTableView;
    lvChange: TcxGridLevel;
    grdChange: TcxGrid;
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    datChangeLog: TADODataSet;
    dsChangeLog: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    cxReadOnly: TcxStyle;
    updPCJobDataCustomTeamLog: TADOCommand;
    tvChangeID: TcxGridDBColumn;
    tvChangeJobID: TcxGridDBColumn;
    tvChangeContractorJobStatus: TcxGridDBColumn;
    tvChangeContact: TcxGridDBColumn;
    tvChangeSalesProbability: TcxGridDBColumn;
    tvChangeComments: TcxGridDBColumn;
    tvChangeLoggedBy: TcxGridDBColumn;
    tvChangeLoggedDate: TcxGridDBColumn;
    procedure tvChangeCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvChangeEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvChangeCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangeEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvChangeColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure FormShow(Sender: TObject);
    procedure datChangeLogNewRecord(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datChangeLogAfterPost(DataSet: TDataSet);
    procedure datChangeLogBeforePost(DataSet: TDataSet);
  private
    FJobID: integer;
    FProductLine: String;
    FUserID: String;
    procedure SetJobID(const Value: integer);
    procedure SetProductLine(const Value: String);
    procedure GetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property UserID: String read FUserID write GetUserID;
  end;

var
  frmChangeLogContractorJobStatus: TfrmChangeLogContractorJobStatus;

implementation

uses udmLeads, ugasBinder, udmgasBinder, ufrmLeadsDataEntry;
{$R *.dfm}


procedure TfrmChangeLogContractorJobStatus.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datChangeLog.State in [dsInsert, dsEdit]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datChangeLog.Post
    else
      datChangeLog.Cancel;
  end;
end;

procedure TfrmChangeLogContractorJobStatus.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  datChangeLog.Close;
  datChangeLog.Parameters.ParamByName('JobID').Value := FJobID;
  datChangeLog.Open;
end;

procedure TfrmChangeLogContractorJobStatus.GetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmChangeLogContractorJobStatus.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmChangeLogContractorJobStatus.SetProductLine(const Value: String);
begin
  FProductLine := Value;
end;

procedure TfrmChangeLogContractorJobStatus.tvChangeCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmChangeLogContractorJobStatus.tvChangeColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmChangeLogContractorJobStatus.tvChangeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmChangeLogContractorJobStatus.tvChangeEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;

  if ((tvChange.Controller.FocusedRowIndex = -1) and
    ((AItem = tvChangeContractorJobStatus) or
      (AItem = tvChangeContact) or
        (AItem = tvChangeSalesProbability) or
         (AItem = tvChangeComments))) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmChangeLogContractorJobStatus.tvChangeEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangeLogContractorJobStatus.tvChangeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvChange.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangeLogContractorJobStatus.acCancelExecute(Sender: TObject);
begin
  datChangeLog.Cancel;
end;

procedure TfrmChangeLogContractorJobStatus.acSaveExecute(Sender: TObject);
begin
  if datChangeLog.State in [dsEdit, dsInsert] then datChangeLog.Post;
end;

procedure TfrmChangeLogContractorJobStatus.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datChangeLog.Active and (datChangeLog.State in [dsEdit, dsInsert]);

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmChangeLogContractorJobStatus.datChangeLogAfterPost(DataSet: TDataSet);
begin
  updPCJobDataCustomTeamLog.Parameters.ParamByName('JobID').Value := FJobID;
  updPCJobDataCustomTeamLog.Parameters.ParamByName('ContractorJobStatus').Value := DataSet.FieldByName('ContractorJobStatus').AsString;
  updPCJobDataCustomTeamLog.Parameters.ParamByName('SalesProbability').Value := DataSet.FieldByName('SalesProbability').AsString;
  updPCJobDataCustomTeamLog.Execute;
end;

procedure TfrmChangeLogContractorJobStatus.datChangeLogBeforePost(
  DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('ContractorJobStatus').AsString) = 0 then
  begin
    MessageDlg('Please select a Contractor Job Status.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Contact').AsString) = 0 then
  begin
    MessageDlg('Please enter a Contact.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('SalesProbability').AsString) = 0 then
  begin
    MessageDlg('Please select a Sales Probability.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('Comments').AsString) = 0 then
  begin
    MessageDlg('Please enter some Comments.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmChangeLogContractorJobStatus.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

end.
