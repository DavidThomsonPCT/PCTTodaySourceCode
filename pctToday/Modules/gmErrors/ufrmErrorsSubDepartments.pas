unit ufrmErrorsSubDepartments;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxCurrencyEdit, cxDBLookupComboBox, System.UITypes,
  dxUIAClasses, PCTCollapseAll, PCTResetGrid, PCTRefreshButton, PCTExpandAll;

type
  TfrmErrorsSubDepartments = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlError: TJvCaptionPanel;
    qrySubDept: TFDQuery;
    grdErrors: TcxGrid;
    lvSubDept: TcxGridLevel;
    tvSubDept: TcxGridDBTableView;
    dsSubDept: TDataSource;
    tvSubDeptSubDeptID: TcxGridDBColumn;
    tvSubDeptDescription: TcxGridDBColumn;
    tvSubDeptManager: TcxGridDBColumn;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    tvSubDeptDeptID: TcxGridDBColumn;
    tvSubDeptInactiveDate: TcxGridDBColumn;
    tvSubDeptInactiveBy: TcxGridDBColumn;
    tvSubDeptInactiveComments: TcxGridDBColumn;
    tvSubDeptMainDepartment: TcxGridDBColumn;
    tvSubDeptUsedCount: TcxGridDBColumn;
    tvSubDeptGoal: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure tvSubDeptDblClick(Sender: TObject);
    procedure tvMainDeptEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvMainDeptCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormCreate(Sender: TObject);
  private
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmErrorsSubDepartments: TfrmErrorsSubDepartments;

implementation

uses uGasBinder, udmErrors, ufrmErrorMainDepartmentDEF, ufrmErrorSubDepartmentDEF;

{$R *.dfm}

procedure TfrmErrorsSubDepartments.btnNewClick(Sender: TObject);
var
  frmErrorMainDepartmentDEF: TfrmErrorMainDepartmentDEF;
begin
  frmErrorSubDepartmentDEF := TfrmErrorSubDepartmentDEF.Create(Self);
  try
    frmErrorSubDepartmentDEF.SubDepartmentID := 0;
    frmErrorSubDepartmentDEF.UserID := FUserID;
    frmErrorSubDepartmentDEF.ShowModal;
  finally
    frmErrorSubDepartmentDEF.Release;
    qrySubDept.Close;
    qrySubDept.Open();
  end;
end;

procedure TfrmErrorsSubDepartments.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmErrorsSubDepartments.FormShow(Sender: TObject);
begin
  qrySubDept.Close;
  qrySubDept.Open();

  btnExpandAll.Click;
end;

procedure TfrmErrorsSubDepartments.tvMainDeptCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmErrorsSubDepartments.tvMainDeptEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmErrorsSubDepartments.tvSubDeptDblClick(Sender: TObject);
var
  frmErrorSubDepartmentDEF: TfrmErrorSubDepartmentDEF;
  iRecordID : integer;
  sSubDepartmentID : String;
begin
  if tvSubDept.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvSubDept.Controller.SelectedRecords[0].RecordIndex;
  sSubDepartmentID := VarToStr(tvSubDept.DataController.GetValue(iRecordID, tvSubDeptSubDeptID.Index));

  frmErrorSubDepartmentDEF := TfrmErrorSubDepartmentDEF.Create(Self);
  try
    frmErrorSubDepartmentDEF.SubDepartmentID := StrToIntDef(sSubDepartmentID,0);
    frmErrorSubDepartmentDEF.UserID := FUserID;
    frmErrorSubDepartmentDEF.ShowModal;
  finally
    frmErrorSubDepartmentDEF.Release;
    qrySubDept.Close;
    qrySubDept.Open();
  end;

end;

end.



