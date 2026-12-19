unit ufrmChangeOrderDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxLabel, Data.DB, Data.Win.ADODB, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, cxHyperLinkEdit, cxDBEdit, cxDropDownEdit, cxCalendar,
  cxTextEdit, cxMaskEdit, cxMemo, Vcl.Menus, Vcl.StdCtrls, cxButtons, Vcl.Clipbrd,
  cxImage, Winapi.ShellAPI, System.IOUtils, System.UITypes, cxCurrencyEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxGridCustomTableView, cxGridTableView,
  cxGridBandedTableView, cxGridDBBandedTableView, cxClasses, cxGridCustomView,
  cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel;

type
  TfrmChangeOrderDEF = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    datChangeOrder: TADODataSet;
    dsChangeOrder: TDataSource;
    Panel1: TPanel;
    cxLabel2: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    edtBuilderInitials: TcxTextEdit;
    edtDocumentDate: TcxDBDateEdit;
    hlLinkToDocument: TcxDBHyperLinkEdit;
    cxLabel6: TcxLabel;
    edtFileName: TcxDBTextEdit;
    mComments: TcxDBMemo;
    cxLabel7: TcxLabel;
    cxLabel8: TcxLabel;
    edtProjectAbbr: TcxTextEdit;
    btnCopy: TcxButton;
    btnCancelChangeOrder: TcxButton;
    cxLabel1: TcxLabel;
    edtVersion: TcxDBCurrencyEdit;
    qryNextVersion: TADODataSet;
    cxLabel3: TcxLabel;
    mAppliedLotsComments: TcxDBMemo;
    cxLabel9: TcxLabel;
    qryBidRevisions: TADODataSet;
    dsBidRevision: TDataSource;
    cbBidRevisionID: TcxDBLookupComboBox;
    cxLabel10: TcxLabel;
    cbStage: TcxDBComboBox;
    edtStageChangedDate: TcxDBDateEdit;
    edtStageChangedBy: TcxDBTextEdit;
    cxLabel11: TcxLabel;
    qryJobInfo: TADODataSet;
    cxLabel12: TcxLabel;
    edtCancelledDate: TcxDBDateEdit;
    btnAddBaseHouse: TcxButton;
    btnPlans: TcxButton;
    qryPlanCount: TADODataSet;
    qryBaseHouseCount: TADODataSet;
    qryBuilderProjectInitials: TADODataSet;
    qryPlanBids: TADODataSet;
    dsPlanBids: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    grdPlans: TcxGrid;
    btvPlans: TcxGridDBBandedTableView;
    btvPlansBidRevisionID: TcxGridDBBandedColumn;
    btvPlansPlanID: TcxGridDBBandedColumn;
    btvPlansCabinetLF: TcxGridDBBandedColumn;
    btvPlansLFPrice: TcxGridDBBandedColumn;
    btvPlansUnitPrice: TcxGridDBBandedColumn;
    btvPlansHomeSqft: TcxGridDBBandedColumn;
    btvPlansNumberOfUnits: TcxGridDBBandedColumn;
    btvPlansTotalLF: TcxGridDBBandedColumn;
    btvPlansTotalPrice: TcxGridDBBandedColumn;
    btvPlansAnotherLFPrice: TcxGridDBBandedColumn;
    btvPlansSqFtCost: TcxGridDBBandedColumn;
    btvPlansTotalSqFt: TcxGridDBBandedColumn;
    lvPlans: TcxGridLevel;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datChangeOrderBeforePost(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure datChangeOrderNewRecord(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure btnCopyClick(Sender: TObject);
    procedure datChangeOrderAfterPost(DataSet: TDataSet);
    procedure datChangeOrderAfterOpen(DataSet: TDataSet);
    procedure btnCancelChangeOrderClick(Sender: TObject);
    procedure cbStagePropertiesCloseUp(Sender: TObject);
    procedure btnAddBaseHouseClick(Sender: TObject);
    procedure cbStagePropertiesChange(Sender: TObject);
    procedure btnPlansClick(Sender: TObject);
    procedure qryBuilderProjectInitialsAfterOpen(DataSet: TDataSet);
    procedure btvPlansEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btvPlansCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btvPlansDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure cbBidRevisionIDPropertiesChange(Sender: TObject);
  private
    FBuilderInitials: String;
    FJobName: String;
    FID, FJobID, FVersion: integer;
    FUserID: String;
    function MakeFileName(const aVersion, aInitials, aProjectAbbr: String; aDate: TDateTime): String;
    procedure CheckFileNameMatch();
    function GetNextVersion(): integer;
    { Private declarations }
  protected
    procedure WMDropFiles(var Msg: TMessage); message WM_DROPFILES;
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property JobID: integer read FJobID write FJobID;
    property BuilderInitials: String read FBuilderInitials write FBuilderInitials;
    property JobName: String read FJobName write FJobName;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmChangeOrderDEF: TfrmChangeOrderDEF;

implementation

{$R *.dfm}

uses udmProdSchedule, ufrmChangeOrderCancel, ufrmProjectPlans,
  ufrmPlanDEF, ufrmProjectBaseHouseContracts;

procedure TfrmChangeOrderDEF.acCancelExecute(Sender: TObject);
begin
  datChangeOrder.Cancel;
end;

procedure TfrmChangeOrderDEF.acSaveExecute(Sender: TObject);
begin
  if datChangeOrder.State in [dsEdit, dsinsert] then datChangeOrder.Post;
end;

procedure TfrmChangeOrderDEF.ActionList1Update(
  Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datChangeOrder.Active and (datChangeOrder.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmChangeOrderDEF.btnAddBaseHouseClick(Sender: TObject);
var
  frmProjectBaseHouseContracts: TfrmProjectBaseHouseContracts;
begin
  if datChangeOrder.State in dsEditModes then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datChangeOrder.Post
    else
      datChangeOrder.Cancel;
  end;

  frmProjectBaseHouseContracts := TfrmProjectBaseHouseContracts.Create(Self);   //Base House Contract
  try
    frmProjectBaseHouseContracts.ProjectID := qryJobInfo.FieldByName('ProjectID').AsInteger;
    frmProjectBaseHouseContracts.UserID := FUserID;
    frmProjectBaseHouseContracts.ShowModal;
  finally
    frmProjectBaseHouseContracts.Release;
  end;
end;

procedure TfrmChangeOrderDEF.btnCancelChangeOrderClick(
  Sender: TObject);
var
  frmChangeOrderCancel: TfrmChangeOrderCancel;
begin
  frmChangeOrderCancel := TfrmChangeOrderCancel.Create(Self);
  try
    frmChangeOrderCancel.ChangeOrderID := FID;
    frmChangeOrderCancel.UserID := FUserID;
    frmChangeOrderCancel.ShowModal;
  finally
    frmChangeOrderCancel.Release;
    datChangeOrder.Close;
    datChangeOrder.Parameters.ParamByName('ID').Value := FID;
    datChangeOrder.Open;
  end;
end;

procedure TfrmChangeOrderDEF.btnCopyClick(Sender: TObject);
begin
  Clipboard.AsText := edtFileName.Text;
end;

procedure TfrmChangeOrderDEF.btnPlansClick(Sender: TObject);
var
  frmProjectPlans: TfrmProjectPlans;
begin
  frmProjectPlans := TfrmProjectPlans.Create(Self);
  try
    frmProjectPlans.ProjectID := qryJobInfo.FieldByName('ProjectID').AsInteger;
    frmProjectPlans.UserID := FUserID;
    frmProjectPlans.ShowModal;
  finally
    frmProjectPlans.Release;
  end;
end;

procedure TfrmChangeOrderDEF.btvPlansCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmChangeOrderDEF.btvPlansDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);
  procedure CalcFooterSummary;
  var
    V1, V2, V3, V4, BResult: Variant;
    colTotalLF, colTotalPrice, colAnotherLFPrice, colHomeSqft, colSqFtCost: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    if lvPlans.GridView = btvPlans then
    begin
      colTotalLF   := btvPlansTotalLF;
      colTotalPrice := btvPlansTotalPrice;
      colAnotherLFPrice := btvPlansAnotherLFPrice;
      colHomeSqft := btvPlansHomeSqft;
      colSqFtCost := btvPlansSqFtCost
    end;

    ASummary := lvPlans.GridView.DataController.Summary;

    V1 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colTotalLF)];
    V2 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colTotalPrice)];
    V3 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colHomeSqft)];
    V4 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSqFtCost)];

    if (not(VarIsNull(V1))) and (not(VarIsNull(V2))) then
    begin
      BResult := 0;
      if (V2 > 0) then BResult :=  (V2 / V1);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colAnotherLFPrice)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colAnotherLFPrice)] := strToFloat('0.00');

    if (not(VarIsNull(V3))) and (not(VarIsNull(V4))) then
    begin
      BResult := 0;
      if ((V2 / V1) > 0) then BResult :=  V3 / (V2 / V1);
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colSqFtCost)] := strToFloat(BResult);
    end
    else
      ASender.FooterSummaryValues[ASender.FooterSummaryItems.IndexOfItemLink(colSqFtCost)] := strToFloat('0.00');
  end;

  procedure CalcGroupSummaries;

    function Groups: TcxDataControllerGroups;
    begin
      if lvPlans.GridView = btvPlans then Result := btvPlans.DataController.Groups
    end;

    procedure CalcGroupSummary(ADataGroupIndex: Integer);
    var
      V1, V2, V3, V4, BResult: Variant;
      colTotalLF, colTotalPrice, colAnotherLFPrice, colHomeSqft, colSqFtCost: TcxGridColumn;
      ASummaryItems: TcxDataSummaryItems;
    begin
      if lvPlans.GridView = btvPlans then
      begin
        colTotalLF   := btvPlansTotalLF;
        colTotalPrice := btvPlansTotalPrice;
        colAnotherLFPrice := btvPlansAnotherLFPrice;
        colHomeSqft := btvPlansHomeSqft;
        colSqFtCost := btvPlansSqFtCost
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colTotalLF)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colTotalPrice)];
      V3 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colHomeSqft)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSqFtCost)];

      BResult := 0;
      if (V2 > 0) then BResult := (V2 / V1);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSqFtCost)] := BResult;

      BResult := 0;
      if ((V2 / V1) > 0) then BResult :=  V3 / (V2 / V1);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSqFtCost)] := BResult;

    end;

    procedure CalcGroupSummariesByDataGroupIndex(ADataGroupIndex: Integer);
    var
      I: Integer;
    begin
      if Groups.Level[ADataGroupIndex] >= Groups.GroupingItemCount - 1 then exit;

      for I := 0 to Groups.ChildCount[ADataGroupIndex] - 1 do
      begin
        CalcGroupSummary(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
        CalcGroupSummariesByDataGroupIndex(Groups.ChildDataGroupIndex[ADataGroupIndex, I]);
      end;
    end;

  begin
    CalcGroupSummariesByDataGroupIndex(-1);
  end;
begin
  CalcFooterSummary;
  CalcGroupSummaries;
end;

procedure TfrmChangeOrderDEF.btvPlansEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmChangeOrderDEF.cbBidRevisionIDPropertiesChange(Sender: TObject);
begin
  var BidRevisionID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);
  qryPlanBids.Close;
  qryPlanBids.Parameters.ParamByName('BidRevisionID').Value := BidRevisionID;
  qryPlanBids.Open;
