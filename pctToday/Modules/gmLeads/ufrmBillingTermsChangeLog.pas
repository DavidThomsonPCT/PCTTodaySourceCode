unit ufrmBillingTermsChangeLog;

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
  cxDropDownEdit, System.UITypes, dxUIAClasses;

type
  TfrmBillingTermsChangeLog = class(TForm)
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
    tvChangeID: TcxGridDBColumn;
    tvChangeContractorID: TcxGridDBColumn;
    tvChangeProductLine: TcxGridDBColumn;
    tvChangeSalesRep: TcxGridDBColumn;
    tvChangeLoggedBy: TcxGridDBColumn;
    tvChangeLoggedDate: TcxGridDBColumn;
    tvChangeReason: TcxGridDBColumn;
    cxReadOnly: TcxStyle;
    updContractorBillingTerms: TADOCommand;
    qryBillingTerms: TADODataSet;
    dsBillingTerms: TDataSource;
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
    procedure tvChangeProductLineStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
  private
    FContractorID: integer;
    FProductLine: String;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property ContractorID: integer read FContractorID write FContractorID;
    property ProductLine: String read FProductLine write FProductLine;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmBillingTermsChangeLog: TfrmBillingTermsChangeLog;

implementation

uses udmLeads, ugasBinder, udmgasBinder, ufrmLeadsDataEntry;

{$R *.dfm}

procedure TfrmBillingTermsChangeLog.FormClose(Sender: TObject;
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

procedure TfrmBillingTermsChangeLog.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;
  qryBillingTerms.Close;
  qryBillingTerms.Open;

  datChangeLog.Close;
  datChangeLog.Parameters.ParamByName('ContractorID').Value := FContractorID;
//  datChangeLog.Parameters.ParamByName('ProductLine').Value := FProductLine;
  datChangeLog.Open;

  tvChange.DataController.Filter.Root.Clear;
  tvChange.DataController.Filter.BeginUpdate;
  try
    tvChange.DataController.Filter.Root.AddItem(tvChangeProductLine, foEqual, FProductLine,FProductLine);
  finally
    tvChange.DataController.Filter.Active := True;
    tvChange.DataController.Filter.EndUpdate;
  end;

end;

procedure TfrmBillingTermsChangeLog.tvChangeCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
   (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmBillingTermsChangeLog.tvChangeColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmBillingTermsChangeLog.tvChangeCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmBillingTermsChangeLog.tvChangeEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;

  if ((tvChange.Controller.FocusedRowIndex = -1) and
    ((AItem = tvChangeSalesRep) or (AItem = tvChangeReason))) then
      AAllow := True
    else
      AAllow := False;
end;

procedure TfrmBillingTermsChangeLog.tvChangeEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmBillingTermsChangeLog.tvChangeKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvChange.Controller.FocusedRowIndex = -1 then
    if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmBillingTermsChangeLog.tvChangeProductLineStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  inherited;
  ProductLine := VarToStr((ARecord.Values[Aitem.Index]));
  if (ContainsText(ProductLine, 'Design Service')) then aStyle := dmLeads.styDesignService;
  if (ContainsText(ProductLine, 'Cabinets')) then aStyle := dmLeads.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then aStyle := dmLeads.stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then aStyle := dmLeads.styTile;
  if (ContainsText(ProductLine, 'Wood')) then aStyle := dmLeads.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then aStyle := dmLeads.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then aStyle := dmLeads.styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then aStyle := dmLeads.styWindow;
end;

procedure TfrmBillingTermsChangeLog.acCancelExecute(Sender: TObject);
begin
  datChangeLog.Cancel;
end;

procedure TfrmBillingTermsChangeLog.acSaveExecute(Sender: TObject);
begin
  if datChangeLog.State in [dsEdit, dsInsert] then datChangeLog.Post;
end;

procedure TfrmBillingTermsChangeLog.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    datChangeLog.Active and (datChangeLog.State in [dsEdit, dsInsert]);

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmBillingTermsChangeLog.datChangeLogAfterPost(DataSet: TDataSet);
begin
  updContractorBillingTerms.Parameters.ParamByName('ContractorID').Value := DataSet.FieldByName('ContractorID').AsInteger;
  updContractorBillingTerms.Parameters.ParamByName('ProductLine').Value := DataSet.FieldByName('ProductLine').AsString;
  updContractorBillingTerms.Parameters.ParamByName('BillingTermsID').Value := DataSet.FieldByName('BillingTermsID').AsInteger;
  updContractorBillingTerms.Execute;
end;

procedure TfrmBillingTermsChangeLog.datChangeLogNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('ContractorID').AsInteger := FContractorID;
  DataSet.FieldByName('ProductLine').AsString := FProductLine;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

end.
