unit ufrmJobs;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinsCore, dxSkinBlack, dxSkinBlue,
  dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy,
  dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky,
  dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black,
  dxSkinOffice2007Blue, dxSkinOffice2007Green, dxSkinOffice2007Pink,
  dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver,
  dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters,
  dxSkinValentine, dxSkinXmas2008Blue, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCalendar, cxCurrencyEdit, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls, cxGridCustomView,
  cxGrid, ADODB, ExtCtrls, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  ComCtrls, JvExControls, JvGradient, StrUtils;

type
  TfrmJobs = class(TPCTSecureForm)
    qryMfgQuantities: TADODataSet;
    dsMfgQuantities: TDataSource;
    grd: TcxGrid;
    tv: TcxGridDBTableView;
    tvJobID: TcxGridDBColumn;
    tvJobNum: TcxGridDBColumn;
    tvPart: TcxGridDBColumn;
    tvSales_Class: TcxGridDBColumn;
    tvOrders: TcxGridDBColumn;
    tvNum_of_Cabs: TcxGridDBColumn;
    tvConstruction_Type: TcxGridDBColumn;
    tvContractor: TcxGridDBColumn;
    tvJob_Name: TcxGridDBColumn;
    tvBuyer: TcxGridDBColumn;
    tvOwner: TcxGridDBColumn;
    tvJob_Location: TcxGridDBColumn;
    tvFinalized_Sales: TcxGridDBColumn;
    tvFinalized_Sales_Amount: TcxGridDBColumn;
    tvCommitted_Delivery_Date: TcxGridDBColumn;
    tvSite_Ready_Date: TcxGridDBColumn;
    tvMfg_Start: TcxGridDBColumn;
    tvPercent_Complete_of_Job: TcxGridDBColumn;
    tvCustom_LF: TcxGridDBColumn;
    tvProduction_LF: TcxGridDBColumn;
    tvTotal_LF: TcxGridDBColumn;
    tvRaisedPanels: TcxGridDBColumn;
    tvSheetCount: TcxGridDBColumn;
    tvSheetCount2: TcxGridDBColumn;
    tvPullOutShelves: TcxGridDBColumn;
    tvDrawerBoxes: TcxGridDBColumn;
    tvDadoDrawerBoxes: TcxGridDBColumn;
    tvDovetailDrawers: TcxGridDBColumn;
    tvNonDovetailDrawers: TcxGridDBColumn;
    tvFaceFrames: TcxGridDBColumn;
    tvBeadedOpenings: TcxGridDBColumn;
    tvFluting: TcxGridDBColumn;
    tvQuarterPanels: TcxGridDBColumn;
    tvShakerPanel: TcxGridDBColumn;
    tvAppliedPanels: TcxGridDBColumn;
    tvCorbels: TcxGridDBColumn;
    tvDoors: TcxGridDBColumn;
    tvDrawerFaces: TcxGridDBColumn;
    tvDoorAndDrawerFaces: TcxGridDBColumn;
    tvDoors_InHouse: TcxGridDBColumn;
    tvDrawerFaces_InHouse: TcxGridDBColumn;
    tvDoorAndDrawerFaces_InHouse: TcxGridDBColumn;
    tvDoorDrawerSlabBPNFFB: TcxGridDBColumn;
    tvDoorDrawerSlabBPNFFBCorbels: TcxGridDBColumn;
    tvTotalLF_Frameless: TcxGridDBColumn;
    tvShelves: TcxGridDBColumn;
    tvTK_Platforms: TcxGridDBColumn;
    tvNum_of_cabs_grey: TcxGridDBColumn;
    tvNum_of_cabs_yellow: TcxGridDBColumn;
    tvSheetCountShelves: TcxGridDBColumn;
    tvEdgeband_Grey: TcxGridDBColumn;
    tvEdgeband_yellow: TcxGridDBColumn;
    tvBrentwoodPanels: TcxGridDBColumn;
    tvAMPanels: TcxGridDBColumn;
    tvAMPanelsApplied: TcxGridDBColumn;
    tvPanelAppliedMolding: TcxGridDBColumn;
    tvAppliedSlabs: TcxGridDBColumn;
    tvBPN_FFB: TcxGridDBColumn;
    tvWallFillers: TcxGridDBColumn;
    tvLoggedInDate: TcxGridDBColumn;
    tvLoggedInBy: TcxGridDBColumn;
    tvLastUpdatedDate: TcxGridDBColumn;
    tvLastUpdatedBy: TcxGridDBColumn;
    tvWeekDays: TcxGridDBColumn;
    tvNumOfLoosePanels: TcxGridDBColumn;
    lv: TcxGridLevel;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure tvDblClick(Sender: TObject);
    procedure tvOrdersStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      out AStyle: TcxStyle);
    procedure tvConstruction_TypeStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
  private
    { Private declarations }
    function VarNullToString(varValue: Variant):String;
  public
    { Public declarations }
  end;