end;

procedure TfrmChangeOrderDEF.cbStagePropertiesChange(Sender: TObject);
begin
  btnAddBaseHouse.Enabled := (cbStage.Text = 'Approved') and (qryJobInfo.FieldByName('ProjectID').AsInteger > 0);
end;

procedure TfrmChangeOrderDEF.cbStagePropertiesCloseUp(Sender: TObject);
begin
  if not(datChangeOrder.State in [dsEdit]) then datChangeOrder.Edit;
  datChangeOrder.FieldByName('StageChangedDate').AsDateTime := Now;
  datChangeOrder.FieldByName('StageChangedBy').AsString := FUserID;
  edtDocumentDate.Clear;
end;

procedure TfrmChangeOrderDEF.CheckFileNameMatch;
var
  sPath, sExtension, aRenameFile: string;
begin
  if (Length(datChangeOrder.FieldByName('LinkToDocument').AsString) = 0) or
      (Length(datChangeOrder.FieldByName('FileName').AsString) = 0) then exit;

  if TPath.GetFileNameWithoutExtension(datChangeOrder.FieldByName('LinkToDocument').AsString) <> datChangeOrder.FieldByName('FileName').AsString then
  begin
    if (MessageDlg('File Name does not match Linked Document.'+#13+#10+'Would you like to rename the Linked Document to File Name?'
      , mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      // rename File
      sPath := ExtractFilePath(datChangeOrder.FieldByName('LinkToDocument').AsString);
      sExtension := ExtractFileExt(datChangeOrder.FieldByName('LinkToDocument').AsString);
      aRenameFile := sPath+datChangeOrder.FieldByName('FileName').AsString+sExtension;
      RenameFile(datChangeOrder.FieldByName('LinkToDocument').AsString, aRenameFile);

      // update LinktoDocument
      if not(datChangeOrder.State in [dsEdit]) then datChangeOrder.Edit;
      datChangeOrder.FieldByName('LinkToDocument').AsString := aRenameFile;
    end;
  end;
end;

procedure TfrmChangeOrderDEF.datChangeOrderAfterOpen(DataSet: TDataSet);
begin
  btnCopy.Enabled := Length(DataSet.FieldByName('FileName').AsString) > 0;
// edtDocumentDate.Enabled := DataSet.FieldByName('Stage').AsString = 'Approved';
end;

procedure TfrmChangeOrderDEF.datChangeOrderAfterPost(DataSet: TDataSet);
begin
  FID := DataSet.FieldByName('ID').AsInteger;
  btnCopy.Enabled := Length(DataSet.FieldByName('FileName').AsString) > 0;
end;

procedure TfrmChangeOrderDEF.datChangeOrderBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('DocumentDate').IsNull then
  begin
    MessageDlg('Please Enter a Date.', mtError, [mbOK], 0);
    Abort;
  end;

  DataSet.FieldByName('FileName').AsString :=
    MakeFileName(
      DataSet.FieldByName('Version').AsString
      ,FBuilderInitials
       ,edtProjectAbbr.Text
        ,DataSet.FieldByName('DocumentDate').AsDateTime);
end;

procedure TfrmChangeOrderDEF.datChangeOrderNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('Version').AsInteger := FVersion;
end;

procedure TfrmChangeOrderDEF.FormCreate(Sender: TObject);
begin
  DragAcceptFiles(Handle, True);
end;

procedure TfrmChangeOrderDEF.FormDestroy(Sender: TObject);
begin
  DragAcceptFiles(Handle, False);
end;

procedure TfrmChangeOrderDEF.FormShow(Sender: TObject);
begin
//  if FVersion = 0 then FVersion := GetNextVersion();

  edtBuilderInitials.Text := FBuilderInitials;

  qryBidRevisions.Close;
  qryBidRevisions.Parameters.ParamByName('JobID').Value := FJobID;
  qryBidRevisions.Open;

  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobInfo.Open;

  qryBuilderProjectInitials.Close;
  qryBuilderProjectInitials.Parameters.ParamByName('JobID').Value := FJobID;
  qryBuilderProjectInitials.Open;

  datChangeOrder.Close;
  datChangeOrder.Parameters.ParamByName('ID').Value := FID;
  datChangeOrder.Open;

  qryPlanCount.Close;
  qryPlanCount.Parameters.ParamByName('ProjectID').Value := qryJobInfo.FieldByName('ProjectID').AsInteger;
  qryPlanCount.Open;

  btnPlans.Enabled := qryJobInfo.FieldByName('ProjectID').AsInteger > 0;
  btnPlans.Caption := 'Plans ('+qryPlanCount.FieldByName('PlanCount').AsString+')';
  qryPlanCount.Close;

  qryBaseHouseCount.Close;
  qryBaseHouseCount.Parameters.ParamByName('ProjectID').Value := qryJobInfo.FieldByName('ProjectID').AsInteger;
  qryBaseHouseCount.Open;
  btnAddBaseHouse.Enabled := qryJobInfo.FieldByName('ProjectID').AsInteger > 0;
  btnAddBaseHouse.Caption := 'Base House ('+qryBaseHouseCount.FieldByName('BaseHouseCount').AsString+')';
  qryBaseHouseCount.Close;
end;

function TfrmChangeOrderDEF.GetNextVersion: integer;
begin
  Result := -1;
  qryNextVersion.Close;
  qryNextVersion.Parameters.ParamByName('JobID').Value := FJobID;
  qryNextVersion.Open;
  if qryNextVersion.RecordCount = 1 then
    Result := qryNextVersion.FieldByName('NextVersion').AsInteger;
  qryNextVersion.Close;
end;

function TfrmChangeOrderDEF.MakeFileName(const aVersion, aInitials, aProjectAbbr: String; aDate: TDateTime): String;
var
  sDate: String;
begin
  if aDate = 0 then
    sDate := ''
  else
    sDate :=  FormatDateTime('mm-dd-yy',aDate);

  Result := 'CO '+aVersion+'_'+aInitials +'_'+aProjectAbbr+'_'+sDate;
  if Length(cbStage.Text) > 0 then Result := Result+' ('+cbStage.Text+')'
end;

procedure TfrmChangeOrderDEF.qryBuilderProjectInitialsAfterOpen(
  DataSet: TDataSet);
begin
  edtProjectAbbr.Text := DataSet.FieldByName('ProjectAbbr').AsString;
end;

procedure TfrmChangeOrderDEF.WMDropFiles(var Msg: TMessage);
var
  hDrop: THandle;
  I, FileCount, NameLen: Integer;
  S, sFileNAme: string;
begin
  hDrop:= Msg.wParam;
  FileCount:= DragQueryFile (hDrop , $FFFFFFFF, nil, 0);

  for I:= 0 to FileCount - 1 do
  begin
    NameLen:= DragQueryFile(hDrop, I, nil, 0) + 1;
    SetLength(S, NameLen);
    DragQueryFile(hDrop, I, Pointer(S), NameLen);

    sFileName := s;

    if not(datChangeOrder.State in [dsEdit,dsinsert]) then datChangeOrder.Edit;
    datChangeOrder.FieldByName('LinkToDocument').AsString := sFileName;

    CheckFileNameMatch();
  end;

  DragFinish(hDrop);
end;

end.
