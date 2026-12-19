unit ufrmJobSummary;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, dxSkinBlack,
  dxSkinBlue, dxSkinCaramel, dxSkinCoffee, dxSkinDarkRoom, dxSkinDarkSide,
  dxSkinFoggy, dxSkinGlassOceans, dxSkiniMaginary, dxSkinLilian,
  dxSkinLiquidSky, dxSkinLondonLiquidSky, dxSkinMcSkin, dxSkinMoneyTwins,
  dxSkinOffice2007Black, dxSkinOffice2007Blue, dxSkinOffice2007Green,
  dxSkinOffice2007Pink, dxSkinOffice2007Silver, dxSkinPumpkin, dxSkinSeven,
  dxSkinSharp, dxSkinSilver, dxSkinSpringTime, dxSkinStardust, dxSkinSummer2008,
  dxSkinsDefaultPainters, dxSkinValentine, dxSkinXmas2008Blue, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxDBEdit, cxTextEdit, cxControls, cxContainer,
  cxEdit, cxLabel, StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  ToolWin, cxStyles, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxCurrencyEdit;

type
  TfrmJobSummary = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton2: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    Label15: TLabel;
    Label1: TLabel;
    Label2: TLabel;
    Label5: TLabel;
    lblJobnum: TcxLabel;
    edJobnum: TcxDBTextEdit;
    lblPart: TcxLabel;
    lblSalesRep: TcxLabel;
    edSalesRep: TcxDBTextEdit;
    lblContractor: TcxLabel;
    edContractor: TcxDBTextEdit;
    lblJobName: TcxLabel;
    edJobName: TcxDBTextEdit;
    lblJobLocation: TcxLabel;
    edJobLocation: TcxDBTextEdit;
    edPart: TcxDBTextEdit;
    edShopHours: TcxDBTextEdit;
    edStartDate: TcxDBDateEdit;
    edOrder: TcxDBTextEdit;
    edCutDate: TcxDBDateEdit;
    Label6: TLabel;
    edClosedByMfg: TcxDBDateEdit;
    Label3: TLabel;
    edMfgDays: TcxDBTextEdit;
    Label4: TLabel;
    edCompleteDate: TcxDBDateEdit;
    pnlJobSummary: TJvCaptionPanel;
    gvJobSummary: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    edPercentJobComplete: TcxDBTextEdit;
    Label7: TLabel;
    gvJobSummaryJobID: TcxGridDBColumn;
    gvJobSummaryMfg_Total_PercentComplete: TcxGridDBColumn;
    gvJobSummaryTotal_PercentComplete: TcxGridDBColumn;
    gvJobSummaryDoorOrder_PercentComplete: TcxGridDBColumn;
    gvJobSummaryJobPrep_PercentComplete: TcxGridDBColumn;
    gvJobSummaryJobEng_PercentComplete: TcxGridDBColumn;
    gvJobSummaryCheckOptimization_PercentComplete: TcxGridDBColumn;
    gvJobSummaryJobReview_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFF_Total_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFF_Cutting_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFF_Kitting_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFF_Assembly_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFF_BeadedOpenings_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFF_ShapeSandRaisedPanels_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFF_CutGlueRaisedPanels_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFF_ShakerPanels_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFF_Flutes_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFF_Corbels_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFF_PulloutShelves_PercentComplete: TcxGridDBColumn;
    gvJobSummaryMil_Total_PercentComplete: TcxGridDBColumn;
    gvJobSummaryMil_SheetGoods_PercentComplete: TcxGridDBColumn;
    gvJobSummaryMil_NailStretchToes_PercentComplete: TcxGridDBColumn;
    gvJobSummaryMil_DrawerCutting_PercentComplete: TcxGridDBColumn;
    gvJobSummaryMil_DrawerDado_PercentComplete: TcxGridDBColumn;
    gvJobSummaryMil_EdgeBand_PercentComplete: TcxGridDBColumn;
    gvJobSummaryNail_Total_PercentComplete: TcxGridDBColumn;
    gvJobSummaryNail_Stacking_PercentComplete: TcxGridDBColumn;
    gvJobSummaryNail_CustomNail_PercentComplete: TcxGridDBColumn;
    gvJobSummaryNail_ProductNail_PercentComplete: TcxGridDBColumn;
    gvJobSummaryNail_Sanding_PercentComplete: TcxGridDBColumn;
    gvJobSummaryNail_PanelEnds_PercentComplete: TcxGridDBColumn;
    gvJobSummaryCDR_Total_PercentComplete: TcxGridDBColumn;
    gvJobSummaryCDR_DoorReceive_PercentComplete: TcxGridDBColumn;
    gvJobSummaryCDR_DoorBoring_PercentComplete: TcxGridDBColumn;
    gvJobSummaryCDR_DoorSanding_PercentComplete: TcxGridDBColumn;
    gvJobSummaryCDR_CutGluePanels_PercentComplete: TcxGridDBColumn;
    gvJobSummaryCDR_AssembleDetailPanels_PercentComplete: TcxGridDBColumn;
    gvJobSummaryCDR_CustomItems_PercentComplete2: TcxGridDBColumn;
    gvJobSummaryFinish_Total_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFinish_Cabinets_Masking_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFinish_DDP_Towline_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFinish_Moldings_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFinish_DDP_Cleaning_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFinish_Moldings_Cleaning_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFinish_Cabinets_QA_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFinish_DDP_Glazing_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFinish_Moldings_Glazing_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFinish_Cabinets_Glazing_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFinal_Total_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFinal_DrawerBox_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFinal_DrawerFaceSlide_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFinal_DrawerInstall_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFinal_SpecialHardware_PercentComplete: TcxGridDBColumn;
    gvJobSummaryFinal_FinalInspection_PercentComplete: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure gvJobSummaryMfg_Total_PercentCompleteGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure edPercentJobCompletePropertiesEditValueChanged(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sJobID : String;
  end;

var
  frmJobSummary: TfrmJobSummary;

implementation
uses udmMfgQuantities, ufrmMfgQuantities;

{$R *.dfm}


procedure TfrmJobSummary.btnCancelClick(Sender: TObject);
begin
  inherited;
     btnPost.Enabled     := True;
     btnCancel.Enabled   := True;
end;

procedure TfrmJobSummary.btnPostClick(Sender: TObject);
begin
  inherited;
     Toolbar1.SetFocus;
     with dmMfgQuantities.qryJobSummary do begin
       Post;
     end;
     btnPost.Enabled := False;
     btnCancel.Enabled := False;
end;

procedure TfrmJobSummary.edPercentJobCompletePropertiesEditValueChanged(
  Sender: TObject);
begin
  inherited;
  btnPost.Enabled := True;
  btnCancel.Enabled := True;
end;

procedure TfrmJobSummary.FormCreate(Sender: TObject);
begin
  FormRev := '0.0i';
  inherited;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmJobSummary.FormShow(Sender: TObject);
begin
  inherited;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;

     Toolbar1.SetFocus;

     with dmMfgQuantities.qryJobSummary do begin
     Close;
     Sql.Clear;
     Sql.Add('SELECT * FROM MfgMainSchedulingView ');
     Sql.Add('WHERE ID = ''' + sJobID + ''' ');
     Open;
     end;

     with dmMfgQuantities.qryJobSummaryGrid do begin
     Close;
     Sql.Clear;
     Sql.Add('SELECT * FROM Mfg_Job_Overview ');
     Sql.Add('WHERE JobID = ''' + sJobID + ''' ');
     Open;
     end;

end;

procedure TfrmJobSummary.gvJobSummaryMfg_Total_PercentCompleteGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if (AText <> NULL) AND (AText <> '') then  begin
    AText := FloatToStr(StrToFloatDef(AText,0) * 100);
    AText := AText + '%';
  end;
end;

end.
