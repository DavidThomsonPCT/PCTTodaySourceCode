unit ufrmProjectBidRevisionDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxTextEdit, cxCurrencyEdit, cxDBEdit, cxLabel, cxMaskEdit, cxDropDownEdit,
  cxCalendar, cxMemo, cxHyperLinkEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Vcl.StdCtrls, Vcl.Mask, Vcl.DBCtrls, Vcl.Menus, cxButtons,
  Vcl.Clipbrd, System.IOUtils, System.UITypes, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxGridBandedTableView, cxGridDBBandedTableView, WinApi.ShellAPI,
  System.StrUtils;

type
  TfrmProjectBidRevisionDEF = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    datRevision: TADODataSet;
    dsRevision: TDataSource;
    qryNextRevision: TADODataSet;
    qryArchitectDesignerPlans: TADODataSet;
    dsArchitectDesignerPlans: TDataSource;
    qryBuilderProjectInitials: TADODataSet;
    btnBidIncrement: TcxButton;
    acIncrement: TAction;
    updCustomTeamLog: TADOCommand;
    qryBidRevisionExists: TADODataSet;
    datPlanBids: TADODataSet;
    dsPlanBids: TDataSource;
    cmdCreatePlanBids: TADOCommand;
    qryPlans: TADODataSet;
    dsPlans: TDataSource;
    btnPlans: TcxButton;
    qryPlanCount: TADODataSet;
    btnBaseInfo: TcxButton;
    cmdCopyToNew: TADODataSet;
    ToolButton2: TToolButton;
    acNew: TAction;
    updBidStatus: TADOCommand;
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
    JvCaptionPanel2: TJvCaptionPanel;
    lbRevisionType: TcxLabel;
    edtBidRevision: TcxDBCurrencyEdit;
    cxLabel2: TcxLabel;
    edtBidDate: TcxDBDateEdit;
    cxLabel13: TcxLabel;
    cbBidSentBy: TcxDBLookupComboBox;
    cxLabel3: TcxLabel;
    edtBidAmount: TcxDBCurrencyEdit;
    cxLabel11: TcxLabel;
    edtBuilderInitials: TcxTextEdit;
    cxLabel4: TcxLabel;
    edtBidLF: TcxDBCurrencyEdit;
    cxLabel12: TcxLabel;
    edtProjectAbbr: TcxTextEdit;
    cxLabel10: TcxLabel;
    cbStatus: TcxDBComboBox;
    cxLabel5: TcxLabel;
    cbArchitectDesignerPlansID: TcxDBLookupComboBox;
    cxLabel6: TcxLabel;
    edtTakeOffSet: TDBEdit;
    cxLabel7: TcxLabel;
    edtFileName: TcxDBTextEdit;
    btnCopy: TcxButton;
    cxLabel9: TcxLabel;
    edtProposal: TDBEdit;
    cxLabel8: TcxLabel;
    mComments: TcxDBMemo;
    qrySentBy: TADODataSet;
    dsSentBy: TDataSource;
    cxLabel14: TcxLabel;
    cbRevisionType: TcxDBComboBox;
    acPlans: TAction;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure datRevisionNewRecord(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
    procedure FormDestroy(Sender: TObject);
    procedure edtTakeOffSetMouseEnter(Sender: TObject);
    procedure edtTakeOffSetMouseLeave(Sender: TObject);
    procedure edtTakeOffSetDblClick(Sender: TObject);
    procedure datRevisionBeforePost(DataSet: TDataSet);
    procedure btnCopyClick(Sender: TObject);
    procedure acIncrementExecute(Sender: TObject);
    procedure datRevisionAfterPost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure qryBuilderProjectInitialsAfterOpen(DataSet: TDataSet);
    procedure btvPlansEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnBaseInfoClick(Sender: TObject);
    procedure btvPlansDataControllerSummaryAfterSummary(
      ASender: TcxDataSummary);
    procedure acNewExecute(Sender: TObject);
    procedure cbRevisionTypePropertiesChange(Sender: TObject);
    procedure acPlansExecute(Sender: TObject);
  private
    FJobID: integer;
    FBidRevisionID: integer;
    FUserID: String;
    FBuilderInitials: String;
    FProjectID: integer;
    function GetNextRevision(const aMajor: boolean): real;
    function MakeFileName(const aRevisionNumber, aBuilderInitials, aProjectAbbr,
      aType: String; aDate: TDateTime): String;
    procedure CheckFileNameMatch();
    function RevisionExists(const aJobID, aBidRevision: integer): boolean;
    { Private declarations }
  protected
    procedure WMDropFiles(var Msg: TMessage); message WM_DROPFILES;
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property BidRevisionID: integer read FBidRevisionID write FBidRevisionID;
    property UserID: String read FUserID write FUserID;
    property BuilderInitials: String read FBuilderInitials write FBuilderInitials;
    property ProjectID: integer read FProjectID write FProjectID;
  end;

var
  frmProjectBidRevisionDEF: TfrmProjectBidRevisionDEF;

implementation

{$R *.dfm}

uses udmProdSchedule, ufrmProjectPlans, ufrmProjectBaseDetails;

procedure TfrmProjectBidRevisionDEF.acCancelExecute(Sender: TObject);
begin
  datRevision.Cancel;
  datPlanBids.Cancel;
end;

procedure TfrmProjectBidRevisionDEF.acIncrementExecute(Sender: TObject);
begin
  if datRevision.State in dsEditModes then datRevision.Post;
  if datPlanBids.State in dsEditModes then datPlanBids.Post;

  if (MessageDlg('Create a new Bid Revision?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
  begin
    cmdCopyToNew.Close;
    cmdCopyToNew.Parameters.ParamByName('BidRevisionID').Value := datRevision.FieldByName('ID').AsInteger;
    cmdCopyToNew.Open;

    FJobID := cmdCopyToNew.FieldByName('JobID').AsInteger;
    FBidRevisionID := cmdCopyToNew.FieldByName('BidRevisionID').AsInteger;
    cmdCopyToNew.Close;

    MessageDlg('New Version Created.', mtInformation, [mbOK], 0);

    datRevision.Close;
    datRevision.Parameters.ParamByName('BidRevisionID').Value := FBidRevisionID;
    datRevision.Open;

    if datRevision.RecordCount = 0 then datRevision.Insert;

    datPlanBids.Close;
    datPlanBids.Parameters.ParamByName('BidRevisionID').Value := datRevision.FieldByName('ID').AsInteger;
    datPlanBids.Open;
  end;
end;

procedure TfrmProjectBidRevisionDEF.acNewExecute(Sender: TObject);
begin
  if datRevision.State in dsEditModes then datRevision.Post;
  if datPlanBids.State in dsEditModes then datPlanBids.Post;

  datRevision.Insert;
end;

procedure TfrmProjectBidRevisionDEF.acPlansExecute(Sender: TObject);
var
  frmProjectPlans: TfrmProjectPlans;
begin
  frmProjectPlans := TfrmProjectPlans.Create(Self);
  try
    frmProjectPlans.ProjectID := FProjectID;
    frmProjectPlans.UserID := FUserID;
    frmProjectPlans.ShowModal;
  finally
    frmProjectPlans.Release;

    cmdCreatePlanBids.Parameters.ParamByName('JobID').Value := FJobID;
    cmdCreatePlanBids.Execute;

    if datRevision.FieldByName('BidDate').IsNull then
    begin
      qryPlans.Close;
      qryPlans.Parameters.ParamByName('ProjectID').Value := FProjectID;
      qryPlans.Open;

      if qryPlans.RecordCount > 0 then
      begin
        datPlanBids.Close;
        datPlanBids.Parameters.ParamByName('ProjectID').Value := FProjectID;
        datPlanBids.Parameters.ParamByName('BidRevisionID').Value := datRevision.FieldByName('ID').AsInteger;
        datPlanBids.Open;
      end;
    end
    else
    begin
      qryPlans.Close;
      qryPlans.Parameters.ParamByName('ProjectID').Value := FProjectID;
      qryPlans.Parameters.ParamByName('BidDate').Value := datRevision.FieldByName('BidDate').AsDateTime;
      qryPlans.Open;

      if qryPlans.RecordCount > 0 then
      begin
        datPlanBids.Close;
        datPlanBids.Parameters.ParamByName('ProjectID').Value := FProjectID;
        datPlanBids.Parameters.ParamByName('BidDate').Value := datRevision.FieldByName('BidDate').AsDateTime;
        datPlanBids.Parameters.ParamByName('BidRevisionID').Value := datRevision.FieldByName('ID').AsInteger;
        datPlanBids.Open;
      end;
    end;

    qryPlanCount.Close;
    qryPlanCount.Parameters.ParamByName('ProjectID').Value := FProjectID;
    qryPlanCount.Open;
    acPlans.Caption := 'Plans ('+qryPlanCount.FieldByName('PlanCount').AsString+')';
    qryPlanCount.Close;
  end;

end;

procedure TfrmProjectBidRevisionDEF.acSaveExecute(Sender: TObject);
begin
  if datRevision.State in dsEditModes then datRevision.Post;
  if datPlanBids.State in dsEditModes then datPlanBids.Post;
end;

procedure TfrmProjectBidRevisionDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := (datRevision.Active and (datRevision.State in dsEditModes)) or
    (datPlanBids.Active and (datPlanBids.State in dsEditModes));
  acCancel.Enabled := acSave.Enabled;
  acPlans.Enabled := not(acSave.Enabled);
end;

procedure TfrmProjectBidRevisionDEF.btnCopyClick(Sender: TObject);
begin
  Clipboard.AsText := edtFileName.Text;
end;

procedure TfrmProjectBidRevisionDEF.btvPlansDataControllerSummaryAfterSummary(
  ASender: TcxDataSummary);

  procedure CalcFooterSummary;
  var
    V1, V2, V3, V4, V5, BResult: Variant;
    colTotalLF, colTotalPrice, colAnotherLFPrice, colHomeSqft, colSqFtCost, colTotalSqFt: TcxGridColumn;
    ASummary: TcxDataSummary;
  begin
    if lvPlans.GridView = btvPlans then
    begin
      colTotalLF   := btvPlansTotalLF;
      colTotalPrice := btvPlansTotalPrice;
      colAnotherLFPrice := btvPlansAnotherLFPrice;
      colHomeSqft := btvPlansHomeSqft;
      colSqFtCost := btvPlansSqFtCost;
      colTotalSqFt :=  btvPlansTotalSqFt;
    end;

    ASummary := lvPlans.GridView.DataController.Summary;

    V1 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colTotalLF)];
    V2 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colTotalPrice)];
    V3 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colHomeSqft)];
    V4 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colSqFtCost)];
    V5 := ASummary.FooterSummaryValues[ASummary.FooterSummaryItems.IndexOfItemLink(colTotalSqFt)];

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
      if (V5) > 0 then BResult :=  V2 / V5;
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
      V1, V2, V3, V4, V5, BResult: Variant;
      colTotalLF, colTotalPrice, colAnotherLFPrice, colHomeSqft, colSqFtCost, colTotalSqFt: TcxGridColumn;
      ASummaryItems: TcxDataSummaryItems;
    begin
      if lvPlans.GridView = btvPlans then
      begin
        colTotalLF   := btvPlansTotalLF;
        colTotalPrice := btvPlansTotalPrice;
        colAnotherLFPrice := btvPlansAnotherLFPrice;
        colHomeSqft := btvPlansHomeSqft;
        colSqFtCost := btvPlansSqFtCost;
        colTotalSqFt :=  btvPlansTotalSqFt;
      end;

      ASummaryItems := ASender.GroupSummaryItems[Groups.Level[ADataGroupIndex]];

      V1 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colTotalLF)];
      V2 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colTotalPrice)];
      V3 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colHomeSqft)];
      V4 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSqFtCost)];
      V5 := ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colTotalSqFt)];

      BResult := 0;
      if (V2 > 0) then BResult := (V2 / V1);
      ASender.GroupSummaryValues[ADataGroupIndex, ASummaryItems.IndexOfItemLink(colSqFtCost)] := BResult;

      BResult := 0;
      if (V5 > 0) then BResult :=  V2 / V5;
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

