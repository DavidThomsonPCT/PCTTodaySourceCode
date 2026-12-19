unit ufrmSalesKPI;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, Vcl.AppEvnts, cxCurrencyEdit,
  cxTextEdit, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, dxPScxCommon,
  PCTPageSetup, PCTPrintPreview, PCTPrint, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, cxCalendar, Vcl.StdCtrls, cxGridExportLink,
  Data.Win.ADODB, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  dxBarBuiltInMenu, cxGridCustomPopupMenu, cxGridPopupMenu, System.ImageList,
  Vcl.ImgList, cxImageList, cxDateUtils, System.DateUtils, cxVariants,
  System.Types, dxUIAClasses, DBAdvSmoothComboBox, AdvSmoothListBox,
  AdvSmoothComboBox, cxContainer, cxLabel, AdvSmoothButton, cxButtons,
  cxMaskEdit, cxDropDownEdit, cxDBEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, System.Actions, Vcl.ActnList;

type
  TfrmSalesKPI = class(TPCTSecureForm)
    dsSalesReps: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    qrySalesReps: TFDQuery;
    Panel1: TPanel;
    cxLabel1: TcxLabel;
    cxLabel2: TcxLabel;
    cxLabel3: TcxLabel;
    cxLabel4: TcxLabel;
    cxLabel5: TcxLabel;
    qryYears: TFDQuery;
    dsYears: TDataSource;
    qryDates: TFDQuery;
    dsDates: TDataSource;
    btnSalesRepCabinetsPerformance: TcxButton;
    cbSalesRep: TcxLookupComboBox;
    cbYears: TcxLookupComboBox;
    cbDates: TcxLookupComboBox;
    btnSalesRepAppliancePerformance: TcxButton;
    btnTeamCabinetsPerformance: TcxButton;
    btnTeamAppliancePerformance: TcxButton;
    btnGreen: TcxButton;
    btnCloseRatio: TcxButton;
    btnRework: TcxButton;
    ActionList1: TActionList;
    acIndCabinets: TAction;
    acIndAppliance: TAction;
    acTeamCabinets: TAction;
    acTeamAppliance: TAction;
    acCloseRatio: TAction;
    acRework: TAction;
    acGreen: TAction;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure DBAdvSmoothComboBox3ItemDraw(Sender: TObject; Canvas: TCanvas;
      itemindex: Integer; itemrect: TRect; var defaultdraw: Boolean);
    procedure cbDatesPropertiesChange(Sender: TObject);
    procedure acIndCabinetsExecute(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acIndApplianceExecute(Sender: TObject);
    procedure acTeamCabinetsExecute(Sender: TObject);
    procedure cbSalesRepPropertiesChange(Sender: TObject);
    procedure acTeamApplianceExecute(Sender: TObject);
    procedure acCloseRatioExecute(Sender: TObject);
    procedure acReworkExecute(Sender: TObject);
    procedure acGreenExecute(Sender: TObject);
  private
    FSalesRep, FRepName: String;
    FDate: TDateTime;
    procedure GetData;
    function ExtractDateFromText(const AText: string): TDateTime;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSalesKPI: TfrmSalesKPI;

implementation

uses uGasBinder, udmSalesKPI, ufrmSalesRepCabinetMonthly, ufrmSalesRepApplianceMonthly,
  ufrmTeamCabinetPerformance, ufrmTeamAppliancePerformance, ufrmGreenFolderComplete,
  ufrmCloseRatio, ufrmRework, ufrmSalesRepCabinetQuarter, ufrmSalesRepApplianceQuarter;

{$R *.dfm}

procedure TfrmSalesKPI.acCloseRatioExecute(Sender: TObject);
var
  frmCloseRatio: TfrmCloseRatio;
begin
  inherited;
  frmCloseRatio := TfrmCloseRatio.Create(Self);
  try
    frmCloseRatio.ReportDate := FDate;
    frmCloseRatio.ShowModal;
  finally
    frmCloseRatio.Release;
  end;
end;

procedure TfrmSalesKPI.acGreenExecute(Sender: TObject);
var
  frmGreenFolderComplete: TfrmGreenFolderComplete;
begin
  inherited;
  frmGreenFolderComplete := TfrmGreenFolderComplete.Create(Self);
  try
    frmGreenFolderComplete.ReportDate := FDate;
    frmGreenFolderComplete.ShowModal;
  finally
    frmGreenFolderComplete.Release;
  end;
end;

procedure TfrmSalesKPI.acIndApplianceExecute(Sender: TObject);
var
  frmSalesRepApplianceMonthly: TfrmSalesRepApplianceMonthly;
  frmSalesRepApplianceQuarter: TfrmSalesRepApplianceQuarter;
begin
  inherited;
  if ContainsText(cbDates.Text,'Quarter') then
  begin
    frmSalesRepApplianceQuarter := TfrmSalesRepApplianceQuarter.Create(self);
    try
      frmSalesRepApplianceQuarter.SalesRep := FSalesRep;
      frmSalesRepApplianceQuarter.RepName := FRepName;
      frmSalesRepApplianceQuarter.ReportDate := FDate;
      frmSalesRepApplianceQuarter.ShowModal;
    finally
      frmSalesRepApplianceQuarter.Release;
    end;
  end
  else
  begin
    frmSalesRepApplianceMonthly := TfrmSalesRepApplianceMonthly.Create(self);
    try
      frmSalesRepApplianceMonthly.SalesRep := FSalesRep;
      frmSalesRepApplianceMonthly.RepName := FRepName;
      frmSalesRepApplianceMonthly.ReportDate := FDate;
      frmSalesRepApplianceMonthly.ShowModal;
    finally
      frmSalesRepApplianceMonthly.Release;
    end;
  end;
end;

procedure TfrmSalesKPI.acIndCabinetsExecute(Sender: TObject);
var
  frmSalesRepCabinetMonthly: TfrmSalesRepCabinetMonthly;
  frmSalesRepCabinetQuarter: TfrmSalesRepCabinetQuarter;
begin
  inherited;
  if ContainsText(cbDates.Text,'Quarter') then
  begin
  frmSalesRepCabinetQuarter := TfrmSalesRepCabinetQuarter.Create(self);
    try
      frmSalesRepCabinetQuarter.SalesRep := FSalesRep;
      frmSalesRepCabinetQuarter.RepName := FRepName;
      frmSalesRepCabinetQuarter.ReportDate := FDate;
      frmSalesRepCabinetQuarter.ShowModal;
    finally
      frmSalesRepCabinetQuarter.Release;
    end;
  end
  else
  begin
    frmSalesRepCabinetMonthly := TfrmSalesRepCabinetMonthly.Create(self);
    try
      frmSalesRepCabinetMonthly.SalesRep := FSalesRep;
      frmSalesRepCabinetMonthly.RepName := FRepName;
      frmSalesRepCabinetMonthly.ReportDate := FDate;
      frmSalesRepCabinetMonthly.ShowModal;
    finally
      frmSalesRepCabinetMonthly.Release;
    end;
  end;
end;

procedure TfrmSalesKPI.acReworkExecute(Sender: TObject);
var
  frmRework: TfrmRework;
begin
  inherited;
  frmRework := TfrmRework.Create(self);
  try
    frmRework.ReportDate := FDate;
    frmRework.ShowModal;
  finally
    frmRework.Release;
  end;
end;

procedure TfrmSalesKPI.acTeamApplianceExecute(Sender: TObject);
var
  frmTeamAppliancePerformance: TfrmTeamAppliancePerformance;
begin
  inherited;
  frmTeamAppliancePerformance := TfrmTeamAppliancePerformance.Create(self);
  try
    frmTeamAppliancePerformance.ReportDate := FDate;
    frmTeamAppliancePerformance.ShowModal;
  finally
    frmTeamAppliancePerformance.Release;
  end;
end;

procedure TfrmSalesKPI.acTeamCabinetsExecute(Sender: TObject);
var
  frmTeamCabinetPerformance: TfrmTeamCabinetPerformance;
begin
  inherited;
  frmTeamCabinetPerformance := TfrmTeamCabinetPerformance.Create(self);
  try
    frmTeamCabinetPerformance.ReportDate := FDate;
    frmTeamCabinetPerformance.Quarter := ContainsText(cbDates.Text,'Quarter');
    frmTeamCabinetPerformance.ShowModal;
  finally
    frmTeamCabinetPerformance.Release;
  end;
end;

procedure TfrmSalesKPI.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acIndCabinets.Enabled := (cbSalesRep.ItemIndex <> -1 ) and (cbYears.ItemIndex <> -1) and (cbDates.ItemIndex <> -1);
  acIndAppliance.Enabled := acIndCabinets.Enabled;

  acTeamCabinets.Enabled := (cbYears.ItemIndex <> -1) and (cbDates.ItemIndex <> -1);
  acTeamAppliance.Enabled := acTeamCabinets.Enabled;

  acCloseRatio.Enabled := acTeamCabinets.Enabled;
  acRework.Enabled := acTeamCabinets.Enabled;
  acGreen.Enabled := acTeamCabinets.Enabled;
end;

procedure TfrmSalesKPI.cbDatesPropertiesChange(Sender: TObject);
begin
  inherited;
//  FDate := qryDates.FieldByName('DateValue').AsDateTime;
  FDate := ExtractDateFromText(cbDates.Text);
end;

procedure TfrmSalesKPI.cbSalesRepPropertiesChange(Sender: TObject);
begin
  inherited;
  FSalesRep := qrySalesReps.FieldByName('SalesRep').AsString;
  FRepName := qrySalesReps.FieldByName('Name').AsString;
end;

procedure TfrmSalesKPI.DBAdvSmoothComboBox3ItemDraw(Sender: TObject;
  Canvas: TCanvas; itemindex: Integer; itemrect: TRect;
  var defaultdraw: Boolean);
var
  Item: TAdvSmoothListBoxItem;
  S: string;
begin
  Item := Sender as TAdvSmoothListBoxItem;

  S := Item.Caption;

  defaultdraw := False;
  Canvas.FillRect(itemrect);

  if ContainsText(S, 'month') then
    Canvas.Font.Style := [fsBold]
  else
    Canvas.Font.Style := [];

  Canvas.TextOut(itemrect.Left + 4, itemrect.Top + 2, S);
end;

function TfrmSalesKPI.ExtractDateFromText(const AText: string): TDateTime;
var
  DateText: string;
begin
  DateText := Trim(Copy(AText, Pos(':', AText) + 1, MaxInt));

  if not TryStrToDate(DateText, Result) then
    raise EConvertError.CreateFmt('Unable to extract a valid date from "%s"', [AText]);
end;

procedure TfrmSalesKPI.FormCreate(Sender: TObject);
begin
  FormRev := '1.0m';
  inherited;
end;

procedure TfrmSalesKPI.FormShow(Sender: TObject);
begin
  inherited;
  GetData;
end;

procedure TfrmSalesKPI.GetData;
begin
  qrySalesReps.Close;
  qrySalesReps.Open();

  qryYears.Close;
  qryYears.Open();
  if qryYears.RecordCount > 0  then cbYears.ItemIndex := 0;


  qryDates.Close;
  qryDates.Open();
  if qryDates.RecordCount > 0  then cbYears.ItemIndex := 0;
end;

end.


