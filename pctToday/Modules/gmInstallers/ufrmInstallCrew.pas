unit ufrmInstallCrew;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxStyles, cxCustomData, System.UITypes,
  cxGraphics, cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, ADODB,
  cxGridLevel, cxClasses, cxControls, cxGridCustomView, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGrid, ExtCtrls, Menus, JvMenus,
  JvComponentBase, JvSystemPopup, ComCtrls, JvExControls, JvGradient,
  cxDBLookupComboBox, ActnList, ToolWin, DBClient, Provider, cxTextEdit,
  cxCheckBox, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, System.Actions,
  dxScrollbarAnnotations, Vcl.AppEvnts;

type
  TfrmInstallCrews = class(TPCTSecureForm)
    Panel1: TPanel;
    Panel2: TPanel;
    tvCrew: TcxGridDBTableView;
    lvCrew: TcxGridLevel;
    grdCrew: TcxGrid;
    datCrew: TADODataSet;
    dsCrew: TDataSource;
    qryInstallers: TADODataSet;
    dsInstallers: TDataSource;
    tbPCT: TToolBar;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    Separator1: TToolButton;
    alDB: TActionList;
    acNew: TAction;
    acPost: TAction;
    acCancel: TAction;
    btnAddCrew: TToolButton;
    qryCrewName: TADODataSet;
    dsCrewName: TDataSource;
    tvCrewCrewID: TcxGridDBColumn;
    tvCrewEmployeeID: TcxGridDBColumn;
    tvCrewLead: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acPostExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvCrewCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormCreate(Sender: TObject);
    procedure btnAddCrewClick(Sender: TObject);
    procedure datCrewNewRecord(DataSet: TDataSet);
    procedure datCrewBeforePost(DataSet: TDataSet);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmInstallCrews: TfrmInstallCrews;

implementation

uses ufrmCrew, udmInstallers;

{$R *.dfm}

procedure TfrmInstallCrews.acCancelExecute(Sender: TObject);
begin
  inherited;
  datCrew.CancelUpdates;
end;

procedure TfrmInstallCrews.acPostExecute(Sender: TObject);
begin
  inherited;
  if datCrew.State in [dsEdit, dsInsert] then datCrew.Post;
end;

procedure TfrmInstallCrews.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  if datCrew.Active then
  begin
    acCancel.Enabled := (datCrew.State in [dsEdit, dsInsert]);
    acPost.Enabled := (datCrew.State in [dsEdit, dsInsert]);
  end;
end;

procedure TfrmInstallCrews.btnAddCrewClick(Sender: TObject);
var
  frmCrews : TfrmCrews;
begin
  inherited;
  if datCrew.State in [dsEdit, dsInsert] then datCrew.Post;
  Screen.Cursor := crSQLWait;
  try
    frmCrews := TfrmCrews.Create(Self);
    frmCrews.ShowModal;
  finally
    frmCrews.Release;

    qryCrewName.Close;
    qryCrewName.Open;

    datCrew.Close;
    datCrew.Open;

    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmInstallCrews.datCrewBeforePost(DataSet: TDataSet);
begin
  inherited;
  if DataSet.FieldByName('EmployeeID').IsNull then
  begin
    MessageDlg('Please select an Installer.', mtWarning, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmInstallCrews.datCrewNewRecord(DataSet: TDataSet);
begin
  inherited;
  DataSet.FieldByName('Lead').AsBoolean := false;
end;

procedure TfrmInstallCrews.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datCrew.State in [dsEdit, dsInsert] then datCrew.Post;
end;

procedure TfrmInstallCrews.FormCreate(Sender: TObject);
begin
  FormRev := '1.0d';
  inherited;
end;

procedure TfrmInstallCrews.FormShow(Sender: TObject);
begin
  inherited;
  qryInstallers.Close;
  qryInstallers.Open;

  qryCrewName.Close;
  qryCrewName.Open;

  datCrew.Close;
  datCrew.Open;
end;

procedure TfrmInstallCrews.tvCrewCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.
