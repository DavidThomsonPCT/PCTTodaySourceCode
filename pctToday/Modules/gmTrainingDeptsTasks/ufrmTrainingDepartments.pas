unit ufrmTrainingDepartments;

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
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCurrencyEdit;

type
  TfrmTrainingDepartments = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datDepartments: TADODataSet;
    dsDepartments: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    ToolButton2: TToolButton;
    pnlDepts: TJvCaptionPanel;
    tvDepts: TcxGridDBTableView;
    lvDepts: TcxGridLevel;
    grdDepts: TcxGrid;
    tvDeptsID: TcxGridDBColumn;
    tvDeptsDepartment: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);

  private
    FTaskID: integer;
    procedure SetTaskID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property TaskID: integer read FTaskID write SetTaskID;
  end;

var
  frmTrainingDepartments: TfrmTrainingDepartments;

implementation

uses uGasBinder, udmTrainingDeptsTasks;

{$R *.dfm}

procedure TfrmTrainingDepartments.acCancelExecute(Sender: TObject);
begin
  datDepartments.Cancel;
end;

procedure TfrmTrainingDepartments.acNewExecute(Sender: TObject);
begin
  if datDepartments.State in [dsEdit, dsInsert] then datDepartments.Post;
  datDepartments.Insert;
end;

procedure TfrmTrainingDepartments.acSaveExecute(Sender: TObject);
begin
  if datDepartments.State in [dsEdit, dsInsert] then datDepartments.Post;
end;

procedure TfrmTrainingDepartments.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datDepartments.Active and (datDepartments.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmTrainingDepartments.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datDepartments.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datDepartments.Post
    else
      datDepartments.Cancel;
  end;
end;

procedure TfrmTrainingDepartments.FormShow(Sender: TObject);
begin
  datDepartments.Close;
  datDepartments.Open;

  ToolBar1.SetFocus;
end;

procedure TfrmTrainingDepartments.SetTaskID(const Value: integer);
begin
  FTaskID := Value;
end;

end.


