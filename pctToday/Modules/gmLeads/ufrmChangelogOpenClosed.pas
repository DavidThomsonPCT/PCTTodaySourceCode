unit ufrmChangelogOpenClosed;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxDBLookupComboBox, cxTextEdit, cxCalendar, ToolWin,
  ADODB, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts, System.Actions, Vcl.ActnList,
  cxContainer, cxDropDownEdit, cxDBEdit, cxMaskEdit, cxLookupEdit,
  cxDBLookupEdit, Vcl.StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Vcl.Grids, Vcl.DBGrids, Datasnap.DBClient, Datasnap.Provider;

type
  TfrmChangelogOpenClosed = class(TForm)
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    ToolButton3: TToolButton;
    btnCancel: TToolButton;
    datChangelog: TADODataSet;
    dsChangelog: TDataSource;
    qryContractor: TADODataSet;
    dsContractor: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    updContractorOpenClosed: TADOCommand;
    qryOpenClosedDescription: TADODataSet;
    dsOpenClosedDescription: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    edtContractor: TcxDBTextEdit;
    pnlHistory: TJvCaptionPanel;
    grdChangelog: TcxGrid;
    tvChangelog: TcxGridDBTableView;
    tvChangelogID: TcxGridDBColumn;
    tvChangelogContractorID: TcxGridDBColumn;
    tvChangelogOpenClosedID: TcxGridDBColumn;
    tvChangelogLoggedBy: TcxGridDBColumn;
    tvChangelogLoggedDate: TcxGridDBColumn;
    lvChangelog: TcxGridLevel;
    tvChangelogComments: TcxGridDBColumn;
    Splitter1: TSplitter;
    pnlOldHistory: TJvCaptionPanel;
    grdHistory: TcxGrid;
    tvHistory: TcxGridDBTableView;
    tvHistoryID: TcxGridDBColumn;
    tvHistoryLast_Edit_User: TcxGridDBColumn;
    tvHistoryLast_Edit_Date: TcxGridDBColumn;
    tvHistoryExternalID: TcxGridDBColumn;
    tvHistoryStatusID: TcxGridDBColumn;
    tvHistoryStageID: TcxGridDBColumn;
    tvHistoryOld_Status: TcxGridDBColumn;
    tvHistoryOld_Stage: TcxGridDBColumn;
    tvHistoryOld_Rep: TcxGridDBColumn;
    tvHistoryNew_Status: TcxGridDBColumn;
    tvHistoryNew_Stage: TcxGridDBColumn;
    tvHistoryNew_Rep: TcxGridDBColumn;
    tvHistoryPDS_Old_Rep: TcxGridDBColumn;
    tvHistoryPDS_New_Rep: TcxGridDBColumn;
    tvHistoryComments: TcxGridDBColumn;
    lvHistory: TcxGridLevel;
    qryHistory: TADODataSet;
    dsHistory: TDataSource;
    Label2: TLabel;
    edtLoggedInBy: TcxDBTextEdit;
    Label3: TLabel;
    edtLogInDate: TcxDBDateEdit;
    procedure tvChangelogCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvChangelogCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvChangelogEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure tvChangelogKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvChangelogColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datChangelogNewRecord(DataSet: TDataSet);
    procedure tvChangelogEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure datChangelogAfterPost(DataSet: TDataSet);
    procedure datChangelogBeforePost(DataSet: TDataSet);
    procedure tvHistoryEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    FContractorID: integer;
    FUserID: String;
    procedure SetContractorID(const Value: integer);
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write SetContractorID;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmChangelogOpenClosed: TfrmChangelogOpenClosed;

implementation

uses udmLeads, ugasBinder, udmgasBinder, ufrmLeadsDataEntry;

{$R *.dfm}

procedure TfrmChangelogOpenClosed.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datChangelog.State in [dsEdit, dsinsert]) and
      (datChangelog.FieldByName('ID').Asinteger <> 0) then
  begin
    if (MessageDlg('Save Changes', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datChangelog.Post;
    end;
  end;
end;

procedure TfrmChangelogOpenClosed.FormShow(Sender: TObject);
begin
  datChangelog.Close;
  datChangelog.Parameters.ParamByName('ContractorID').Value := FContractorID;
  datChangelog.Open;

  qryContractor.Close;
  qryContractor.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryContractor.Open;

  qryHistory.Close;
  qryHistory.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryHistory.Open;

  qryOpenClosedDescription.Close;
  qryOpenClosedDescription.Open;
end;

procedure TfrmChangelogOpenClosed.tvChangelogCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
//  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
//      (ARecord.RecordIndex <> -1) then
//    AAllow:= False;
end;

procedure TfrmChangelogOpenClosed.tvChangelogColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmChangelogOpenClosed.tvChangelogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmChangelogOpenClosed.tvChangelogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if (AItem = tvChangelogOpenClosedID) or (AItem = tvChangelogComments) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmChangelogOpenClosed.tvChangelogEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
//  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangelogOpenClosed.tvChangelogKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
//  if tvChangelog.Controller.FocusedRowIndex = -1 then
//    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangelogOpenClosed.tvHistoryEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmChangelogOpenClosed.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmChangelogOpenClosed.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmChangelogOpenClosed.acCancelExecute(Sender: TObject);
begin
  datChangelog.Cancel;
  Close;
end;

procedure TfrmChangelogOpenClosed.acSaveExecute(Sender: TObject);
begin
  if datChangelog.State in [dsEdit, dsinsert] then datChangelog.Post;
end;

procedure TfrmChangelogOpenClosed.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datChangelog.Active and (datChangelog.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmChangelogOpenClosed.datChangelogAfterPost(DataSet: TDataSet);
begin
  updContractorOpenClosed.Parameters.ParamByName('ContractorID').Value := DataSet.FieldByName('ContractorID').AsInteger;
  updContractorOpenClosed.Parameters.ParamByName('OpenClosedID').Value := DataSet.FieldByName('OpenClosedID').AsInteger;
  updContractorOpenClosed.Execute;
end;

procedure TfrmChangelogOpenClosed.datChangelogBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('OpenClosedID').AsInteger = 0 then
  begin
    MessageDlg('Please enter a Description.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmChangelogOpenClosed.datChangelogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('ContractorID').Asinteger := FContractorID;
end;

end.
