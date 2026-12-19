unit ufrmJobSearchProduction;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.StdCtrls, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, PCTExpandAll, PCTCollapseAll, PCTPrintPreview,
  PCTPageSetup, PCTPrint, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton,
  Vcl.ToolWin, System.ImageList, Vcl.ImgList, System.UITypes, cxCurrencyEdit,
  cxCalendar, System.Actions, Vcl.ActnList, System.StrUtils, cxImageComboBox,
  DateUtils, Vcl.Menus, dxUIAClasses;

type
  TfrmJobSearchProduction = class(TForm)
    qryJobSearch: TADODataSet;
    dsJobSearch: TDataSource;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    edtStreetNumber: TEdit;
    edtStreetName: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    cbCity: TcxLookupComboBox;
    qryCities: TADODataSet;
    dsCities: TDataSource;
    btnClear: TButton;
    tvMatches: TcxGridDBTableView;
    lvMatches: TcxGridLevel;
    grdMatches: TcxGrid;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    Separator1: TToolButton;
    btnPrint: TPCTPrint;
    btnPageSetUp: TPCTPageSetup;
    btnPrintPreview: TPCTPrintPreview;
    ToolButton2: TToolButton;
    imgLstNavButtons: TImageList;
    tvMatchesJobID: TcxGridDBColumn;
    tvMatchesJobNum: TcxGridDBColumn;
    tvMatchesPart: TcxGridDBColumn;
    tvMatchesContractorID: TcxGridDBColumn;
    tvMatchesContractor: TcxGridDBColumn;
    tvMatchesArchitectID: TcxGridDBColumn;
    tvMatchesArcitect: TcxGridDBColumn;
    tvMatchesDesignerID: TcxGridDBColumn;
    tvMatchesDesigner: TcxGridDBColumn;
    tvMatchesJob_Location: TcxGridDBColumn;
    tvMatchesAccountManagerID: TcxGridDBColumn;
    tvMatchesJobAcctManager: TcxGridDBColumn;
    tvMatchesJob_Name: TcxGridDBColumn;
    tvMatchesSales_Initial: TcxGridDBColumn;
    tvMatchesPermitID: TcxGridDBColumn;
    tvMatchesBidDate: TcxGridDBColumn;
    tvMatchesBidAmount: TcxGridDBColumn;
    tvMatchesBidLF: TcxGridDBColumn;
    tvMatchesSoldDate: TcxGridDBColumn;
    tvMatchesSoldAmount: TcxGridDBColumn;
    tvMatchesSoldLF: TcxGridDBColumn;
    tvMatchesFinalizedDate: TcxGridDBColumn;
    tvMatchesFinalizedAmount: TcxGridDBColumn;
    tvMatchesGrossFinalizedAmount: TcxGridDBColumn;
    tvMatchesGrossFinalizedLF: TcxGridDBColumn;
    tvMatchesDescription: TcxGridDBColumn;
    tvMatchesCustomerJobStatus: TcxGridDBColumn;
    tvMatchesStreet_Num: TcxGridDBColumn;
    tvMatchesStreet_Name: TcxGridDBColumn;
    tvMatchesLoginDate: TcxGridDBColumn;
    tvMatchesCabinetJobStage: TcxGridDBColumn;
    tvMatchesCurrentDate: TcxGridDBColumn;
    tvMatchesCurrentAmount: TcxGridDBColumn;
    tvMatchesCurrentLF: TcxGridDBColumn;
    tvMatchesPossibleMatches: TcxGridDBColumn;
    tvMatchesLinkedCount: TcxGridDBColumn;
    tvMatchesClosedReason: TcxGridDBColumn;
    tvMatchesClosedDetail: TcxGridDBColumn;
    tvMatchesClosedDate: TcxGridDBColumn;
    tvMatchesProjectType: TcxGridDBColumn;
    tvMatchesClosedComments: TcxGridDBColumn;
    tvMatchesPermitLinked: TcxGridDBColumn;
    tvMatchesMeetingCount: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styOdd: TcxStyle;
    styBold: TcxStyle;
    styGreen: TcxStyle;
    styYellow: TcxStyle;
    styRed: TcxStyle;
    stySkyBlue: TcxStyle;
    edtContractor: TEdit;
    Label4: TLabel;
    edtJobNum: TEdit;
    edtDesigner: TEdit;
    edtArchitect: TEdit;
    edtJobName: TEdit;
    tvMatchesJobCount: TcxGridDBColumn;
    Label5: TLabel;
    qryCabSalesRep: TADODataSet;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    btnAddOn: TButton;
    btnPartR: TButton;
    btnNewJob: TButton;
    procedure btnClearClick(Sender: TObject);
    procedure tvMatchesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvMatchesCabinetJobStageStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMatchesCustomerJobStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure tvMatchesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvMatchesLoginDateStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure cbCityExit(Sender: TObject);
    procedure edtStreetNumberChange(Sender: TObject);
    procedure cbCityPropertiesChange(Sender: TObject);
    procedure tvMatchesDblClick(Sender: TObject);
    procedure edtJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnAddOnClick(Sender: TObject);
    procedure btnPartRClick(Sender: TObject);
    procedure btnNewJobClick(Sender: TObject);
  private
    FUserID: string;
    FbidFinal: String;
    { Private declarations }
    procedure GetMatches(const aJobNum, aCity, aStreetNumber,
      aStreetName, aContractor, aDesigner, aArchitect, aJobName: String);
    function GetCabSalesRep(const aUserID: String): String;
  public
    { Public declarations }
    property BidFinal: String read FBidFinal write FBidFinal;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmJobSearchProduction: TfrmJobSearchProduction;

