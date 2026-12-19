unit ufrmErrorsDEF;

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
  TfrmErrorsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlError: TJvCaptionPanel;
    qryMainDept: TFDQuery;
    qrySubDept: TFDQuery;
    datErrorMain: TFDQuery;
    tvMainDept: TcxGridDBTableView;
    lvMainDept: TcxGridLevel;
    grdErrors: TcxGrid;
    lvSubDept: TcxGridLevel;
    tvSubDept: TcxGridDBTableView;
    lvErrorMain: TcxGridLevel;
    dsMainDept: TDataSource;
    dsSubDept: TDataSource;
    dsErrorMain: TDataSource;
    tvMainDeptDeptID: TcxGridDBColumn;
    tvMainDeptDescription: TcxGridDBColumn;
    tvSubDeptSubDeptID: TcxGridDBColumn;
    tvSubDeptDeptID: TcxGridDBColumn;
    tvSubDeptDescription: TcxGridDBColumn;
    tvSubDeptManager: TcxGridDBColumn;
    qryDepts: TFDQuery;
    dsDepts: TDataSource;
    tvErrorMain: TcxGridDBTableView;
    tvErrorMainMainErrorID: TcxGridDBColumn;
    tvErrorMainMainDeptID: TcxGridDBColumn;
    tvErrorMainDescription: TcxGridDBColumn;
    tvMainDeptUsedCount: TcxGridDBColumn;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolButton2: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    procedure FormShow(Sender: TObject);
    procedure tvMainDeptDblClick(Sender: TObject);
    procedure btnNewClick(Sender: TObject);
    procedure tvSubDeptDblClick(Sender: TObject);
    procedure tvMainDeptEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvMainDeptCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure grdErrorsActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FUserID: String;
    FMainError: boolean;
    { Private declarations }
  public
    { Public declarations }
    property MainError: boolean read FMainError write FMainError;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmErrorsDEF: TfrmErrorsDEF;

implementation

uses uGasBinder, udmErrors, ufrmErrorMainDepartmentDEF, ufrmErrorSubDepartmentDEF;

{$R *.dfm}

procedure TfrmErrorsDEF.acCancelExecute(Sender: TObject);
begin
  datErrorMain.Cancel;
end;

procedure TfrmErrorsDEF.acSaveExecute(Sender: TObject);
begin
  if datErrorMain.State in [dsInsert, dsEdit] then datErrorMain.Post;
end;

procedure TfrmErrorsDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datErrorMain.State in ([dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmErrorsDEF.btnNewClick(Sender: TObject);
var
  frmErrorMainDepartmentDEF: TfrmErrorMainDepartmentDEF;
begin
  if grdErrors.ActiveLevel = lvMainDept then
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
  end
  else
  if grdErrors.ActiveLevel = lvSubDept then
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
  end
  else
  if grdErrors.ActiveLevel = lvErrorMain then
  begin
    datErrorMain.Insert;
  end;
end;

procedure TfrmErrorsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datErrorMain.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datErrorMain.Post
    else
      datErrorMain.Cancel;
    end;
end;

procedure TfrmErrorsDEF.FormShow(Sender: TObject);
begin
  qryDepts.Close;
  qryDepts.Open();

  qryMainDept.Close;
  qryMainDept.Open();

  qrySubDept.Close;
  qrySubDept.Open();

  datErrorMain.Close;
  datErrorMain.Open();
  if FMainError then grdErrors.ActiveLevel := lvErrorMain;

end;

procedure TfrmErrorsDEF.grdErrorsActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  btnSave.Visible := (ALevel = lvErrorMain);
  btnSave.Visible := (ALevel = lvErrorMain);
end;

procedure TfrmErrorsDEF.tvMainDeptCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmErrorsDEF.tvMainDeptDblClick(Sender: TObject);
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

procedure TfrmErrorsDEF.tvMainDeptEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmErrorsDEF.tvSubDeptDblClick(Sender: TObject);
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



