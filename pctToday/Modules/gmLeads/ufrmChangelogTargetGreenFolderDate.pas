unit ufrmChangelogTargetGreenFolderDate;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, System.UITypes,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxDBLookupComboBox, cxTextEdit, cxCalendar, ToolWin,
  ADODB, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts, System.Actions, Vcl.ActnList,
  cxContainer, cxDropDownEdit, cxDBEdit, cxMaskEdit, cxLookupEdit,
  cxDBLookupEdit, Vcl.StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  Vcl.Grids, Vcl.DBGrids, Datasnap.DBClient, Datasnap.Provider, cxCurrencyEdit;

type
  TfrmChangelogTargetGreenFolderDate = class(TForm)
    cxStyleRepository1: TcxStyleRepository;
    styOddRow: TcxStyle;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    ToolButton3: TToolButton;
    btnCancel: TToolButton;
    datChangelog: TADODataSet;
    dsChangelog: TDataSource;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    updTargetGreenFolderDate: TADOCommand;
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    edtContractor: TcxDBTextEdit;
    pnlHistory: TJvCaptionPanel;
    grdChangelog: TcxGrid;
    tvChangelog: TcxGridDBTableView;
    lvChangelog: TcxGridLevel;
    Label2: TLabel;
    edtJobNum: TcxDBTextEdit;
    Label3: TLabel;
    edtPart: TcxDBTextEdit;
    Label4: TLabel;
    edtJobName: TcxDBTextEdit;
    tvChangelogID: TcxGridDBColumn;
    tvChangelogJobID: TcxGridDBColumn;
    tvChangelogTargetGreenFolderDate: TcxGridDBColumn;
    tvChangelogReason: TcxGridDBColumn;
    tvChangelogLoggedBy: TcxGridDBColumn;
    tvChangelogLoggedDate: TcxGridDBColumn;
    tvChangelogDaysSincePrevDate: TcxGridDBColumn;
    datChangelogID: TAutoIncField;
    datChangelogJobID: TIntegerField;
    datChangelogTargetGreenFolderDate: TDateTimeField;
    datChangelogReason: TWideStringField;
    datChangelogLoggedBy: TWideStringField;
    datChangelogLoggedDate: TDateTimeField;
    datChangelogDaysSincePrevDate: TIntegerField;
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
    FJobID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmChangelogTargetGreenFolderDate: TfrmChangelogTargetGreenFolderDate;

implementation

uses udmLeads, ugasBinder, udmgasBinder, ufrmLeadsDataEntry;

{$R *.dfm}

procedure TfrmChangelogTargetGreenFolderDate.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datChangelog.State in [dsEdit, dsinsert]) then
  begin
    if (MessageDlg('Save Changes', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datChangelog.Post;
    end;
  end;
end;

procedure TfrmChangelogTargetGreenFolderDate.FormShow(Sender: TObject);
begin
  datChangelog.Close;
  datChangelog.Parameters.ParamByName('JobID').Value := FJobID;
  datChangelog.Open;

  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;
end;

procedure TfrmChangelogTargetGreenFolderDate.tvChangelogCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmChangelogTargetGreenFolderDate.tvChangelogColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then abort;
end;

procedure TfrmChangelogTargetGreenFolderDate.tvChangelogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmChangelogTargetGreenFolderDate.tvChangelogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if ((tvChangelog.Controller.FocusedRowIndex = -1) and
       (AItem <> tvChangelogLoggedDate) and
        (AItem <> tvChangelogLoggedBy) and
         (AItem <> tvChangelogDaysSincePrevDate)) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmChangelogTargetGreenFolderDate.tvChangelogEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangelogTargetGreenFolderDate.tvChangelogKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if tvChangelog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangelogTargetGreenFolderDate.tvHistoryEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmChangelogTargetGreenFolderDate.acCancelExecute(Sender: TObject);
begin
  datChangelog.Cancel;
  Close;
end;

procedure TfrmChangelogTargetGreenFolderDate.acSaveExecute(Sender: TObject);
begin
  if datChangelog.State in [dsEdit, dsinsert] then datChangelog.Post;
  datChangelog.Close;
  datChangelog.Parameters.ParamByName('JobID').Value := FJobID;
  datChangelog.Open;
end;

procedure TfrmChangelogTargetGreenFolderDate.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datChangelog.Active and (datChangelog.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmChangelogTargetGreenFolderDate.datChangelogAfterPost(DataSet: TDataSet);
begin
  updTargetGreenFolderDate.Parameters.ParamByName('JobID').Value := DataSet.FieldByName('JobID').AsInteger;
  updTargetGreenFolderDate.Parameters.ParamByName('TargetDate').Value := DataSet.FieldByName('TargetGreenFolderDate').AsDateTime;
  updTargetGreenFolderDate.Execute;
end;

procedure TfrmChangelogTargetGreenFolderDate.datChangelogBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Reason').AsString) = 0 then
  begin
    MessageDlg('Please enter a Reason.', mtError, [mbOK], 0);
    Abort;
  end;
  if DataSet.FieldByName('TargetGreenFolderDate').IsNull then
  begin
    MessageDlg('Please enter a New Date.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmChangelogTargetGreenFolderDate.datChangelogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('JobID').Asinteger := FJobID;
end;

end.