implementation

{$R *.dfm}

uses udmJobSearchProduction, pctUserClass, uGridOperations, ufrmFindCabinetJob,
  ufrmBidLogDEF, ufrmProductLines, ufrmNewJobLeadDEF, ufrmNewJobDEF, ufrmJobAddOn,
  ufrmJobRepair;

procedure TfrmJobSearchProduction.btnAddOnClick(Sender: TObject);
var
  frmProductLines : TfrmProductLines;
  frmJobAddOn: TfrmJobAddOn;
  FNewJobID: integer;
begin
  frmJobAddOn := TfrmJobAddOn.Create(Self);
  Screen.Cursor := crHourGlass;
  try
    frmJobAddOn.UserID := FUserID;
    frmJobAddOn.ShowModal;
  finally
    FNewJobID := frmJobAddOn.NewJobID;
    frmJobAddOn.Release;
  end;

  if FNewJobID > 0 then
  begin
    frmProductLines := TfrmProductLines.Create(Self);
    try
      frmProductLines.JobID := FNewJobID;
      frmProductLines.UserID := FUserID;
      frmProductLines.ShowCabinets := False;
      frmProductLines.ShowAppliance := False;
      frmProductLines.ShowCounterTop := False;
      frmProductLines.ShowFloor := False;
      frmProductLines.ShowDesign := False;
      frmProductLines.ShowWindow := False;
//      frmProductLines.AccountManager := FNewJobLead;
      frmProductLines.ShowModal;
    finally
      frmProductLines.Release;
      btnRefreshGrid.Click;
    end;
  end;
  Screen.Cursor := crDefault;
  Close;
end;

procedure TfrmJobSearchProduction.btnClearClick(Sender: TObject);
begin
  qryJobSearch.Close;
  edtJobNum.Clear;
  cbCity.ItemIndex := -1;
  edtStreetNumber.Clear;
  edtStreetName.Clear;
  edtContractor.Clear;
  edtDesigner.Clear;
  edtArchitect.Clear;
  edtJobName.Clear;
  cbCity.SetFocus;
end;

procedure TfrmJobSearchProduction.btnNewJobClick(Sender: TObject);
var
  frmNewJobDEF : TfrmNewJobDEF;
begin
  if (Length(cbCity.Text) = 0) or (Length(edtStreetNumber.Text) = 0) or
       (Length(edtStreetName.Text) = 0) then
  begin
    MessageDlg('Please Fill out Required Fields.', mtWarning, [mbOK], 0);
  end
  else
  begin
    frmNewJobDEF := TfrmNewJobDEF.Create(self);
    try
      frmNewJobDEF.JobID := -1;
      frmNewJobDEF.UserID := FUserID;
      frmNewJobDEF.StreetNumber := edtStreetNumber.Text;
      frmNewJobDEF.StreetName := edtStreetName.Text;
      frmNewJobDEF.City := cbCity.Text;
      frmNewJobDEF.CabSalesRep := GetCabSalesRep(FUserID);
      frmNewJobDEF.IsAdmin := (((pctuser.GroupID = 1) and (pctuser.DeptID = 1)) or (pctuser.SecLvl = 111));
      frmNewJobDEF.ShowModal;
    finally
      frmNewJobDEF.Release;
    end;
    Close;
  end;
end;

procedure TfrmJobSearchProduction.btnPartRClick(Sender: TObject);
var
  frmBidLogDEF: TfrmBidLogDEF;
  frmJobRepair: TfrmJobRepair;
  FNewJobID: integer;
