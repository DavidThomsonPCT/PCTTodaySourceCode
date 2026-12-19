unit ufrmBuilderProgram;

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
  System.Types, dxUIAClasses, cxButtonEdit, dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmBuilderProgram = class(TPCTSecureForm)
    tvBuilderProgram: TcxGridDBTableView;
    lvBuilderProgram: TcxGridLevel;
    grdBuilderProgram: TcxGrid;
    dsProgram: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    ToolButton3: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton2: TToolButton;
    btnExcel: TToolButton;
    SaveDialog1: TSaveDialog;
    qryProgram: TFDQuery;
    MainMenu1: TMainMenu;
    Modules1: TMenuItem;
    SimpleMaintenance1: TMenuItem;
    pmPeriod: TPopupMenu;
    GroupByDayMeet: TMenuItem;
    GroupByWeekMeet: TMenuItem;
    GroupByMonthMeet: TMenuItem;
    GroupByQuarterMeet: TMenuItem;
    GroupYearMeet: TMenuItem;
    MenuItem1: TMenuItem;
    Clear1: TMenuItem;
    cxGridPopupMenu1: TcxGridPopupMenu;
    tvBuilderProgramID: TcxGridDBColumn;
    tvBuilderProgramBuilderID: TcxGridDBColumn;
    tvBuilderProgramName: TcxGridDBColumn;
    tvBuilderProgramProgramName: TcxGridDBColumn;
    tvBuilderProgramBuilderOptions: TcxGridDBColumn;
    cmdCopyOptionsChoices: TFDCommand;
    updProgramID: TFDCommand;
    BuilderWoodFinishandDoorStyles1: TMenuItem;
    tvBuilderProgramInActiveDate: TcxGridDBColumn;
    tvBuilderProgramInActiveBy: TcxGridDBColumn;
    btnNewBuilderProgram: TButton;
    tvBuilderProgramProjectOptions: TcxGridDBColumn;
    tvBuilderProgramProjectID: TcxGridDBColumn;
    tvBuilderProgramProjectName: TcxGridDBColumn;
    qryBuilderProgram: TFDQuery;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvBuilderProgramEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvBuilderProgramCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnExcelClick(Sender: TObject);
    procedure BuilderWoodFinishandDoorStyles1Click(Sender: TObject);
    procedure btnNewBuilderProgramClick(Sender: TObject);
    procedure tvBuilderProgramCellDblClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvBuilderProgramBuilderOptionsGetCellHint(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      ACellViewInfo: TcxGridTableDataCellViewInfo; const AMousePos: TPoint;
      var AHintText: TCaption; var AIsHintMultiLine: Boolean;
      var AHintTextRect: TRect);
    procedure tvBuilderProgramProjectOptionsGetCellHint(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      ACellViewInfo: TcxGridTableDataCellViewInfo; const AMousePos: TPoint;
      var AHintText: TCaption; var AIsHintMultiLine: Boolean;
      var AHintTextRect: TRect);
  private
    FBuilderID: integer;
    procedure GetData;
    { Private declarations }
  public
    { Public declarations }
    property BuilderID: integer read FBuilderID write FBuilderID;
  end;

var
  frmBuilderProgram: TfrmBuilderProgram;

implementation

uses uGasBinder, ufrmBuilderProgramDEF, uGridOperations, udmBuilderProgram,
  ufrmBuilderWoodFinishDoorStyleDEF, ufrmProjectProgramDEF, ufrmBuilderOptionsDEF;

{$R *.dfm}

procedure TfrmBuilderProgram.btnExcelClick(Sender: TObject);
begin
  inherited;
  if SaveDialog1.Execute then
  begin
    ExportGridToExcel(SaveDialog1.FileName, grdBuilderProgram, False, True, True, 'xls');
  end;
end;

procedure TfrmBuilderProgram.btnNewBuilderProgramClick(Sender: TObject);
var
  frmBuilderProgramDEF : TfrmBuilderProgramDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmBuilderProgramDEF := TfrmBuilderProgramDEF.Create(self);
  try
    frmBuilderProgramDEF.ProgramID := 0;
    frmBuilderProgramDEF.UserID := gasBinder.UserID;
    frmBuilderProgramDEF.ShowModal;
  finally
    frmBuilderProgramDEF.Release;
    GetData;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmBuilderProgram.BuilderWoodFinishandDoorStyles1Click(
  Sender: TObject);
var
  frmBuilderWoodFinishDoorStyleDEF: TfrmBuilderWoodFinishDoorStyleDEF;
  sBuilderID: String;
  iRecordID : integer;
begin
  inherited;
  if tvBuilderProgram.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvBuilderProgram.Controller.SelectedRecords[0].RecordIndex;
  sBuilderID := tvBuilderProgram.DataController.GetValue(iRecordID, tvBuilderProgramBuilderID.Index);

  frmBuilderWoodFinishDoorStyleDEF := TfrmBuilderWoodFinishDoorStyleDEF.Create(self);
  try
    frmBuilderWoodFinishDoorStyleDEF.BuilderID := StrToIntDef(sBuilderID,0);
    frmBuilderWoodFinishDoorStyleDEF.ShowModal;
  finally
    frmBuilderWoodFinishDoorStyleDEF.Release;
  end;
