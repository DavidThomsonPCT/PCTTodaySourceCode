unit ufrmAssignEmployeeInstaller;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, cxGridLevel,
  cxClasses, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxCurrencyEdit, cxDBLookupComboBox, System.UITypes, dxUIAClasses;

type
  TfrmAssignEmployeeInstaller = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    datInstallers: TFDQuery;
    dsInstallers: TDataSource;
    qryEmployees: TFDQuery;
    dsEmployees: TDataSource;
    tvEmployees: TcxGridDBTableView;
    lvEmployees: TcxGridLevel;
    grdEmployees: TcxGrid;
    tvEmployeesBadgeNumber: TcxGridDBColumn;
    qryAlreadyExists: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datInstallersBeforePost(DataSet: TDataSet);
    function AlreadyExists(const aBadgeNumber: integer): boolean;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAssignEmployeeInstaller: TfrmAssignEmployeeInstaller;

implementation

{$R *.dfm}

uses udmInstallTaskTracking;

procedure TfrmAssignEmployeeInstaller.acCancelExecute(Sender: TObject);
begin
  datInstallers.Cancel;
end;

procedure TfrmAssignEmployeeInstaller.acSaveExecute(Sender: TObject);
begin
  if datInstallers.State in [dsEdit, dsInsert] then datInstallers.Post;
end;

procedure TfrmAssignEmployeeInstaller.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datInstallers.Active and (datInstallers.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmAssignEmployeeInstaller.AlreadyExists(
  const aBadgeNumber: integer): boolean;
begin
  Result := False;
  qryAlreadyExists.Close;
  qryAlreadyExists.ParamByName('BadgeNumber').AsInteger := aBadgeNumber;
  qryAlreadyExists.Open;
  if qryAlreadyExists.RecordCount = 1 then
  begin
    Result :=  qryAlreadyExists.FieldByName('EmployeeCount').AsInteger > 0;
  end;
end;

procedure TfrmAssignEmployeeInstaller.datInstallersBeforePost(
  DataSet: TDataSet);
begin
  if AlreadyExists(DataSet.FieldByName('BadgeNumber').AsInteger) then
  begin
    MessageDlg('This Employee already exists as an Installer.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmAssignEmployeeInstaller.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datInstallers.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datInstallers.Post;
    end;
  end;
end;

procedure TfrmAssignEmployeeInstaller.FormShow(Sender: TObject);
begin
  qryEmployees.Close;
  qryEmployees.Open();

  datInstallers.Close;
  datInstallers.Open();
end;

end.
