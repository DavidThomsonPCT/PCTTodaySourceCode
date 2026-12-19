unit ufrmSubDepartmentErrorGoals;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, System.Actions, Vcl.ActnList,
  PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls;

type
  TfrmSubDepartmentErrorGoals = class(TForm)
    datSubDepartment: TFDQuery;
    dsSubDepartment: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    tvSubDepartment: TcxGridDBTableView;
    lvSubDepartment: TcxGridLevel;
    grdSubDepartment: TcxGrid;
    tvSubDepartmentSubDeptID: TcxGridDBColumn;
    tvSubDepartmentDeptID: TcxGridDBColumn;
    tvSubDepartmentDescription: TcxGridDBColumn;
    tvSubDepartmentDepartment: TcxGridDBColumn;
    acSave: TAction;
    acCancel: TAction;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    tvSubDepartmentGoal: TcxGridDBColumn;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure tvSubDepartmentCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvSubDepartmentEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmSubDepartmentErrorGoals: TfrmSubDepartmentErrorGoals;

implementation

{$R *.dfm}

uses udmDeptErrorByRevenueReport;

procedure TfrmSubDepartmentErrorGoals.acCancelExecute(Sender: TObject);
begin
  datSubDepartment.Cancel;
end;

procedure TfrmSubDepartmentErrorGoals.acSaveExecute(Sender: TObject);
begin
  if datSubDepartment.State in dsEditModes then datSubDepartment.Post;
end;

procedure TfrmSubDepartmentErrorGoals.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datSubDepartment.Active and (datSubDepartment.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmSubDepartmentErrorGoals.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datSubDepartment.State in dsEditModes then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datSubDepartment.Post
    else
      datSubDepartment.Cancel;
  end;
end;

procedure TfrmSubDepartmentErrorGoals.FormShow(Sender: TObject);
begin
  datSubDepartment.Close;
  datSubDepartment.Open();
end;

procedure TfrmSubDepartmentErrorGoals.tvSubDepartmentCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmSubDepartmentErrorGoals.tvSubDepartmentEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvSubDepartmentGoal then AAllow := True;

end;

end.
