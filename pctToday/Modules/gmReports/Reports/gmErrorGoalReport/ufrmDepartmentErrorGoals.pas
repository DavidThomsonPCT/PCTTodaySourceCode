unit ufrmDepartmentErrorGoals;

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
  PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton, Vcl.ToolWin, Vcl.ExtCtrls,
  cxDBLookupComboBox;

type
  TfrmDepartmentErrorGoals = class(TForm)
    datGoals: TFDQuery;
    dsGoals: TDataSource;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ActionList1: TActionList;
    tvDepartment: TcxGridDBTableView;
    lvDepartment: TcxGridLevel;
    grdDepartment: TcxGrid;
    tvDepartmentDepartmentID: TcxGridDBColumn;
    acSave: TAction;
    acCancel: TAction;
    ToolButton2: TToolButton;
    ToolButton3: TToolButton;
    tvDepartmentGoal: TcxGridDBColumn;
    qryDepartments: TFDQuery;
    dsDepartments: TDataSource;
    tvDepartmentYear: TcxGridDBColumn;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure tvDepartmentCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmDepartmentErrorGoals: TfrmDepartmentErrorGoals;

implementation

{$R *.dfm}

uses udmErrorGoalReport;

procedure TfrmDepartmentErrorGoals.acCancelExecute(Sender: TObject);
begin
  datGoals.Cancel;
end;

procedure TfrmDepartmentErrorGoals.acSaveExecute(Sender: TObject);
begin
  if datGoals.State in dsEditModes then datGoals.Post;
end;

procedure TfrmDepartmentErrorGoals.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datGoals.Active and (datGoals.State in dsEditModes);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmDepartmentErrorGoals.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datGoals.State in dsEditModes then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datGoals.Post
    else
      datGoals.Cancel;
  end;
end;

procedure TfrmDepartmentErrorGoals.FormShow(Sender: TObject);
begin
  qryDepartments.Close;
  qryDepartments.Open();

  datGoals.Close;
  datGoals.Open();
end;

procedure TfrmDepartmentErrorGoals.tvDepartmentCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

end.
