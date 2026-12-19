unit ufrmErrorsProcessSteps;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit,
  cxCalendar, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  System.Actions, Vcl.ActnList, cxDBLookupComboBox, System.UITypes;

type
  TfrmErrorsProcessSteps = class(TForm)
    pnlTop: TPanel;
    tbPCT: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    JvCaptionPanel1: TJvCaptionPanel;
    datErrorsProcessSteps: TFDQuery;
    dsErrorsProcessSteps: TDataSource;
    tvErrors: TcxGridDBTableView;
    lvErrors: TcxGridLevel;
    grdErrors: TcxGrid;
    tvErrorsID: TcxGridDBColumn;
    tvErrorsMainDept: TcxGridDBColumn;
    tvErrorsSubDept: TcxGridDBColumn;
    tvErrorsProcessStep: TcxGridDBColumn;
    tvErrorsInactiveDate: TcxGridDBColumn;
    tvErrorsInactiveBy: TcxGridDBColumn;
    tvErrorsInactiveComments: TcxGridDBColumn;
    qryMainDept: TFDQuery;
    dsMainDept: TDataSource;
    qrySubDept: TFDQuery;
    dsSubDept: TDataSource;
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmErrorsProcessSteps: TfrmErrorsProcessSteps;

implementation

{$R *.dfm}

uses udmProcessImprovementTasks;

procedure TfrmErrorsProcessSteps.acCancelExecute(Sender: TObject);
begin
  datErrorsProcessSteps.Cancel;
end;

procedure TfrmErrorsProcessSteps.acSaveExecute(Sender: TObject);
begin
  if datErrorsProcessSteps.State in [dsInsert, dsEdit] then datErrorsProcessSteps.Post;
end;

procedure TfrmErrorsProcessSteps.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datErrorsProcessSteps.Active and (datErrorsProcessSteps.State in [dsInsert, dsEdit]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmErrorsProcessSteps.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datErrorsProcessSteps.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datErrorsProcessSteps.Post
    else
      datErrorsProcessSteps.Cancel;
  end;
end;

procedure TfrmErrorsProcessSteps.FormShow(Sender: TObject);
begin
  qryMainDept.Close;
  qryMainDept.Open();

  qrySubDept.Close;
  qrySubDept.Open();

  datErrorsProcessSteps.Close;
  datErrorsProcessSteps.Open();
end;

end.
