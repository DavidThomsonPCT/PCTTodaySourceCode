unit ufrmTimeDepartments;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Vcl.ActnMan, Vcl.ToolWin, Vcl.ActnCtrls,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxCurrencyEdit, cxTextEdit, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, dxUIAClasses;

type
  TfrmTimeDepartments = class(TForm)
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    datDepartments: TFDQuery;
    dsDepartments: TDataSource;
    pnlDepartments: TJvCaptionPanel;
    tvDepartments: TcxGridDBTableView;
    lvDepartments: TcxGridLevel;
    grdDepartments: TcxGrid;
    tvDepartmentsID: TcxGridDBColumn;
    tvDepartmentsDescription: TcxGridDBColumn;
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmTimeDepartments: TfrmTimeDepartments;

implementation

{$R *.dfm}

uses udmTimeTracking;

procedure TfrmTimeDepartments.acCancelExecute(Sender: TObject);
begin
  datDepartments.Cancel;
end;

procedure TfrmTimeDepartments.acNewExecute(Sender: TObject);
begin
  if datDepartments.State in [dsEdit, dsInsert] then datDepartments.Post;
  datDepartments.Insert;
end;

procedure TfrmTimeDepartments.acSaveExecute(Sender: TObject);
begin
  if datDepartments.State in [dsEdit, dsInsert] then datDepartments.Post;
end;

procedure TfrmTimeDepartments.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datDepartments.Active and (datDepartments.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled :=not(acSave.Enabled);
end;

procedure TfrmTimeDepartments.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datDepartments.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datDepartments.Post
    else
      datDepartments.Cancel;
  end;
end;

procedure TfrmTimeDepartments.FormShow(Sender: TObject);
begin
  datDepartments.Close;
  datDepartments.Open();
end;

end.
