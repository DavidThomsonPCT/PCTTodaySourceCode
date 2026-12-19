unit ufrmDeliverySchedule;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxSkinsCore,  dxSkinscxPCPainter, cxStyles,
  cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB,
  cxDBData, cxTextEdit, cxCalendar, cxCurrencyEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxControls, cxGridCustomView, cxGrid, cxPC, dxPSCore, dxPScxCommon,
  cxGridCustomPopupMenu, cxGridPopupMenu, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, ToolWin, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxBarBuiltInMenu,
  dxScrollbarAnnotations, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmDeliverySchedule = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton4: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    cxGridPopupMenu1: TcxGridPopupMenu;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    cxTabControl1: TcxTabControl;
    grdSchedule: TcxGrid;
    gvCompleteSched: TcxGridDBTableView;
    gvCompleteSchedJobnum: TcxGridDBColumn;
    gvCompleteSchedPart: TcxGridDBColumn;
    gvCompleteSchedContractor: TcxGridDBColumn;
    gvCompleteSchedJob_Name: TcxGridDBColumn;
    gvCompleteSchedJob_Location: TcxGridDBColumn;
    gvCompleteSchedCutDate: TcxGridDBColumn;
    gvCompleteSchedCommitted_Delivery_Date: TcxGridDBColumn;
    gvCompleteSchedPlanned_Install_Date: TcxGridDBColumn;
    gvCompleteSchedLF_Size_Final: TcxGridDBColumn;
    gvCompleteSchedInstallCrew: TcxGridDBColumn;
    gvCompleteSchedSales_Initial: TcxGridDBColumn;
    gvCompleteSchedRegion: TcxGridDBColumn;
    gvCompleteSchedFinish_Type: TcxGridDBColumn;
    gvCompleteSchedInstallComments: TcxGridDBColumn;
    gvCompleteSchedOfficePhone: TcxGridDBColumn;
    gvCompleteSchedCellPhone: TcxGridDBColumn;
    gvCompleteSchedProjectSuper: TcxGridDBColumn;
    gvCompleteSchedPercent_Finish: TcxGridDBColumn;
    gvDelivery: TcxGridDBTableView;
    gvDeliveryJobnum: TcxGridDBColumn;
    gvDeliveryPart: TcxGridDBColumn;
    gvDeliveryContractor: TcxGridDBColumn;
    gvDeliveryJob_Name: TcxGridDBColumn;
    gvDeliveryJob_Location: TcxGridDBColumn;
    gvDeliveryCut_Job: TcxGridDBColumn;
    gvDeliveryPlanned_Install_Date: TcxGridDBColumn;
    gvDeliveryCommitted_Delivery_Date: TcxGridDBColumn;
    gvDeliveryLF_Size_Final: TcxGridDBColumn;
    gvDeliveryInstallCrew: TcxGridDBColumn;
    gvDeliverySales_Initial: TcxGridDBColumn;
    gvDeliveryRegion: TcxGridDBColumn;
    gvDeliveryFinish_Type: TcxGridDBColumn;
    gvDeliveryInstallComments: TcxGridDBColumn;
    gvDeliveryOfficePhone: TcxGridDBColumn;
    gvDeliveryCellPhone: TcxGridDBColumn;
    gvDeliveryProjectSuper: TcxGridDBColumn;
    gvDeliveryPercent_Finish: TcxGridDBColumn;
    gvWillCall: TcxGridDBTableView;
    gvWillCallJobnum: TcxGridDBColumn;
    gvWillCallPart: TcxGridDBColumn;
    gvWillCallContractor: TcxGridDBColumn;
    gvWillCallJob_Name: TcxGridDBColumn;
    gvWillCallJob_Location: TcxGridDBColumn;
    gvWillCallCut_Job: TcxGridDBColumn;
    gvWillCallCommitted_Delivery_Date: TcxGridDBColumn;
    gvWillCallPlanned_Install_Date: TcxGridDBColumn;
    gvWillCallLF_Size_Final: TcxGridDBColumn;
    gvWillCallInstallCrew: TcxGridDBColumn;
    gvWillCallSales_Initial: TcxGridDBColumn;
    gvWillCallRegion: TcxGridDBColumn;
    gvWillCallFinish_Type: TcxGridDBColumn;
    gvWillCallInstallComments: TcxGridDBColumn;
    gvWillCallOfficePhone: TcxGridDBColumn;
    gvWillCallCellPhone: TcxGridDBColumn;
    gvWillCallProjectSuper: TcxGridDBColumn;
    gvWillCallPercent_Finish: TcxGridDBColumn;
    grdScheduleLevel1: TcxGridLevel;
    procedure cxTabControl1Change(Sender: TObject);
    procedure gvCompleteSchedCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure gvWillCallCustomDrawGroupCell(Sender: TcxCustomGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridTableCellViewInfo;
      var ADone: Boolean);
    procedure gvCompleteSchedDataControllerCompare(
      ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
      AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
    procedure gvCompleteSchedPercent_FinishGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDeliverySchedule: TfrmDeliverySchedule;

implementation
uses udmDeliverySchedule, uGridOperations, DateUtils, cxVariants;

{$R *.dfm}

procedure TfrmDeliverySchedule.cxTabControl1Change(Sender: TObject);
begin
  inherited;
  if cxTabControl1.TabIndex = 0 then begin // complete schedule
    grdScheduleLevel1.GridView := gvCompleteSched;
    with dmDeliverySchedule.qryGrid do begin
      sql.Clear;
      sql.Add('Select Jobnum, Part, Contractor, Job_Name, Job_Location, Cut_Job, ');
      sql.Add('Committed_Delivery_Date, Planned_Install_Date, LF_Size_Final, InstallCrew, ');
      sql.Add('Sales_Initial, Region, Finish_Type, InstallComments, OfficePhone, ');
      sql.Add('CellPhone, ProjectSuper,Percent_Finish');
      sql.Add('FROM DataEntryView');
      sql.Add('Where (Committed_Delivery_Date >= ''' + DateTimeToStr(StartOfTheWeek(Date)) + ''')');// AND (Planned_install_Date <> ''1/1/1900'')');
      sql.Add('ORDER BY Jobnum');
      Open;
    end;
  end
  else if cxTabControl1.TabIndex = 1 then begin  // delivery schedule
    grdScheduleLevel1.GridView := gvDelivery;
    with dmDeliverySchedule.qryGrid do begin
      sql.Clear;
       sql.Add('Select Jobnum, Part, Contractor, Job_Name, Job_Location, Cut_Job, ');
      sql.Add('Committed_Delivery_Date, Planned_Install_Date, LF_Size_Final, InstallCrew, ');
      sql.Add('Sales_Initial, Region, Finish_Type, InstallComments, OfficePhone, ');
      sql.Add('CellPhone, ProjectSuper,Percent_Finish');
      sql.Add('FROM DataEntryView');
      sql.Add('Where (Committed_Delivery_Date >= ''' + DateTimeToStr(StartOfTheWeek(Date)) + ''')'); // AND (Planned_install_Date = ''1/1/1900'')');
      sql.Add('AND (job_location <> ''will call'')');
      sql.Add('ORDER BY Jobnum');
      Open;
    end;
  end
  else if cxTabControl1.TabIndex = 2 then begin // will call schedule
    grdScheduleLevel1.GridView := gvWillCall;
    with dmDeliverySchedule.qryGrid do begin
      sql.Clear;
      sql.Add('Select Jobnum, Part, Contractor, Job_Name, Job_Location, Cut_Job, ');
      sql.Add('Committed_Delivery_Date, Planned_Install_Date, LF_Size_Final, InstallCrew, ');
      sql.Add('Sales_Initial, Region, Finish_Type, InstallComments, OfficePhone, ');
      sql.Add('CellPhone, ProjectSuper,Percent_Finish');
      sql.Add('FROM DataEntryView');
      sql.Add('Where (Committed_Delivery_Date >= ''' + DateTimeToStr(StartOfTheWeek(Date)) + ''')'); // AND (Planned_install_Date = ''1/1/1900'')');
      sql.Add('AND (job_location = ''will call'')');
      sql.Add('ORDER BY Jobnum');       
      Open;
    end;
  end;
  SaveGridToRegistry(TcxCustomGridTableView(grdScheduleLevel1.GridView));
end;

procedure TfrmDeliverySchedule.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;
  TdxVisualRefinements.Reset;
  SaveGridToRegistry(TcxCustomGridTableView(gvCompleteSched));
  SaveGridToRegistry(TcxCustomGridTableView(gvDelivery));
  SaveGridToRegistry(TcxCustomGridTableView(gvWillCall));
  Self.WindowState := wsMaximized;
end;

procedure TfrmDeliverySchedule.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;
  cxTabControl1.OnChange(Self);
end;

procedure TfrmDeliverySchedule.gvCompleteSchedCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmDeliverySchedule.gvCompleteSchedDataControllerCompare(
  ADataController: TcxCustomDataController; ARecordIndex1, ARecordIndex2,
  AItemIndex: Integer; const V1, V2: Variant; var Compare: Integer);
var
  AYear, AMonth1, AMonth2, ADay: Word;
begin
  inherited;
    //group records in the same week
    if (TcxGridDBTableView(grdScheduleLevel1.GridView).Items[AItemIndex].Properties is TcxDateEditProperties) and
      (TcxGridDBTableView(grdScheduleLevel1.GridView).Items[AItemIndex].Tag = 1) and (VarType(V1) = VarType(V2)) and (VarType(V1) = varDate) and
      (TcxGridDBTableView(grdScheduleLevel1.GridView).Columns[AItemIndex].GroupIndex >= 0) then begin
      DecodeDate(V1, AYear, AMonth1, ADay);
      DecodeDate(V2, AYear, AMonth2, ADay);
      Compare:= VarCompare(EndOfTheWeek(V1), EndOfTheWeek(V2));
    end
end;

procedure TfrmDeliverySchedule.gvCompleteSchedPercent_FinishGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  inherited;
  if AText <> '' then
    AText := FloatToStr(StrToFloat(AText) * 100) + ' %';
end;

procedure TfrmDeliverySchedule.gvWillCallCustomDrawGroupCell(
  Sender: TcxCustomGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridTableCellViewInfo; var ADone: Boolean);
var I: Integer;
begin
  inherited;
  for I := 0 to TcxGridDBTableView(grdScheduleLevel1.GridView).ItemCount - 1 do begin   // Iterate
    // by week 
    if (Pos(TcxGridDBTableView(grdScheduleLevel1.GridView).Items[I].Caption,AViewInfo.Text) = 1) and
       (TcxGridDBTableView(grdScheduleLevel1.GridView).Items[I].Tag = 1) then begin
      if VarType(AViewInfo.GridRecord.Values[I]) = varDate then begin
        AViewInfo.Text := 'Week ending: ' + DateToStr(EndOfTheWeek(TDateTime(AViewInfo.GridRecord.Values[I])));
      end else
        AViewInfo.Text := 'Week ending: (BLANK) ';
    end 
  end;    // for
end;

end.
