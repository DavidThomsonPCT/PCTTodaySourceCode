unit ufrmTaskRanges;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, ADODB, cxControls, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridLevel, cxGrid, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, ToolWin, cxTextEdit,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxPC, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmTaskRanges = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton4: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton5: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton2: TToolButton;
    cxGrid1: TcxGrid;
    cxGrid1Level1: TcxGridLevel;
    gvTaskRanges: TcxGridDBTableView;
    gvTaskRangesDepartment: TcxGridDBColumn;
    gvTaskRangesTask: TcxGridDBColumn;
    gvTaskRangesStartRange: TcxGridDBColumn;
    gvTaskRangesEndRange: TcxGridDBColumn;
    gvTaskRangesLate: TcxGridDBColumn;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvTaskRangesLaborID: TcxGridDBColumn;
    gvTaskRangesTask_Type: TcxGridDBColumn;
    gvDailyTaskRanges: TcxGridDBTableView;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvTaskRangesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure gvTaskRangesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    sHours, sDoorsV, sDrawersV : String; iDays, iDays2 : Integer;
  end;

var
  frmTaskRanges: TfrmTaskRanges;

implementation
uses udmMfgQuantities;

{$R *.dfm}

procedure TfrmTaskRanges.FormClose(Sender: TObject; var Action: TCloseAction);
var sSql : String; vDoors, vDrawers : Variant;
begin
  inherited;
     //UPDATE END RANGES FOR ALL TASKS Except for Load Jobs
     dmMfgQuantities.ADOCommand1.CommandText := 'UPDATE Manuf_Reference_Labor SET EndRange = StartRange + '''+sHours+''', LateRange = StartRange - 4 WHERE ((Department not like ''Load Jobs'') OR (Department not like ''Engineering'')) ';
     dmMfgQuantities.ADOCommand1.Execute;

//     //find Start Dates for Load Jobs: Doors/Drawers Due
//     with dmMfgQuantities.qrySearch do begin
//       Close;
//       sql.Clear;
//       sql.Add('SELECT * FROM Manuf_Reference_Labor WHERE Department like ''Load Jobs'' ORDER BY LaborID ');
//       Open;
//       First;
//       iDays    := FieldValues['StartRange'];
//       Next;
//       iDays2   := FieldValues['StartRange'];
//     end;
//
//
//
//
//     sSql := ' UPDATE Calendar SET DoorsDue  =  (SELECT TOP (1)Date From Calendar_Workday_View WHERE (Calendar_Workday_View.Date = Calendar.CalendarDays + ('+VarToStr(vDoors)+') ))';
////     sSql := sSql + ' WHERE CalendarDays >= ''1/1/2012'' ';
//     dmMfgQuantities.ADOCommand1.CommandText := sSql;
//     dmMfgQuantities.ADOCommand1.Execute;



end;

procedure TfrmTaskRanges.FormCreate(Sender: TObject);
begin
  FormRev := '1.0d';
  inherited;

end;

procedure TfrmTaskRanges.FormShow(Sender: TObject);
begin
  inherited;

     if messagedlg('Do you want to update Task End Ranges based on Mfg Work Hours?',
                  mtConfirmation, [mbYes, mbNo], 0) = mrYes then begin
     dmMfgQuantities.ADOCommand1.CommandText := 'UPDATE Manuf_Reference_Labor SET EndRange = StartRange + '''+sHours+''' WHERE ((Department not like ''Load Jobs'') OR (Department not like ''Engineering'')) ';
     dmMfgQuantities.ADOCommand1.Execute;
     end;


     with dmMfgQuantities.qryTaskRangesForm do begin
       Close;
       sql.Clear;
       sql.Add('SELECT * FROM Manuf_Reference_Labor ORDER BY Department ');
       Open;
     end;



end;

procedure TfrmTaskRanges.gvTaskRangesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmTaskRanges.gvTaskRangesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
     AAllow := False;
     if ((AItem =  gvTaskRangesLate) or (AItem = gvTaskRangesStartRange) or (AItem = gvTaskRangesEndRange)) then AAllow := True;
     
end;

end.
