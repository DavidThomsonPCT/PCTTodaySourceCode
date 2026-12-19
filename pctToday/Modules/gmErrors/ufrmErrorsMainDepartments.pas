unit ufrmErrorsMainDepartments;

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
  TfrmErrorsMainDepartments = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlError: TJvCaptionPanel;
    qryMainDept: TFDQuery;
    tvMainDept: TcxGridDBTableView;
    lvMainDept: TcxGridLevel;
    grdErrors: TcxGrid;
    dsMainDept: TDataSource;
    tvMainDeptDeptID: TcxGridDBColumn;
    tvMainDeptDescription: TcxGridDBColumn;
    tvMainDeptUsedCount: TcxGridDBColumn;
    btnCollapseAll: TPCTCollapseAll;
    btnExpandAll: TPCTExpandAll;
    btnRefresh: TPCTRefreshButton;
    btnReset: TPCTResetGrid;
    tvMainDeptInactiveDate: TcxGridDBColumn;
    tvMainDeptInactiveBy: TcxGridDBColumn;
    tvMainDeptInactiveComments: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvMainDeptDblClick(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure tvMainDeptEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvMainDeptCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write FUserID;
  end;

var
  frmErrorsMainDepartments: TfrmErrorsMainDepartments;

implementation

uses uGasBinder, udmErrors, ufrmErrorMainDepartmentDEF, ufrmErrorSubDepartmentDEF;

{$R *.dfm}

procedure TfrmErrorsMainDepartments.btnNewClick(Sender: TObject);
var
  frmErrorMainDepartmentDEF: TfrmErrorMainDepartmentDEF;
begin
  frmErrorMainDepartmentDEF := TfrmErrorMainDepartmentDEF.Create(Self);
  try
    frmErrorMainDepartmentDEF.DepartmentID := 0;
    frmErrorMainDepartmentDEF.UserID := FUserID;
    frmErrorMainDepartmentDEF.ShowModal;
  finally
    frmErrorMainDepartmentDEF.Release;
    qryMainDept.Close;
    qryMainDept.Open();
  end;
end;

procedure TfrmErrorsMainDepartments.FormShow(Sender: TObject);
begin
  qryMainDept.Close;
  qryMainDept.Open();
end;

procedure TfrmErrorsMainDepartments.tvMainDeptCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmErrorsMainDepartments.tvMainDeptDblClick(Sender: TObject);
var
  frmErrorMainDepartmentDEF: TfrmErrorMainDepartmentDEF;
  iRecordID : integer;
  sDepartmentID : String;
begin
  if tvMainDept.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvMainDept.Controller.SelectedRecords[0].RecordIndex;
  sDepartmentID := VarToStr(tvMainDept.DataController.GetValue(iRecordID, tvMainDeptDeptID.Index));

  frmErrorMainDepartmentDEF := TfrmErrorMainDepartmentDEF.Create(Self);
  try
    frmErrorMainDepartmentDEF.DepartmentID := StrToIntDef(sDepartmentID,0);
    frmErrorMainDepartmentDEF.UserID := FUserID;
    frmErrorMainDepartmentDEF.ShowModal;
  finally
    frmErrorMainDepartmentDEF.Release;
    qryMainDept.Close;
    qryMainDept.Open();
  end;
end;

procedure TfrmErrorsMainDepartments.tvMainDeptEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.



