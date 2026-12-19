unit ufrmInstallSupervisorAreas;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, StrUtils, Vcl.ToolWin,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.AppEvnts, cxDBLookupComboBox, System.UITypes;

type
  TfrmInstallSupervisorAreas = class(TPCTSecureForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datAreas: TADODataSet;
    dsAreas: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    qryProductionProjects: TADODataSet;
    qryCities: TADODataSet;
    dsProductionProjects: TDataSource;
    dsCities: TDataSource;
    tvAreas: TcxGridDBTableView;
    lvAreas: TcxGridLevel;
    grd: TcxGrid;
    tvAreasID: TcxGridDBColumn;
    tvAreasSupervisor: TcxGridDBColumn;
    tvAreasProductionOwner: TcxGridDBColumn;
    tvAreasCustomCityID: TcxGridDBColumn;
    cxLookAndFeelController1: TcxLookAndFeelController;
    qryAssigned: TADODataSet;
    procedure FormCreate(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datAreasBeforePost(DataSet: TDataSet);

  private
    { Private declarations }
    function AlreadyAllocated(const aOwner: String): boolean; overload;
    function AlreadyAllocated(const aCityID: integer): boolean; overload;
  public
    { Public declarations }
  end;

var
  frmInstallSupervisorAreas: TfrmInstallSupervisorAreas;

implementation

uses uGasBinder, udmInstallSupervisorAreas;

{$R *.dfm}

procedure TfrmInstallSupervisorAreas.acCancelExecute(Sender: TObject);
begin
  inherited;
  datAreas.Cancel;
end;

procedure TfrmInstallSupervisorAreas.acNewExecute(Sender: TObject);
begin
  inherited;
  if datAreas.State in [dsEdit, dsInsert] then datAreas.Post;
  datAreas.Insert;
end;

procedure TfrmInstallSupervisorAreas.acSaveExecute(Sender: TObject);
begin
  inherited;
  if datAreas.State in [dsEdit, dsInsert] then datAreas.Post;
end;

procedure TfrmInstallSupervisorAreas.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  inherited;
  acSave.Enabled := datAreas.Active and (datAreas.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

function TfrmInstallSupervisorAreas.AlreadyAllocated(
  const aCityID: integer): boolean;
begin
  qryAssigned.Close;
  qryAssigned.Parameters.ParamByName('Assigned').Value := aCityID;
  qryAssigned.Open;
  Result := qryAssigned.FieldByName('Found').AsInteger = 1;
  qryAssigned.Close;
end;

function TfrmInstallSupervisorAreas.AlreadyAllocated(
  const aOwner: String): boolean;
begin
  qryAssigned.Close;
  qryAssigned.Parameters.ParamByName('Assigned').Value := aOwner;
  qryAssigned.Open;
  Result := qryAssigned.FieldByName('Found').AsInteger = 1;
  qryAssigned.Close;
end;

procedure TfrmInstallSupervisorAreas.datAreasBeforePost(DataSet: TDataSet);
begin
  inherited;
  if Length(DataSet.FieldByName('ProductionOwner').AsString) > 0 then
  begin
    if AlreadyAllocated(DataSet.FieldByName('ProductionOwner').AsString) then
    begin
      MessageDlg('This Production Project has already been Assigned.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if not(DataSet.FieldByName('CustomCityID').IsNull) then
  begin
    if AlreadyAllocated(DataSet.FieldByName('CustomCityID').AsInteger) then
    begin
      MessageDlg('This City has already been Assigned.', mtError, [mbOK], 0);
      Abort;
    end;
  end;

  if (DataSet.FieldByName('SuperVisor').IsNull) then
  begin
    MessageDlg('Please Enter a Supervisor.', mtError, [mbOK], 0);
    Abort;
  end;

  if (DataSet.FieldByName('ProductionOwner').IsNull) and
      (DataSet.FieldByName('CustomCityID').IsNull) then
  begin
    MessageDlg('Please Select a Production Owner or a City.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmInstallSupervisorAreas.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  if datAreas.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      datAreas.Post
    else
      datAreas.Cancel;
  end;
end;

procedure TfrmInstallSupervisorAreas.FormCreate(Sender: TObject);
begin
  FormRev := '1.0a';
  inherited;
end;

procedure TfrmInstallSupervisorAreas.FormShow(Sender: TObject);
begin
  inherited;
  qryProductionProjects.Close;
  qryProductionProjects.Open;

  qryCities.Close;
  qryCities.Open;

  datAreas.Close;
  datAreas.Open;
end;

end.


