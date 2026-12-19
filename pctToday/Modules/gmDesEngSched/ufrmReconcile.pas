unit ufrmReconcile;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, cxStyles,
  dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxCalendar, cxTextEdit, cxMemo, DateUtils,
  PCTRefreshButton, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxContainer, cxLabel, Data.Win.ADODB,
  PCTExpandAll, PCTCollapseAll;

type
  TfrmReconcile = class(TForm)
    tvReconcile: TcxGridDBTableView;
    lvReconcile: TcxGridLevel;
    grdReconcile: TcxGrid;
    tvReconcileTimeID: TcxGridDBColumn;
    tvReconcileLoggedInDate: TcxGridDBColumn;
    tvReconcileLoggedInBy: TcxGridDBColumn;
    tvReconcileComments: TcxGridDBColumn;
    tvReconcileTimeOnTask: TcxGridDBColumn;
    tvReconcileJobNum: TcxGridDBColumn;
    tvReconcilePart: TcxGridDBColumn;
    tvReconcileContractor: TcxGridDBColumn;
    tvReconcileJob_Name: TcxGridDBColumn;
    tvReconcileSales_Initial: TcxGridDBColumn;
    tvReconcileJob_Location: TcxGridDBColumn;
    tvReconcileDepartment: TcxGridDBColumn;
    tvReconcileTaskName: TcxGridDBColumn;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnDateRange: TToolButton;
    ToolButton2: TToolButton;
    lblDateRange: TcxLabel;
    datReconcile: TADODataSet;
    dsReconcile: TDataSource;
    btnCollapseAll: TPCTCollapseAll;
    ToolButton3: TToolButton;
    btnExpandAll: TPCTExpandAll;
    procedure FormShow(Sender: TObject);
    procedure tvReconcileEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnDateRangeClick(Sender: TObject);
  private
    { Private declarations }
    dtStart, dtEnd: TDateTime;
    procedure GetTasks;
  public
    { Public declarations }
  end;

var
  frmReconcile: TfrmReconcile;

implementation

uses udmDesEngSched, uGasBinder, pctUserClass, ufrmDateRange;

{$R *.dfm}

procedure TfrmReconcile.btnDateRangeClick(Sender: TObject);
var
  frmDateRange: TfrmDateRange;
begin
  Screen.Cursor := crSQLWait;
  frmDateRange := TfrmDateRange.Create(Self);
  try

    frmDateRange.Top:= Top + 20;
    frmDateRange.Left:= Left + btnDateRange.Width;

    if frmDateRange.ShowModal = mrOK then
    begin
      dtStart := frmDateRange.dtStartDate;
      dtEnd := frmDateRange.dtEndDate;
      lblDateRange.Caption:= 'Start Date: ' + DateToStr(dtStart) + #10#13 + 'End Date: ' + DateToStr(dtEnd);
      GetTasks;
    end;
  finally
    frmDateRange.Release;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmReconcile.FormShow(Sender: TObject);
begin
  Toolbar1.SetFocus;
  dtStart := (Today - 1);
  dtEnd := Today;
  lblDateRange.Caption:= 'Start Date: ' + DateToStr(dtStart) + #10#13 + 'End Date: ' + DateToStr(dtEnd);
  GetTasks;
end;

procedure TfrmReconcile.GetTasks;
begin
  if ((GasBinder.UserID = 'Paul') or (GasBinder.UserID = 'Fred'))  then
  begin
    datReconcile.Close;
    datReconcile.Parameters.ParamByName('StartDate').Value := dtStart;
    datReconcile.Parameters.ParamByName('EndDate').Value := dtEnd;
    datReconcile.Parameters.ParamByName('Department').Value := 'Design Engineering';
  end
  else
  begin
    datReconcile.Close;
    datReconcile.Parameters.ParamByName('StartDate').Value := dtStart;
    datReconcile.Parameters.ParamByName('EndDate').Value := dtEnd;
    datReconcile.Parameters.ParamByName('Department').Value := 'Design Engineering';
    datReconcile.Parameters.ParamByName('UserID').Value := GasBinder.UserID;
  end;
  datReconcile.Open;
end;

procedure TfrmReconcile.tvReconcileEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if (AItem = tvReconcileTimeOnTask) then AAllow := True else AAllow := False;
end;

end.
