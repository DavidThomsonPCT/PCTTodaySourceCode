unit ufrmApplicationUsage;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxTextEdit, cxCalendar,
  cxCurrencyEdit, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls,
  PCTExpandAll, PCTCollapseAll, PCTResetGrid, System.ImageList, Vcl.ImgList,
  Vcl.StdCtrls;

type
  TfrmApplicationUsage = class(TForm)
    qryApplications: TFDQuery;
    dsApplications: TDataSource;
    tvApps: TcxGridDBTableView;
    lvApps: TcxGridLevel;
    grdApps: TcxGrid;
    tvAppsAppID: TcxGridDBColumn;
    tvAppsLatestVersion: TcxGridDBColumn;
    tvAppsLastChangedDate: TcxGridDBColumn;
    tvAppsUserCount: TcxGridDBColumn;
    tvAppsUsedCount: TcxGridDBColumn;
    tvAppsLastOpened: TcxGridDBColumn;
    tvAppsMonthsSinceUsed: TcxGridDBColumn;
    Panel1: TPanel;
    ToolBar1: TToolBar;
    PCTRefreshButton1: TPCTRefreshButton;
    ButtonImageList: TImageList;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton1: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    cbIncludeIT: TCheckBox;
    procedure FormShow(Sender: TObject);
    procedure tvAppsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvAppsDblClick(Sender: TObject);
    procedure cbIncludeITClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmApplicationUsage: TfrmApplicationUsage;

implementation

{$R *.dfm}

uses udmAssets, ufrmAppAudit, uGridOperations;

procedure TfrmApplicationUsage.cbIncludeITClick(Sender: TObject);
begin
  qryApplications.Close;
  qryApplications.ParamByName('IncludeIT').AsBoolean := cbIncludeIT.Checked;;
  qryApplications.Open();
end;

procedure TfrmApplicationUsage.FormShow(Sender: TObject);
begin
  SaveGridToRegistry(tvApps);

  qryApplications.Close;
  qryApplications.ParamByName('IncludeIT').AsBoolean := False;
  qryApplications.Open();
end;

procedure TfrmApplicationUsage.tvAppsDblClick(Sender: TObject);
var
  iRecordID : integer;
  sAppID: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmAppAudit: TfrmAppAudit;
begin
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tvApps.Controller.SelectedRecords[0].RecordIndex;
      sAppID := VarToStr(tvApps.DataController.GetValue(iRecordID, tvAppsAppID.Index));

      frmAppAudit := TfrmAppAudit.Create(Self);
      try
        frmAppAudit.AppID := sAppID;
        frmAppAudit.ShowModal;
      finally
        frmAppAudit.Release;
      end;
    end;
  end;
end;

procedure TfrmApplicationUsage.tvAppsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