begin
  Screen.Cursor := crHourGlass;
  frmJobRepair := TfrmJobRepair.Create(Self);
  try
    frmJobRepair.UserID := FUserID;
    frmJobRepair.ShowModal;
  finally
    FNewJobID := frmJobRepair.NewJobID;
    frmJobRepair.Release;
  end;

  if FNewJobID > 0 then
  begin
    frmBidLogDEF := TfrmBidLogDEF.Create(Self);
    try
      frmBidLogDEF.JobID := FNewJobID;
      frmBidLogDEF.UserID := FUserID;
      frmBidLogDEF.ShowModal;
    finally
      frmBidLogDEF.Release;
      btnRefreshGrid.Click;
    end;
  end;
  Screen.Cursor := crDefault;
  Close;
end;

procedure TfrmJobSearchProduction.cbCityExit(Sender: TObject);
begin
  if Length(cbCity.Text) > 0 then
    GetMatches(
      edtJobNum.Text, cbCity.Text, edtStreetNumber.Text, edtStreetName.Text,
      edtContractor.Text, edtDesigner.text, edtArchitect.Text, edtJobName.Text);
end;

procedure TfrmJobSearchProduction.cbCityPropertiesChange(Sender: TObject);
begin
  if Length(cbCity.Text) = 0 then
    cbCity.Style.Color := $00B3B3FF
  else
    cbCity.Style.Color := clWindow;
end;

procedure TfrmJobSearchProduction.edtJobNumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) and (Length(edtJobNum.Text) > 0) then
    GetMatches(
      edtJobNum.Text, cbCity.Text, edtStreetNumber.Text, edtStreetName.Text,
      edtContractor.Text, edtDesigner.text, edtArchitect.Text, edtJobName.Text);
end;

procedure TfrmJobSearchProduction.edtStreetNumberChange(Sender: TObject);
begin
  if Length((Sender AS TEdit).Text) = 0 then
    (Sender AS TEdit).Color := $00B3B3FF
  else
  begin
    (Sender AS TEdit).Color := clWindow;
    GetMatches(
      edtJobNum.Text, cbCity.Text, edtStreetNumber.Text, edtStreetName.Text,
      edtContractor.Text, edtDesigner.text, edtArchitect.Text, edtJobName.Text);
  end;
end;

procedure TfrmJobSearchProduction.FormShow(Sender: TObject);
begin
  qryCities.Close;
  qryCities.Open;

  SaveGridtoRegistry(tvMatches);
end;

function TfrmJobSearchProduction.GetCabSalesRep(const aUserID: String): String;
begin
  Result := '';
  qryCabSalesRep.Close;
  qryCabSalesRep.Parameters.ParamByName('UserID').Value := aUserID;
  qryCabSalesRep.Open;
  if qryCabSalesRep.RecordCount = 1 then
    Result := qryCabSalesRep.FieldByName('SalesRep').AsString;
  qryCabSalesRep.Close;
end;

procedure TfrmJobSearchProduction.GetMatches(const aJobNum, aCity, aStreetNumber,
  aStreetName, aContractor, aDesigner, aArchitect, aJobName: String);
var
  sjobNum, sStrNumber, sStrName, sCity, sContractor, sDesigner, sArchitect, sJobName: String;