procedure TfrmProjectBidRevisionDEF.btvPlansEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = btvPlansCabinetLF) or
      (AItem = btvPlansUnitPrice) then
    AAllow := True;
end;

procedure TfrmProjectBidRevisionDEF.cbRevisionTypePropertiesChange(
  Sender: TObject);
begin
  if cbRevisionType.Text = 'Proposal' then
    lbRevisionType.Caption := 'Rev'
  else
    if cbRevisionType.Text = 'Value Engineering' then
      lbRevisionType.Caption := 'VE';
end;

procedure TfrmProjectBidRevisionDEF.CheckFileNameMatch;
begin
  if (Length(datRevision.FieldByName('Proposal').AsString) = 0) or
      (Length(datRevision.FieldByName('FileName').AsString) = 0) then exit;

  if TPath.GetFileNameWithoutExtension(datRevision.FieldByName('Proposal').AsString) <> datRevision.FieldByName('FileName').AsString then
  begin
    if (MessageDlg('File Name does not match Proposal Document.'+#13+#10+'Would you like to rename the Proposal Document to File Name?'
      , mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      // rename File
      var sPath := ExtractFilePath(datRevision.FieldByName('Proposal').AsString);
      var sExtension := ExtractFileExt(datRevision.FieldByName('Proposal').AsString);
      var aRenameFile := sPath+datRevision.FieldByName('FileName').AsString+sExtension;
      RenameFile(datRevision.FieldByName('Proposal').AsString, aRenameFile);

      // update Proposal
      if not(datRevision.State in [dsEdit]) then datRevision.Edit;
      datRevision.FieldByName('Proposal').AsString := aRenameFile;
    end;
  end;
end;

procedure TfrmProjectBidRevisionDEF.btnBaseInfoClick(Sender: TObject);
var
  frmProjectBaseDetails: TfrmProjectBaseDetails;
begin
  frmProjectBaseDetails := TfrmProjectBaseDetails.Create(Self);
  try
    frmProjectBaseDetails.BidRevisionID := datRevision.FieldByName('ID').AsInteger;
    frmProjectBaseDetails.ShowModal;
  finally
    frmProjectBaseDetails.Release;
  end;
end;

procedure TfrmProjectBidRevisionDEF.datRevisionAfterPost(DataSet: TDataSet);
begin
  if ContainsText(DataSet.FieldByName('RevisionType').AsString,'Value') then exit;

  if DataSet.FieldByName('BidRevision').AsFloat = 0.0 then
  begin
    updCustomTeamLog.Parameters.ParamByName('JobID').Value := DataSet.FieldByName('JobID').AsInteger;
    updCustomTeamLog.Parameters.ParamByName('BidDate').Value := DataSet.FieldByName('BidDate').AsDateTime;
    updCustomTeamLog.Parameters.ParamByName('BidAmount').Value := DataSet.FieldByName('BidAmount').AsFloat;
    updCustomTeamLog.Parameters.ParamByName('BidLF').Value := DataSet.FieldByName('BidLF').AsInteger;
    updCustomTeamLog.Parameters.ParamByName('BidBy').Value := DataSet.FieldByName('BidBy').AsString;
    updCustomTeamLog.Execute;
  end;

//  updBidStatus.Parameters.ParamByName('ID').Value := DataSet.FieldByName('ID').AsInteger;
//  updBidStatus.Parameters.ParamByName('JobID').Value := DataSet.FieldByName('JobID').AsInteger;
//  updBidStatus.Parameters.ParamByName('Status').Value := DataSet.FieldByName('Status').AsString;
//  updBidStatus.Execute;
end;

procedure TfrmProjectBidRevisionDEF.datRevisionBeforePost(DataSet: TDataSet);
var
  sBidRevision: String;
begin
  if (DataSet.State in [dsInsert]) and (DataSet.FieldByName('BidRevision').IsNull) then
  begin
    MessageDlg('Please enter a Bid Revision Number.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('RevisionType').IsNull) then
  begin
    MessageDlg('Please enter a Bid Revision Type.', mtError, [mbOK], 0);
    Abort;
  end;

//  if (DataSet.State in [dsInsert]) and RevisionExists(FJobID, DataSet.FieldByName('BidRevision').AsInteger) then
//  begin
//    MessageDlg('This Bid Revision already exists.', mtError, [mbOK], 0);
//    Abort;
//  end;

  DataSet.FieldByName('BidBy').AsString := FUserID;

  sBidRevision := DataSet.FieldByName('BidRevision').AsString;

  DataSet.FieldByName('FileName').AsString :=
    MakeFileName(
      sBidRevision
      ,qryBuilderProjectInitials.FieldByName('BuilderInitials').AsString
      ,qryBuilderProjectInitials.FieldByName('ProjectAbbr').AsString
      ,DataSet.FieldByName('RevisionType').AsString
      ,DataSet.FieldByName('BidDate').AsDateTime);
end;

procedure TfrmProjectBidRevisionDEF.datRevisionNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('BidBy').AsString := FUserID;
end;

procedure TfrmProjectBidRevisionDEF.edtTakeOffSetDblClick(Sender: TObject);
begin
  ShellExecute(Handle,'open', PChar(TDBEdit(Sender).Text), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmProjectBidRevisionDEF.edtTakeOffSetMouseEnter(Sender: TObject);
begin
  TDBEdit(Sender).Font.Style := [fsUnderLine];
end;

procedure TfrmProjectBidRevisionDEF.edtTakeOffSetMouseLeave(Sender: TObject);
begin
  TDBEdit(Sender).Font.Style := [];
end;

procedure TfrmProjectBidRevisionDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datRevision.State in dsEditModes) or (datPlanBids.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datRevision.State in dsEditModes) then datRevision.Post;
      if (datPlanBids.State in dsEditModes) then datPlanBids.Post;
    end
    else
    begin
      datRevision.Cancel;
      datPlanBids.Cancel;
    end;
  end;
end;

procedure TfrmProjectBidRevisionDEF.FormCreate(Sender: TObject);
begin
  DragAcceptFiles(Handle, True);
end;

procedure TfrmProjectBidRevisionDEF.FormDestroy(Sender: TObject);
begin
  DragAcceptFiles(Handle, False);
end;

procedure TfrmProjectBidRevisionDEF.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;

  edtBuilderInitials.Text := FBuilderInitials;

  cmdCreatePlanBids.Parameters.ParamByName('JobID').Value := FJobID;
  cmdCreatePlanBids.Execute;

  qryArchitectDesignerPlans.Close;
  qryArchitectDesignerPlans.Parameters.ParamByName('JobID').Value := FJobID;
  qryArchitectDesignerPlans.Open;

  qrySentBy.Close;
  qrySentBy.Open;

  qryBuilderProjectInitials.Close;
  qryBuilderProjectInitials.Parameters.ParamByName('JobID').Value := FJobID;
  qryBuilderProjectInitials.Open;

  datRevision.Close;
  datRevision.Parameters.ParamByName('BidRevisionID').Value := FBidRevisionID;
  datRevision.Open;

  if datRevision.RecordCount = 0 then datRevision.Insert;


  if datRevision.FieldByName('BidDate').IsNull then
  begin
    qryPlans.Close;
    qryPlans.Parameters.ParamByName('ProjectID').Value := FProjectID;
    qryPlans.Open;

    if qryPlans.RecordCount > 0 then
    begin
      datPlanBids.Close;
      datPlanBids.Parameters.ParamByName('ProjectID').Value := FProjectID;
      datPlanBids.Parameters.ParamByName('BidRevisionID').Value := datRevision.FieldByName('ID').AsInteger;
      datPlanBids.Open;
    end;
  end
  else
  begin
    qryPlans.Close;
    qryPlans.Parameters.ParamByName('ProjectID').Value := FProjectID;
    qryPlans.Parameters.ParamByName('BidDate').Value := datRevision.FieldByName('BidDate').AsDateTime;
    qryPlans.Open;

    if qryPlans.RecordCount > 0 then
    begin
      datPlanBids.Close;
      datPlanBids.Parameters.ParamByName('ProjectID').Value := FProjectID;
      datPlanBids.Parameters.ParamByName('BidDate').Value := datRevision.FieldByName('BidDate').AsDateTime;
      datPlanBids.Parameters.ParamByName('BidRevisionID').Value := datRevision.FieldByName('ID').AsInteger;
      datPlanBids.Open;
    end;
  end;

//  qryPlans.Close;
//  qryPlans.Parameters.ParamByName('ProjectID').Value := FProjectID;
//  qryPlans.Parameters.ParamByName('BidDate').Value := datRevision.FieldByName('BidDate').AsDateTime;
//  qryPlans.Open;
//
//  if qryPlans.RecordCount > 0 then
//  begin
//    datPlanBids.Close;
//    datPlanBids.Parameters.ParamByName('ProjectID').Value := FProjectID;
//    datPlanBids.Parameters.ParamByName('BidDate').Value := datRevision.FieldByName('BidDate').AsDateTime;
//    datPlanBids.Parameters.ParamByName('BidRevisionID').Value := datRevision.FieldByName('ID').AsInteger;
//    datPlanBids.Open;
//  end;

  qryPlanCount.Close;
  qryPlanCount.Parameters.ParamByName('ProjectID').Value := FProjectID;
  qryPlanCount.Open;
  acPlans.Caption := 'Plans ('+qryPlanCount.FieldByName('PlanCount').AsString+')';
  qryPlanCount.Close;
end;

function TfrmProjectBidRevisionDEF.GetNextRevision(const aMajor: boolean): real;
begin
  Result := -1;
  qryNextRevision.Close;
  qryNextRevision.Parameters.ParamByName('JobID').Value := FJobID;
  qryNextRevision.Parameters.ParamByName('Major').Value := aMajor;
  qryNextRevision.Open;
  if qryNextRevision.RecordCount = 1 then
    Result := qryNextRevision.FieldByName('NextBidRevision').AsFloat;
  qryNextRevision.Close;
end;

function TfrmProjectBidRevisionDEF.MakeFileName(const aRevisionNumber,
  aBuilderInitials, aProjectAbbr, aType: String; aDate: TDateTime): String;
var
  sDate, sType: String;
begin
  if ContainsText(aType,'Value') then
    sType := 'VE '
  else
    sType := 'Rev ';

  if aDate = 0 then
    sDate := ''
  else
    sDate :=  FormatDateTime('mm-dd-yy',aDate);

  Result := sType+aRevisionNumber+'_'+aBuilderInitials+'_'+aProjectAbbr+'_'+sDate;
end;

procedure TfrmProjectBidRevisionDEF.qryBuilderProjectInitialsAfterOpen(
  DataSet: TDataSet);
begin
  edtProjectAbbr.Text := DataSet.FieldByName('ProjectAbbr').AsString;
end;

function TfrmProjectBidRevisionDEF.RevisionExists(const aJobID,
  aBidRevision: integer): boolean;
begin
  Result := False;
  qryBidRevisionExists.Close;
  qryBidRevisionExists.Parameters.ParamByName('JobID').Value := aJobID;
  qryBidRevisionExists.Parameters.ParamByName('BidRevision').Value := aBidRevision;
  qryBidRevisionExists.Open;
  Result := (qryBidRevisionExists.RecordCount = 1) and (qryBidRevisionExists.FieldByName('BidRevisionCount').AsInteger > 0);
  qryBidRevisionExists.Close;
end;

procedure TfrmProjectBidRevisionDEF.WMDropFiles(var Msg: TMessage);
var
  hDrop: THandle;
  I, FileCount, NameLen: Integer;
  S, sFileNAme: string;
  ctrl: TControl;
begin
  hDrop:= Msg.wParam;
  FileCount:= DragQueryFile (hDrop , $FFFFFFFF, nil, 0);

  for I:= 0 to FileCount - 1 do
  begin
    NameLen:= DragQueryFile(hDrop, I, nil, 0) + 1;
    SetLength(S, NameLen);
    DragQueryFile(hDrop, I, Pointer(S), NameLen);

    ctrl := FindVCLWindow(Mouse.CursorPos);
    sFileName := s;

    if ctrl.Name = 'edtTakeOffSet' then
    begin
      if not(datRevision.State in [dsEdit,dsinsert]) then datRevision.Edit;
      datRevision.FieldByName('TakeOffSet').AsString := sFileName;
    end
    else
    if ctrl.Name = 'edtProposal' then
    begin
      if not(datRevision.State in [dsEdit,dsinsert]) then datRevision.Edit;
      datRevision.FieldByName('Proposal').AsString := sFileName;
      CheckFileNameMatch();
    end
  end;

  DragFinish(hDrop);
end;

end.
