unit ufrmTaskDepartment;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit,
  cxCurrencyEdit, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGrid, ADODB, ExtCtrls,
  Menus, JvMenus, JvComponentBase, JvSystemPopup, ComCtrls, JvExControls,
  JvGradient, ActnList, DBClient, Provider, PCTPrint, ToolWin, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxUIAClasses, dxScrollbarAnnotations, Vcl.AppEvnts, cxCalendar, PCTResetGrid,
  PCTRefreshButton;

type
  TfrmTaskDepartment = class(TForm)
    qryTaskDepartment: TADODataSet;
    dsTaskDepartment: TDataSource;
    pnlTop: TPanel;
    pnlMain: TPanel;
    grd: TcxGrid;
    tv: TcxGridDBTableView;
    tvTaskDepartmentID: TcxGridDBColumn;
    tvTaskDepartment: TcxGridDBColumn;
    tvProductivityPercent: TcxGridDBColumn;
    lv: TcxGridLevel;
    tbPCT: TToolBar;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    tvReason: TcxGridDBColumn;
    tvLoggedBy: TcxGridDBColumn;
    tvLoggedDate: TcxGridDBColumn;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    procedure FormShow(Sender: TObject);
    procedure tvEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvDblClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTaskDepartment: TfrmTaskDepartment;

implementation

uses udmManufQuantities, ufrmTaskDepartmentChangelog, ugasBinder, ugridOperations;

{$R *.dfm}

procedure TfrmTaskDepartment.FormShow(Sender: TObject);
begin
  SaveGridToRegistry(tv);
  qryTaskDepartment.Close;
  qryTaskDepartment.Open;
end;

procedure TfrmTaskDepartment.tvDblClick(Sender: TObject);
var
  iRecordID : integer;
  sID, sDepartment: String;
  Site: TcxGridSite;
  Point: TPoint;
  HitTest: TcxCustomGridHitTest;
  Rec: TcxCustomGridRecord;
  frmTaskDepartmentChangelog: TfrmTaskDepartmentChangelog;
begin
  Site := Sender as TcxGridSite;
  Point := Site.ScreenToClient(GetMouseCursorPos);
  HitTest := Site.GridView.ViewInfo.GetHitTest(Point);

  if HitTest is TcxGridRecordHitTest then
  begin
    Rec := TcxGridRecordHitTest(HitTest).GridRecord;
    if Rec.IsData then
    begin
      iRecordID := tv.Controller.SelectedRecords[0].RecordIndex;
      sID := VarToStr(tv.DataController.GetValue(iRecordID, tvTaskDepartmentID.Index));
      sDepartment := VarToStr(tv.DataController.GetValue(iRecordID, tvTaskDepartment.Index));

      frmTaskDepartmentChangelog := TfrmTaskDepartmentChangelog.Create(Self);
      try
        frmTaskDepartmentChangelog.TaskDepartmentID := StrToIntDef(sID,0);
        frmTaskDepartmentChangelog.Department := sDepartment;
        frmTaskDepartmentChangelog.UserID := gasBinder.UserID;
        frmTaskDepartmentChangelog.ShowModal;
      finally
        frmTaskDepartmentChangelog.Release;
        qryTaskDepartment.Close;
        qryTaskDepartment.Open;
      end;
    end;
  end;
end;

procedure TfrmTaskDepartment.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
