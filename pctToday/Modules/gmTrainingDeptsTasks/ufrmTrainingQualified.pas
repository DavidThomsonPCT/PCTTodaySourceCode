unit ufrmTrainingQualified;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.AppEvnts, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData,
  cxCurrencyEdit, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid;

type
  TfrmTrainingQualified = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datQualified: TADODataSet;
    dsQualified: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    pnlTasks: TJvCaptionPanel;
    qryTask: TADODataSet;
    dsTask: TDataSource;
    qryEmployees: TADODataSet;
    dsEmployees: TDataSource;
    tvQualified: TcxGridDBTableView;
    lvQualified: TcxGridLevel;
    grdQualified: TcxGrid;
    tvQualifiedEmployeeID: TcxGridDBColumn;
    tvQualifiedTaskID: TcxGridDBColumn;
    JvCaptionPanel1: TJvCaptionPanel;
    edtDepartment: TcxDBTextEdit;
    edtTask: TcxDBTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datQualifiedNewRecord(DataSet: TDataSet);

  private
    FTaskID: integer;
    procedure SetTaskID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property TaskID: integer read FTaskID write SetTaskID;
  end;

var
  frmTrainingQualified: TfrmTrainingQualified;

implementation

uses uGasBinder, udmTrainingDeptsTasks;

{$R *.dfm}

procedure TfrmTrainingQualified.acCancelExecute(Sender: TObject);
begin
  datQualified.Cancel;
end;

procedure TfrmTrainingQualified.acNewExecute(Sender: TObject);
begin
  if datQualified.State in [dsEdit, dsInsert] then datQualified.Post;
  datQualified.Insert;
end;

procedure TfrmTrainingQualified.acSaveExecute(Sender: TObject);
begin
  if datQualified.State in [dsEdit, dsInsert] then datQualified.Post;
end;

procedure TfrmTrainingQualified.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datQualified.Active and (datQualified.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmTrainingQualified.datQualifiedNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('TaskID').AsInteger := FTaskID;
end;

procedure TfrmTrainingQualified.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datQualified.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datQualified.Post
    else
      datQualified.Cancel;
  end;
end;

procedure TfrmTrainingQualified.FormShow(Sender: TObject);
begin
  qryEmployees.Close;
  qryEmployees.Open;

  qryTask.Close;
  qryTask.Parameters.ParamByName('TaskID').Value := FTaskID;
  qryTasK.Open;

  datQualified.Close;
  datQualified.Parameters.ParamByName('TaskID').Value := FTaskID;
  datQualified.Open;

  ToolBar1.SetFocus;
end;

procedure TfrmTrainingQualified.SetTaskID(const Value: integer);
begin
  FTaskID := Value;
end;

end.