var
  frmJobs: TfrmJobs;

implementation

uses udmPartsQtyDataEntry, ufrmPartsQtyDataEntry;

{$R *.dfm}

procedure TfrmJobs.FormCreate(Sender: TObject);
begin
  inherited;
  FormRev := '0.0a';
end;

procedure TfrmJobs.FormShow(Sender: TObject);
begin
  inherited;
  qryMfgQuantities.Close;
  qryMfgQuantities.Open;

  pctSecureStatusBar.Panels[2].Text := 'gasBinder: '+dmPartsQtyDataEntry.sServer;

  TcxGridDBTableView(grd.FocusedView).ViewData.Expand(True);
end;

procedure TfrmJobs.tvConstruction_TypeStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; out AStyle: TcxStyle);
var
  sConstructionType : String;
begin
  inherited;
  sConstructionType := VarNullToString((ARecord.Values[tvConstruction_Type.Index]));
  if AnsiContainsText(sConstructionType, 'frameless') then AStyle := dmPartsQtyDataEntry.styYellow;  //yellow
  if AnsiContainsText(sConstructionType, 'samples') then AStyle := dmPartsQtyDataEntry.styRed;  //red
end;

procedure TfrmJobs.tvDblClick(Sender: TObject);
var
  iRecordID : Integer;
begin
  inherited;
  iRecordID  := tv.Controller.SelectedRecords[0].RecordIndex;
  try
    if frmPartsQtyDataEntry = nil then Application.CreateForm(TfrmPartsQtyDataEntry, frmPartsQtyDataEntry);
    with frmPartsQtyDataEntry do
    begin
      frmPartsQtyDataEntry.JobID := tv.DataController.GetValue(iRecordID, tvJobID.Index);
      frmPartsQtyDataEntry.ShowModal;
    end;
  finally
    FreeAndNil(frmPartsQtyDataEntry);
  end;
end;

procedure TfrmJobs.tvOrdersStylesGetContentStyle(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
  out AStyle: TcxStyle);
begin
  inherited;
  if (ARecord.Values[tvWeekDays.Index]) = 'Monday' then  AStyle := dmPartsQtyDataEntry.styMonday;
  if (ARecord.Values[tvWeekDays.Index]) = 'Tuesday' then  AStyle := dmPartsQtyDataEntry.styTuesday;
  if (ARecord.Values[tvWeekDays.Index]) = 'Wednesday' then  AStyle := dmPartsQtyDataEntry.styWednesday;
  if (ARecord.Values[tvWeekDays.Index]) = 'Thursday' then  AStyle := dmPartsQtyDataEntry.styThursday;
  if (ARecord.Values[tvWeekDays.Index]) = 'Friday' then  AStyle := dmPartsQtyDataEntry.styFriday;
  if (ARecord.Values[tvWeekDays.Index]) = 'Saturday' then  AStyle := dmPartsQtyDataEntry.stySaturday;
end;

function TfrmJobs.VarNullToString(varValue: Variant): String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.
