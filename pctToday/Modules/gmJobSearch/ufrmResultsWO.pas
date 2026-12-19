unit ufrmResultsWO;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxDropDownEdit, cxRichEdit, cxCheckBox,
  cxCalendar, cxMemo, cxHyperLinkEdit, cxCurrencyEdit, cxDBLookupComboBox,
  cxMaskEdit, cxDBEdit, cxContainer, cxLabel, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, PCTExpandAll, PCTCollapseAll, PCTPageSetup, PCTPrintPreview,
  PCTPrint, PCTResetGrid, PCTRefreshButton, ToolWin, cxGridLevel,
  cxGridDBTableView, cxGridCustomTableView, cxGridTableView,
  cxGridBandedTableView, cxGridDBBandedTableView, cxClasses, cxControls,
  cxGridCustomView, cxGrid, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSCore, dxPScxCommon, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, Vcl.AppEvnts;

type
  TfrmResultsWO = class(TPCTSecureForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    cxGrid1: TcxGrid;
    gvResultsWO: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    JvCaptionPanel3: TJvCaptionPanel;
    gvJobInfo: TcxGridDBTableView;
    cxGrid2Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    cxGrid3: TcxGrid;
    gvScorecards: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    gvJobInfoID: TcxGridDBColumn;
    gvJobInfoJobNum: TcxGridDBColumn;
    gvJobInfoPart: TcxGridDBColumn;
    gvJobInfoContractor: TcxGridDBColumn;
    gvJobInfoJob_Name: TcxGridDBColumn;
    gvJobInfoLot_Num: TcxGridDBColumn;
    gvJobInfoSales_Initial: TcxGridDBColumn;
    gvJobInfoJob_Location: TcxGridDBColumn;
    gvJobInfoLF_Size_Final: TcxGridDBColumn;
    gvJobInfoConstruction_Type: TcxGridDBColumn;
    gvJobInfoSite_Ready_Date: TcxGridDBColumn;
    gvJobInfoCommitted_Delivery_Date: TcxGridDBColumn;
    gvJobInfoPlanned_Install_Date: TcxGridDBColumn;
    gvJobInfoShipped: TcxGridDBColumn;
    gvResultsWOwonum: TcxGridDBColumn;
    gvResultsWOwodescription: TcxGridDBColumn;
    gvResultsWOwologgedin: TcxGridDBColumn;
    gvResultsWOwoinstall: TcxGridDBColumn;
    gvResultsWOwoappt_completedate: TcxGridDBColumn;
    gvResultsWOwoJobID: TcxGridDBColumn;
    gvResultsWOwoclass: TcxGridDBColumn;
    gvJobInfoclosed_by_Delivery: TcxGridDBColumn;
    gvJobInfoInstallScorecardDate: TcxGridDBColumn;
    gvJobInfoPunch_Inst_completedate: TcxGridDBColumn;
    gvResultsWOjobnum: TcxGridDBColumn;
    gvResultsWOpart: TcxGridDBColumn;
    gvResultsWOwoCreatedBy: TcxGridDBColumn;
    gvScorecardsID: TcxGridDBColumn;
    gvScorecardsJobnum: TcxGridDBColumn;
    gvScorecardsPart: TcxGridDBColumn;
    gvScorecardsJob_Name: TcxGridDBColumn;
    gvScorecardsSales_Initial: TcxGridDBColumn;
    gvScorecardsType: TcxGridDBColumn;
    gvScorecardsMissing_Items: TcxGridDBColumn;
    gvScorecardsMissing_Comments: TcxGridDBColumn;
    gvScorecardsMissing_Reasons: TcxGridDBColumn;
    gvScorecardsCompleteDate: TcxGridDBColumn;
    gvResultsWOwoShipped: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvResultsWOwoLinktoPDFGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure gvResultsWOEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvResultsWODblClick(Sender: TObject);

  private
    { Private declarations }
  public
    { Public declarations }
    sJobID, sWONum, sJobNum : String;
  end;

var
  frmResultsWO: TfrmResultsWO;

implementation
uses udmJobSearch, ufrmWODataEntry, uGasBinder, uGridOperations;
{$R *.dfm}

procedure TfrmResultsWO.FormCreate(Sender: TObject);
begin
     FormRev := '0.1a';
  inherited;

end;

procedure TfrmResultsWO.FormShow(Sender: TObject);
begin
  inherited;

  with dmJobsearch.qryWOJobInfo do begin
    Close;
    Parameters.ParamByName('sJobNum').Value := sJobNum;
    Open;
  end;

  with dmJobSearch.qryResultsWO do begin
    Close;
    Parameters.ParamByName('sJobNum').Value := sJobNum;
    Open;
  end;

  with dmJobSearch.qryScorecards do begin
    Close;
    Parameters.ParamByName('sJobNum').Value := sJobNum;
    Open;
  end;

  SaveGridToRegistry(gvResultsWO);
end;

procedure TfrmResultsWO.gvResultsWODblClick(Sender: TObject);
var  iRecordID : Integer;
      sWONum, sAction : String;
begin
  inherited;

  try
    if frmWODataEntry = nil then
      Application.CreateForm(TfrmWODataEntry, frmWODataEntry);

    with frmWODataEntry do begin
    iRecordID   := gvResultsWO.Controller.SelectedRecords[0].RecordIndex;
    sWONum      := gvResultsWO.DataController.GetValue(iRecordID, gvResultsWOwonum.Index);
    sJobID      := gvResultsWO.DataController.GetValue(iRecordID, gvResultsWOwoJobID.Index);
    sAction     := 'VIEW';
    frmWODataEntry.ShowModal;
  end;
  finally
//    PCTRefreshButton1.Click;
//    PCTResetGrid1.Click;
    FreeAndNil(frmWODataEntry);
  end;

end;

procedure TfrmResultsWO.gvResultsWOEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
//  if AItem = gvResultsWOwoLinktoPDF then AAllow := True;
end;

procedure TfrmResultsWO.gvResultsWOwoLinktoPDFGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  AText := ExtractFilename(AText);
end;

end.
