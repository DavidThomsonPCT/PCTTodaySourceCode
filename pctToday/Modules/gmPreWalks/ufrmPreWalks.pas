unit ufrmPreWalks;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxTextEdit, cxCalendar,
  cxCheckBox, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, Vcl.AppEvnts, PCTExpandAll,
  PCTCollapseAll, PCTPageSetup, PCTPrintPreview, PCTPrint, PCTResetGrid,
  PCTRefreshButton, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPSPrVwAdv,
  dxPSPrVwRibbon, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxEditorProducers, dxPScxExtEditorProducers,
  dxPSCore, dxPScxCommon, Vcl.StdCtrls;

type
  TfrmPreWalks = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    qryPreWalks: TADODataSet;
    dsPreWalks: TDataSource;
    ToolButton1: TToolButton;
    tvPreWalks: TcxGridDBTableView;
    lvPreWalks: TcxGridLevel;
    grdPreWalks: TcxGrid;
    tvPreWalksID: TcxGridDBColumn;
    tvPreWalksJobNum: TcxGridDBColumn;
    tvPreWalksDateofPreWalk: TcxGridDBColumn;
    tvPreWalksPreWalkBy: TcxGridDBColumn;
    tvPreWalksIsThisaLivedinHouse: TcxGridDBColumn;
    tvPreWalksSalePerson: TcxGridDBColumn;
    tvPreWalksEmergencyCalls: TcxGridDBColumn;
    tvPreWalksBreakers: TcxGridDBColumn;
    tvPreWalksAreaClear: TcxGridDBColumn;
    tvPreWalksSafetyCones: TcxGridDBColumn;
    tvPreWalksHandRails: TcxGridDBColumn;
    tvPreWalksRestRooms: TcxGridDBColumn;
    tvPreWalksTruckAccess: TcxGridDBColumn;
    tvPreWalksBuildingEntrance: TcxGridDBColumn;
    tvPreWalksFloorProtection: TcxGridDBColumn;
    tvPreWalksTypeFloorProtection: TcxGridDBColumn;
    tvPreWalksPlaceCabinets: TcxGridDBColumn;
    tvPreWalksInstallToeSkin: TcxGridDBColumn;
    tvPreWalksCutDownCabinets: TcxGridDBColumn;
    tvPreWalksInstallDays: TcxGridDBColumn;
    tvPreWalksInstallerCount: TcxGridDBColumn;
    tvPreWalksPlaceGarbage: TcxGridDBColumn;
    tvPreWalksChargeGarbage: TcxGridDBColumn;
    tvPreWalksStartTime: TcxGridDBColumn;
    tvPreWalksProcessed: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    ToolButton2: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    btnPrint: TPCTPrint;
    btnPreview: TPCTPrintPreview;
    btnPageSetup: TPCTPageSetup;
    btnCollapse: TPCTCollapseAll;
    btnExpand: TPCTExpandAll;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    btnGetPreWalks: TButton;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvPreWalksEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPreWalksDblClick(Sender: TObject);
    procedure btnGetPreWalksClick(Sender: TObject);

  private
    { Private declarations }
    procedure LaunchReports(const sFile: string); overload;
  public
    { Public declarations }
  end;

var
  frmPreWalks: TfrmPreWalks;

implementation

uses uGasBinder, udmPreWalks, uGridOperations, ufrmPreWalkDEF, uExecuteApp;

{$R *.dfm}

procedure TfrmPreWalks.btnGetPreWalksClick(Sender: TObject);
begin
  inherited;
  LaunchReports('gmGetPreWalks.exe');
end;

procedure TfrmPreWalks.FormCreate(Sender: TObject);
begin
  FormRev := '0.0b';
  inherited;
end;

procedure TfrmPreWalks.FormShow(Sender: TObject);
begin
  inherited;

  tvPreWalks.DataController.Filter.BeginUpdate;
  try
    tvPreWalks.DataController.Filter.Root.Clear;
    tvPreWalks.DataController.Filter.Root.AddItem
          (tvPreWalksProcessed, foEqual, '0','No');
  finally
    tvPreWalks.DataController.Filter.Active := True;
    tvPreWalks.DataController.Filter.EndUpdate;
  end;

  SaveGridToRegistry(tvPreWalks);

  qryPreWalks.Close;
  qryPreWalks.Open;
end;

procedure TfrmPreWalks.LaunchReports(const sFile: string);
begin
  Screen.Cursor := crHourGlass;
  ExecuteApp(sFile  + ' Key=pctToday'
     + ' User=' + gasBinder.UserID
     + ' AutoUpdate=True',
     ExtractFilePath(Application.exename));
  Screen.Cursor := crDefault;
end;

procedure TfrmPreWalks.tvPreWalksDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID: String;
  frmPreWalkDEF : TfrmPreWalkDEF;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  iRecordID := tvPreWalks.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvPreWalks.DataController.GetValue(iRecordID, tvPreWalksID.Index));

  frmPreWalkDEF := TfrmPreWalkDEF.Create(self);
  try
    frmPreWalkDEF.ID := StrToIntDef(sID,0);
    frmPreWalkDEF.ShowModal;
  finally
    frmPreWalkDEF.Release;
    qryPreWalks.Close;
    qryPreWalks.Open;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmPreWalks.tvPreWalksEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
end;

end.


