unit ufrmInstallers;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, cxStyles,
  cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, PCTExpandAll, PCTCollapseAll,
  PCTResetGrid, PCTRefreshButton, ToolWin, ADODB, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxTextEdit, cxCalendar, cxCheckBox, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, Vcl.AppEvnts;

type
  TfrmInstallers = class(TPCTSecureForm)
    Panel1: TPanel;
    Panel2: TPanel;
    tvInstallers: TcxGridDBTableView;
    lvInstallers: TcxGridLevel;
    grdInstallers: TcxGrid;
    qryInstallers: TADOQuery;
    dsInstallers: TDataSource;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    btnCrews: TToolButton;
    tvInstallersID: TcxGridDBColumn;
    tvInstallersLegalFirstName: TcxGridDBColumn;
    tvInstallersLegalLastName: TcxGridDBColumn;
    tvInstallersContactName: TcxGridDBColumn;
    tvInstallersMainDept: TcxGridDBColumn;
    tvInstallersSubDept: TcxGridDBColumn;
    tvInstallersPosition: TcxGridDBColumn;
    tvInstallersHireDate: TcxGridDBColumn;
    tvInstallersFullName: TcxGridDBColumn;
    tvInstallersEmployeeBadgeNum: TcxGridDBColumn;
    tvInstallersStatus: TcxGridDBColumn;
    tvInstallersIsCrew: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure tvInstallersCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure btnCrewsClick(Sender: TObject);
    procedure tvInstallersStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);

  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmInstallers: TfrmInstallers;

implementation

uses uGasBinder, udmInstallers, uGridOperations, ufrmInstallCrew;

{$R *.dfm}

procedure TfrmInstallers.btnCrewsClick(Sender: TObject);
var
  frmInstallCrews : TfrmInstallCrews;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  try
    frmInstallCrews := TfrmInstallCrews.Create(Self);
    frmInstallCrews.ShowModal;
  finally
    frmInstallCrews.Release;
    qryInstallers.Close;
    qryInstallers.Open;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmInstallers.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmInstallers.FormShow(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crSQLWait;
  btnCrews.Visible := True;
  qryInstallers.Close;
  qryInstallers.Open;
  SaveGridToRegistry(tvInstallers);
  Screen.Cursor := crDefault;
end;

procedure TfrmInstallers.tvInstallersCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmInstallers.tvInstallersStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  isCrew: TcxCustomGridTableItem;
begin
  inherited;
  isCrew := (Sender as TcxGridDBTableView).GetColumnByFieldName('IsCrew');

  if (isCrew <> nil) and
     (Length(VarToStr(ARecord.Values[isCrew.Index])) <> 0) then
    aStyle := dmInstallers.styCrew;
end;

end.
