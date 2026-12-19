unit ufrmChangelogBusinessType;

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
  TfrmChangelogBusinessType = class(TForm)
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
    updContractorBusinessType: TADOCommand;
    qryBusinessType: TADODataSet;
    dsBusinessType: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    Label1: TLabel;
    edtContractor: TcxDBTextEdit;
    pnlHistory: TJvCaptionPanel;
    grdChangelog: TcxGrid;
    tvChangelog: TcxGridDBTableView;
    tvChangelogID: TcxGridDBColumn;
    tvChangelogContractorID: TcxGridDBColumn;
    tvChangelogBusinessTypeID: TcxGridDBColumn;
    tvChangelogLoggedBy: TcxGridDBColumn;
    tvChangelogLoggedDate: TcxGridDBColumn;
    lvChangelog: TcxGridLevel;
    tvChangelogComments: TcxGridDBColumn;
    edtLoggedInBy: TcxDBTextEdit;
    Label2: TLabel;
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
  frmChangelogBusinessType: TfrmChangelogBusinessType;

implementation

uses udmLeads, ugasBinder, udmgasBinder, ufrmLeadsDataEntry;

{$R *.dfm}

procedure TfrmChangelogBusinessType.FormClose(Sender: TObject;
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

procedure TfrmChangelogBusinessType.FormShow(Sender: TObject);
begin
  datChangelog.Close;
  datChangelog.Parameters.ParamByName('ContractorID').Value := FContractorID;
  datChangelog.Open;

  qryContractor.Close;
  qryContractor.Parameters.ParamByName('ContractorID').Value := FContractorID;
  qryContractor.Open;

  qryBusinessType.Close;
  qryBusinessType.Open;
end;

procedure TfrmChangelogBusinessType.tvChangelogCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmChangelogBusinessType.tvChangelogColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then abort;
end;

procedure TfrmChangelogBusinessType.tvChangelogCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmChangelogBusinessType.tvChangelogEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  if ((tvChangelog.Controller.FocusedRowIndex = -1) and
       (AItem <> tvChangelogLoggedDate) and
        (AItem <> tvChangelogLoggedBy)) then
    AAllow := True
  else
    AAllow := False;
end;

procedure TfrmChangelogBusinessType.tvChangelogEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangelogBusinessType.tvChangelogKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if tvChangelog.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmChangelogBusinessType.tvHistoryEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmChangelogBusinessType.SetContractorID(const Value: integer);
begin
  FContractorID := Value;
end;

procedure TfrmChangelogBusinessType.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmChangelogBusinessType.acCancelExecute(Sender: TObject);
begin
  datChangelog.Cancel;
  Close;
end;

procedure TfrmChangelogBusinessType.acSaveExecute(Sender: TObject);
begin
  if datChangelog.State in [dsEdit, dsinsert] then datChangelog.Post;
end;

procedure TfrmChangelogBusinessType.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datChangelog.Active and (datChangelog.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmChangelogBusinessType.datChangelogAfterPost(DataSet: TDataSet);
begin
  updContractorBusinessType.Parameters.ParamByName('ContractorID').Value := DataSet.FieldByName('ContractorID').AsInteger;
  updContractorBusinessType.Parameters.ParamByName('BusinessTypeID').Value := DataSet.FieldByName('BusinessTypeID').AsInteger;
  updContractorBusinessType.Execute;
end;

procedure TfrmChangelogBusinessType.datChangelogBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('BusinessTypeID').AsInteger = 0 then
  begin
    MessageDlg('Please enter a Description.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmChangelogBusinessType.datChangelogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('ContractorID').Asinteger := FContractorID;
end;

end.