begin
  sJobNum := StringReplace(aJobNum,' ','',[rfReplaceAll]);
  sJobNum := StringReplace(sJobNum,',','',[rfReplaceAll]);
  sJobNum := StringReplace(sJobNum,'.','',[rfReplaceAll]);

  sCity := StringReplace(aCity,' ','',[rfReplaceAll]);
  sCity := StringReplace(sCity,',','',[rfReplaceAll]);
  sCity := StringReplace(sCity,'.','',[rfReplaceAll]);

  sStrNumber := StringReplace(aStreetNumber,' ','',[rfReplaceAll]);
  sStrNumber := StringReplace(sStrNumber,',','',[rfReplaceAll]);
  sStrNumber := StringReplace(sStrNumber,'.','',[rfReplaceAll]);

  sStrName := StringReplace(aStreetName,' ','',[rfReplaceAll]);
  sStrName := StringReplace(sStrName,',','',[rfReplaceAll]);
  sStrName := StringReplace(sStrName,'.','',[rfReplaceAll]);

  sContractor := StringReplace(aContractor,' ','',[rfReplaceAll]);
  sContractor := StringReplace(sContractor,',','',[rfReplaceAll]);
  sContractor := StringReplace(sContractor,'.','',[rfReplaceAll]);

  sDesigner := StringReplace(aDesigner,' ','',[rfReplaceAll]);
  sDesigner := StringReplace(sDesigner,',','',[rfReplaceAll]);
  sDesigner := StringReplace(sDesigner,'.','',[rfReplaceAll]);

  sArchitect := StringReplace(aArchitect,' ','',[rfReplaceAll]);
  sArchitect := StringReplace(sArchitect,',','',[rfReplaceAll]);
  sArchitect := StringReplace(sArchitect,'.','',[rfReplaceAll]);

  sJobName := StringReplace(aJobName,' ','',[rfReplaceAll]);
  sJobName := StringReplace(sJobName,',','',[rfReplaceAll]);
  sJobName := StringReplace(sJobName,'.','',[rfReplaceAll]);

  qryJobSearch.Close;
  qryJobSearch.Parameters.ParamByName('JobNum').Value := sJobNum;
  qryJobSearch.Parameters.ParamByName('City').Value := sCity;
  qryJobSearch.Parameters.ParamByName('StreetNumber').Value := sStrNumber;
  qryJobSearch.Parameters.ParamByName('StreetName').Value := sStrName;
  qryJobSearch.Parameters.ParamByName('Contractor').Value := sContractor;
  qryJobSearch.Parameters.ParamByName('Designer').Value := sDesigner;
  qryJobSearch.Parameters.ParamByName('Architect').Value := sArchitect;
  qryJobSearch.Parameters.ParamByName('JobName').Value := sJobName;

  qryJobSearch.Open;
end;

procedure TfrmJobSearchProduction.tvMatchesCabinetJobStageStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'03') or
      ContainsText(VarToStr(ARecord.Values[AItem.Index]),'04') or
       ContainsText(VarToStr(ARecord.Values[AItem.Index]),'05') or
        ContainsText(VarToStr(ARecord.Values[AItem.Index]),'06') or
         ContainsText(VarToStr(ARecord.Values[AItem.Index]),'07') or
          ContainsText(VarToStr(ARecord.Values[AItem.Index]),'08') then
    aStyle := styGreen;

  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'09') or
      ContainsText(VarToStr(ARecord.Values[AItem.Index]),'10') or
       ContainsText(VarToStr(ARecord.Values[AItem.Index]),'11') then
    aStyle := styRed;
end;

procedure TfrmJobSearchProduction.tvMatchesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmJobSearchProduction.tvMatchesCustomerJobStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Awarded') then aStyle := styGreen;
  if ContainsText(VarToStr(ARecord.Values[AItem.Index]),'Bidding') then aStyle := styYellow;
  if Length(VarToStr(ARecord.Values[AItem.Index])) = 0 then aStyle := styRed;
end;

procedure TfrmJobSearchProduction.tvMatchesDblClick(Sender: TObject);
var
  iRecordID, iJobCount, iJobID : integer;
  frmBidLogDEF: TfrmBidLogDEF;
  sJobNum: String;
begin
  inherited;
  Screen.Cursor := crSQLWait;

  iRecordID := tvMatches.Controller.SelectedRecords[0].RecordIndex;
  iJobID := StrTointDef(VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesJobID.Index)),0);
  sJobNum := VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesJobNum.Index));
  iJobCount := StrToIntDef(VarToStr(tvMatches.DataController.GetValue(iRecordID, tvMatchesJobCount.Index)),1);

  if iJobCount > 1 then
  begin
    if FindCabinetJob(sJobNum, iJobID) then
    begin
      frmBidLogDEF := TfrmBidLogDEF.Create(Self);
      try
        frmBidLogDEF.JobID := iJobID;
        frmBidLogDEF.UserID := FUserID;
        frmBidLogDEF.ShowModal;
      finally
        frmBidLogDEF.Release;
        btnRefreshGrid.Click;
      end;
    end;

  end
  else
  begin
    frmBidLogDEF := TfrmBidLogDEF.Create(Self);
    try
      frmBidLogDEF.JobID := iJobID;
      frmBidLogDEF.UserID := FUserID;
      frmBidLogDEF.ShowModal;
    finally
      frmBidLogDEF.Release;
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmJobSearchProduction.tvMatchesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmJobSearchProduction.tvMatchesLoginDateStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  Days: integer;
  sLogginDate: String;
begin
  sLogginDate := VarToStr(ARecord.Values[AItem.Index]);
  if Length(sLogginDate) > 0 then
  begin
    Days := DaysBetween(Date,ARecord.Values[AItem.Index]);
    if ABS(Days) > (365 * 2) then AStyle := styRed;
  end;
end;

end.
