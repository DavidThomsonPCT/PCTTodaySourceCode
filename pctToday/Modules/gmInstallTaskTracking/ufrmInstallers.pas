unit ufrmInstallers;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  cxCurrencyEdit, cxImageComboBox, cxTextEdit, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  JvExControls, JvLabel, JvDBControls, System.UITypes, dxUIAClasses;

type
  TfrmInstallers = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlInstallers: TJvCaptionPanel;
    tvInstallers: TcxGridDBTableView;
    lvInstallers: TcxGridLevel;
    grdInstallers: TcxGrid;
    datInstallers: TFDQuery;
    dsInstallers: TDataSource;
    tvInstallersBadgeNumber: TcxGridDBColumn;
    tvInstallersInstallSupervisor: TcxGridDBColumn;
    tvInstallersFirstName: TcxGridDBColumn;
    tvInstallersPreferredFirstName: TcxGridDBColumn;
    tvInstallersLastName: TcxGridDBColumn;
    tvInstallersMainDepartment: TcxGridDBColumn;
    tvInstallersDepartment: TcxGridDBColumn;
    btnAssign: TToolButton;
    acNew: TAction;
    tvInstallersTeamLeader: TcxGridDBColumn;
    tvInstallersFullName: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acNewExecute(Sender: TObject);
    procedure tvInstallersEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvInstallersCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmInstallers: TfrmInstallers;

implementation

{$R *.dfm}

uses udmInstallTaskTracking, ufrmAssignEmployeeInstaller;

procedure TfrmInstallers.acCancelExecute(Sender: TObject);
begin
  datInstallers.Cancel;
end;

procedure TfrmInstallers.acNewExecute(Sender: TObject);
var
  frmAssignEmployeeInstaller: TfrmAssignEmployeeInstaller;
begin
  frmAssignEmployeeInstaller := TfrmAssignEmployeeInstaller.Create(Self);
  try
    frmAssignEmployeeInstaller.ShowModal;
  finally
    frmAssignEmployeeInstaller.Release;
    datInstallers.Close;
    datinstallers.Open();
  end;
end;

procedure TfrmInstallers.acSaveExecute(Sender: TObject);
begin
  if datInstallers.State in [dsEdit, dsInsert] then datInstallers.Post;
end;

procedure TfrmInstallers.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datInstallers.Active and (datInstallers.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmInstallers.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datInstallers.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datInstallers.Post;
    end;
  end;
end;

procedure TfrmInstallers.FormShow(Sender: TObject);
begin
  datInstallers.Close;
  datinstallers.Open();
end;

procedure TfrmInstallers.tvInstallersCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds,clSkyBlue);
end;

procedure TfrmInstallers.tvInstallersEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvInstallersInstallSupervisor) or
      (AItem = tvInstallersTeamLeader) then
    AAllow := True;
end;

end.
