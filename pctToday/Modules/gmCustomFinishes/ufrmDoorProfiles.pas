unit ufrmDoorProfiles;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, cxCurrencyEdit, cxTextEdit, cxImage;

type
  TfrmDoorProfiles = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnRefreshGrid: TPCTRefreshButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton2: TToolButton;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnAddNew: TToolButton;
    ToolButton5: TToolButton;
    btnExportToExcel: TToolButton;
    JvCaptionPanel1: TJvCaptionPanel;
    tvProfiles: TcxGridDBTableView;
    lvProfiles: TcxGridLevel;
    grdProfiles: TcxGrid;
    qryProfiles: TFDQuery;
    dsProfiles: TDataSource;
    tvProfilesCabwareDoorNumberID: TcxGridDBColumn;
    tvProfilesProductionDoorNumber: TcxGridDBColumn;
    tvProfilesGroupID: TcxGridDBColumn;
    tvProfilesDoorName: TcxGridDBColumn;
    tvProfilesStyleWidth: TcxGridDBColumn;
    tvProfilesInsideEdge: TcxGridDBColumn;
    tvProfilesOutsideEdge: TcxGridDBColumn;
    tvProfilesPanelType: TcxGridDBColumn;
    tvProfilesDoorType: TcxGridDBColumn;
    tvProfilesStandardOverlayOustideEdge: TcxGridDBColumn;
    tvProfilesFullOverlayFramelessOustideEdge: TcxGridDBColumn;
    tvProfilesInsetOustideEdge: TcxGridDBColumn;
    tvProfilesBeadedInsetOustideEdge: TcxGridDBColumn;
    tvProfilesGSeriesDoorNumber: TcxGridDBColumn;
    tvProfilesDrawerStyle: TcxGridDBColumn;
    tvProfilesMinimumDoorSizeWH: TcxGridDBColumn;
    tvProfilesMinimumSolidDrawerFrontSizeWH: TcxGridDBColumn;
    tvProfilesMinimumDB1RoutedDrawerFrontSizeWH: TcxGridDBColumn;
    tvProfilesMinimumDB3RoutedDrawerFrontSizeWH: TcxGridDBColumn;
    tvProfilesMinimum5PieceDrawerFrontSizeWH: TcxGridDBColumn;
    tvProfilesChangesActions: TcxGridDBColumn;
    tvProfilesMaterial: TcxGridDBColumn;
    tvProfilesFinish: TcxGridDBColumn;
    tvProfilesProfile: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvProfilesCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvProfilesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvProfilesDblClick(Sender: TObject);
    procedure btnAddNewClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDoorProfiles: TfrmDoorProfiles;

implementation

{$R *.dfm}

uses udmCustomFinishes, ufrmDoorProfilesDEF;

procedure TfrmDoorProfiles.btnAddNewClick(Sender: TObject);
var
  iRecordID: integer;
  sID: String;
  frmDoorProfilesDEF: TfrmDoorProfilesDEF;
begin
  Screen.Cursor := crHourGlass;
  iRecordID := tvProfiles.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvProfiles.DataController.GetValue(iRecordID, tvProfilesCabwareDoorNumberID.Index));

  frmDoorProfilesDEF := TfrmDoorProfilesDEF.Create(self);
  try
    frmDoorProfilesDEF.CabwareDoorNumberID := 0;
    frmDoorProfilesDEF.ShowModal;
  finally
    frmDoorProfilesDEF.Release;
  end;
  qryProfiles.Close;
  qryProfiles.Open();
  Screen.Cursor := crDefault;
end;

procedure TfrmDoorProfiles.FormShow(Sender: TObject);
begin
  qryProfiles.Close;
  qryProfiles.Open();
end;

procedure TfrmDoorProfiles.tvProfilesCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmDoorProfiles.tvProfilesDblClick(Sender: TObject);
var
  iRecordID: integer;
  sID: String;
  frmDoorProfilesDEF: TfrmDoorProfilesDEF;
begin
  Screen.Cursor := crHourGlass;
  iRecordID := tvProfiles.Controller.SelectedRecords[0].RecordIndex;
  sID := VarToStr(tvProfiles.DataController.GetValue(iRecordID, tvProfilesCabwareDoorNumberID.Index));

  frmDoorProfilesDEF := TfrmDoorProfilesDEF.Create(self);
  try
    frmDoorProfilesDEF.CabwareDoorNumberID := StrToIntDef(sID,0);
    frmDoorProfilesDEF.ShowModal;
  finally
    frmDoorProfilesDEF.Release;
  end;
  qryProfiles.Close;
  qryProfiles.Open();
  Screen.Cursor := crDefault;
end;

procedure TfrmDoorProfiles.tvProfilesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
