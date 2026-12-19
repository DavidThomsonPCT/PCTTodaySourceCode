unit ufrmAssignInstallersCrewsDEF;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, Vcl.AppEvnts,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMemo, cxDBEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, cxCalendar,
  System.UITypes, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, cxDBLookupComboBox;

type
  TfrmAssignInstallersCrewsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsInstallCrewEmployees: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlInstallCrewsEmployees: TJvCaptionPanel;
    datInstallCrewEmployees: TFDQuery;
    tvAssign: TcxGridDBTableView;
    lvAssign: TcxGridLevel;
    grdAssign: TcxGrid;
    qryInstallers: TFDQuery;
    dsInstallers: TDataSource;
    qryCrews: TFDQuery;
    dsCrews: TDataSource;
    tvAssignCrewID: TcxGridDBColumn;
    tvAssignInstallerBadgeNumber: TcxGridDBColumn;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datInstallCrewEmployeesBeforePost(DataSet: TDataSet);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmAssignInstallersCrewsDEF: TfrmAssignInstallersCrewsDEF;

implementation

uses udmInstallCrewsEmployees;

{$R *.dfm}

procedure TfrmAssignInstallersCrewsDEF.acCancelExecute(Sender: TObject);
begin
  datInstallCrewEmployees.Cancel;
end;

procedure TfrmAssignInstallersCrewsDEF.acNewExecute(Sender: TObject);
begin
  if datInstallCrewEmployees.State in [dsEdit, dsInsert] then datInstallCrewEmployees.Post;
  datInstallCrewEmployees.Insert;
//  edtDescription.SetFocus;
end;

procedure TfrmAssignInstallersCrewsDEF.acSaveExecute(Sender: TObject);
begin
  if datInstallCrewEmployees.State in [dsEdit, dsInsert] then datInstallCrewEmployees.Post;
end;

procedure TfrmAssignInstallersCrewsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datInstallCrewEmployees.Active and (datInstallCrewEmployees.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmAssignInstallersCrewsDEF.datInstallCrewEmployeesBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('CrewID').IsNull then
  begin
    MessageDlg('Please select a Crew.', mtError, [mbOK], 0);
    Abort;
  end;

  if DataSet.FieldByName('InstallerBadgeNumber').IsNull then
  begin
    MessageDlg('Please select an Installer.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmAssignInstallersCrewsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datInstallCrewEmployees.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datInstallCrewEmployees.Post
    else
      datInstallCrewEmployees.Cancel;
  end;
end;

procedure TfrmAssignInstallersCrewsDEF.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmAssignInstallersCrewsDEF.FormShow(Sender: TObject);
begin
  qryInstallers.Close;
  qryInstallers.Open();

  qryCrews.Close;
  qryCrews.Open();

  datInstallCrewEmployees.Close;
  datInstallCrewEmployees.Open;
end;

end.