end;

procedure TfrmBuilderProgram.FormCreate(Sender: TObject);
begin
  FormRev := '1.0s';
  inherited;
  TdxVisualRefinements.Reset;
end;

procedure TfrmBuilderProgram.FormShow(Sender: TObject);
begin
  inherited;

  tvBuilderProgram.DataController.Filter.BeginUpdate;
  try
    tvBuilderProgram.DataController.Filter.Root.Clear;
    tvBuilderProgram.DataController.Filter.Root.AddItem
          (tvBuilderProgramInActiveDate, foEqual, NULL, 'Active');
  finally
    tvBuilderProgram.DataController.Filter.Active := True;
    tvBuilderProgram.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvBuilderProgram);
  GetData;
end;

procedure TfrmBuilderProgram.GetData;
begin
  if FBuilderID = 0 then
  begin
    dsProgram.DataSet := qryProgram;
    qryProgram.Close;
    qryProgram.Open;
  end
  else
  begin
    dsProgram.DataSet := qryBuilderProgram;
    qryBuilderProgram.Close;
    qryBuilderProgram.ParamByName('BuilderID').AsInteger := FBuilderID;
    qryBuilderProgram.Open;
  end;
  btnExpandAll.Click;
end;

procedure TfrmBuilderProgram.tvBuilderProgramBuilderOptionsGetCellHint(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  ACellViewInfo: TcxGridTableDataCellViewInfo; const AMousePos: TPoint;
  var AHintText: TCaption; var AIsHintMultiLine: Boolean;
  var AHintTextRect: TRect);
begin
  inherited;
  AHintText := 'Double Click to'+CHR(10)+'Edit Builder Options';
end;

procedure TfrmBuilderProgram.tvBuilderProgramCellDblClick(
  Sender: TcxCustomGridTableView; ACellViewInfo: TcxGridTableDataCellViewInfo;
  AButton: TMouseButton; AShift: TShiftState; var AHandled: Boolean);
var
  iRecordID : Integer;
  APoint: TPoint;
  AColumn: TcxGridDBColumn;
  AHitTest: TcxCustomGridHitTest;
  sProgramID, sProjectID: String;
  frmBuilderOptionsDEF : TfrmBuilderOptionsDEF;
  frmProjectProgramDEF: TfrmProjectProgramDEF;
begin
  inherited;
  if tvBuilderProgram.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvBuilderProgram.Controller.SelectedRecords[0].RecordIndex;
  sProgramID := VarToStr(tvBuilderProgram.DataController.GetValue(iRecordID, tvBuilderProgramID.Index));
  sProjectID := VarToStr(tvBuilderProgram.DataController.GetValue(iRecordID, tvBuilderProgramProjectID.Index));
  Screen.Cursor := crSQLWait;

  try
    APoint := GetMouseCursorPos;
    APoint := Sender.Site.ScreenToClient((APoint));
    AHitTest := Sender.Site.ViewInfo.GetHitTest(APoint);

    if AHitTest is TcxGridRecordHitTest then
    begin
      AColumn := TcxGridRecordCellHitTest(AHitTest).Item as TcxGridDBColumn;
      if AColumn.DataBinding.FieldName = 'BuilderOptions' then
      begin
        frmBuilderOptionsDEF := TfrmBuilderOptionsDEF.Create(self);
        try
          frmBuilderOptionsDEF.ProgramID := StrToIntDef(sProgramID,0);
          frmBuilderOptionsDEF.UserID := gasBinder.UserID;
          frmBuilderOptionsDEF.ShowModal;
        finally
          frmBuilderOptionsDEF.Release;
        end;
      end
      else
      if AColumn.DataBinding.FieldName = 'ProjectOptions' then
      begin
        frmProjectProgramDEF := TfrmProjectProgramDEF.Create(Self);
        try
          frmProjectProgramDEF.ProgramID := StrToIntDef(sProgramID,0);
          frmProjectProgramDEF.ProjectID := StrToIntDef(sProjectID,0);
          frmProjectProgramDEF.UserID := gasBinder.UserID;
          frmProjectProgramDEF.ShowModal;
        finally
          frmProjectProgramDEF.Release;
        end;
      end;
    end;
  finally
    GetData;
    tvBuilderProgram.DataController.Search.Locate(tvBuilderProgramProjectID.Index, sProjectID);
    btnExpandAll.Click;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmBuilderProgram.tvBuilderProgramCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmBuilderProgram.tvBuilderProgramEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

procedure TfrmBuilderProgram.tvBuilderProgramProjectOptionsGetCellHint(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  ACellViewInfo: TcxGridTableDataCellViewInfo; const AMousePos: TPoint;
  var AHintText: TCaption; var AIsHintMultiLine: Boolean;
  var AHintTextRect: TRect);
begin
  inherited;
  AHintText := 'Double Click to'+CHR(10)+'Edit Project Options';
end;

end.


