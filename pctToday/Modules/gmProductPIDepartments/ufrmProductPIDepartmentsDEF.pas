unit ufrmProductPIDepartmentsDEF;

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
  FireDAC.Comp.Client, cxCurrencyEdit, cxDBLookupComboBox, System.UITypes;

type
  TfrmProductPIDepartmentsDEF = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlError: TJvCaptionPanel;
    datMainDept: TFDQuery;
    datSubDept: TFDQuery;
    tvMainDept: TcxGridDBTableView;
    lvMainDept: TcxGridLevel;
    grdProductPIDepartments: TcxGrid;
    lvSubDept: TcxGridLevel;
    tvSubDept: TcxGridDBTableView;
    dsMainDept: TDataSource;
    dsSubDept: TDataSource;
    tvMainDeptDeptID: TcxGridDBColumn;
    tvMainDeptDescription: TcxGridDBColumn;
    tvSubDeptSubDeptID: TcxGridDBColumn;
    tvSubDeptDeptID: TcxGridDBColumn;
    tvSubDeptDescription: TcxGridDBColumn;
    qryDepts: TFDQuery;
    dsDepts: TDataSource;
    procedure FormCreate(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure grdProductPIDepartmentsActiveTabChanged(Sender: TcxCustomGrid;
      ALevel: TcxGridLevel);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmProductPIDepartmentsDEF: TfrmProductPIDepartmentsDEF;

implementation

uses uGasBinder, udmProductPIDepartments;

{$R *.dfm}

procedure TfrmProductPIDepartmentsDEF.acCancelExecute(Sender: TObject);
begin
  inherited;
  datMainDept.Cancel;
  datSubDept.Cancel;
end;

procedure TfrmProductPIDepartmentsDEF.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datMainDept.State in [dsEdit, dsInsert] then datMainDept.Post;
  if datSubDept.State in [dsEdit, dsInsert] then datSubDept.Post;
end;

procedure TfrmProductPIDepartmentsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled :=
    (datMainDept.Active and (datMainDept.State in [dsEdit, dsInsert])) or
    (datSubDept.Active and (datSubDept.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProductPIDepartmentsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
   if (datMainDept.Active and (datMainDept.State in [dsEdit, dsInsert])) or
       (datSubDept.Active and (datSubDept.State in [dsEdit, dsInsert])) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datMainDept.Active and (datMainDept.State in [dsEdit, dsInsert])) then datMainDept.Post;
      if (datSubDept.Active and (datSubDept.State in [dsEdit, dsInsert])) then datSubDept.Post;
    end
    else
    begin
      datMainDept.Cancel;
      datSubDept.Cancel;
    end;
  end;
end;

procedure TfrmProductPIDepartmentsDEF.FormCreate(Sender: TObject);
begin
  FormRev := '0.0b';
  inherited;
end;

procedure TfrmProductPIDepartmentsDEF.FormShow(Sender: TObject);
begin
  inherited;
  qryDepts.Close;
  qryDepts.Open();

  datMainDept.Close;
  datMainDept.Open();

  datSubDept.Close;
  datSubDept.Open();
end;

procedure TfrmProductPIDepartmentsDEF.grdProductPIDepartmentsActiveTabChanged(Sender: TcxCustomGrid;
  ALevel: TcxGridLevel);
begin
  inherited;
  qryDepts.Close;
  qryDepts.Open();
end;

end.



