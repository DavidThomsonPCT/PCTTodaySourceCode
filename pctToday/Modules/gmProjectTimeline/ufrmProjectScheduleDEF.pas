unit ufrmProjectScheduleDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit, cxDBEdit,
  Vcl.StdCtrls, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.ComCtrls, Vcl.ToolWin, System.UITypes, cxCalendar, cxCurrencyEdit,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, cxMemo, cxHyperLinkEdit, dxUIAClasses;

type
  TfrmProjectScheduleDEF = class(TForm)
    pnlProject: TJvCaptionPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    datProductProjects: TFDQuery;
    dsProductProjects: TDataSource;
    qryBuilders: TFDQuery;
    dsBuilders: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    edtProjectName: TcxDBTextEdit;
    cbBuilderID: TcxDBLookupComboBox;
    qryProjectNameExists: TFDQuery;
    Label3: TLabel;
    edtProjectType: TcxDBComboBox;
    Label4: TLabel;
    cbStatus: TcxDBComboBox;
    Label5: TLabel;
    edtStatusLoggedDate: TcxDBDateEdit;
    Label6: TLabel;
    edtStatusLoggedBy: TcxDBTextEdit;
    qryFieldMeasure: TFDQuery;
    dsFieldRequired: TDataSource;
    pnlSchedule: TJvCaptionPanel;
    Label14: TLabel;
    cbFieldMeasureRequiredID: TcxDBLookupComboBox;
    Label22: TLabel;
    Label23: TLabel;
    edtFieldMeasureStartRange: TcxDBCurrencyEdit;
    Label24: TLabel;
    Label25: TLabel;
    edtFieldMeasureEndRange: TcxDBCurrencyEdit;
    Label26: TLabel;
    Label27: TLabel;
    cbFieldMeasureDay: TcxDBComboBox;
    Label7: TLabel;
    qryLocations: TFDQuery;
    dsLocations: TDataSource;
    cbProjectLocation: TcxDBLookupComboBox;
    Label15: TLabel;
    edtSelectionHoldWeeks: TcxDBCurrencyEdit;
    Label16: TLabel;
    Label9: TLabel;
    edtSelectionCutOffWeeks: TcxDBCurrencyEdit;
    Label11: TLabel;
    Label12: TLabel;
    edtDeliveryConfirmedWeeks: TcxDBCurrencyEdit;
    Label13: TLabel;
    Label17: TLabel;
    Label20: TLabel;
    edtSheetRockHoldWeeks: TcxDBCurrencyEdit;
    Label18: TLabel;
    Label21: TLabel;
    edtFramingHoldWeeks: TcxDBCurrencyEdit;
    Label19: TLabel;
    Label30: TLabel;
    edtProjectFolderLink: TcxDBHyperLinkEdit;
    ToolButton2: TToolButton;
    acNew: TAction;
    Label8: TLabel;
    edtMarketingName: TcxDBTextEdit;
    Label10: TLabel;
    edtCustomerCutOffWeeks: TcxDBCurrencyEdit;
    Label28: TLabel;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datProductProjectsBeforeInsert(DataSet: TDataSet);
    procedure datProductProjectsBeforePost(DataSet: TDataSet);
    procedure cbStatusPropertiesChange(Sender: TObject);
    procedure cbBuilderIDPropertiesInitPopup(Sender: TObject);
    procedure cbBuilderIDPropertiesCloseUp(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
  private
    { Private declarations }
    FProjectID: integer;
    FUserID: String;
    function NameExists(const aProjectName: string): boolean;
    procedure GetData;
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmProjectScheduleDEF: TfrmProjectScheduleDEF;

implementation

{$R *.dfm}

uses udmProjectTimeline, ufrmAmendmentDEF;

procedure TfrmProjectScheduleDEF.acCancelExecute(Sender: TObject);
begin
  datProductProjects.Cancel;
end;

procedure TfrmProjectScheduleDEF.acNewExecute(Sender: TObject);
begin
  if datProductProjects.State in [dsEdit, dsInsert] then datProductProjects.Post;
  datProductProjects.Insert;

  cbBuilderID.SetFocus;
end;

procedure TfrmProjectScheduleDEF.acSaveExecute(Sender: TObject);
begin
  if datProductProjects.State in [dsEdit, dsInsert] then datProductProjects.Post;
end;

procedure TfrmProjectScheduleDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    (datProductProjects.Active and (datProductProjects.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmProjectScheduleDEF.cbBuilderIDPropertiesCloseUp(Sender: TObject);
begin
  qryBuilders.Filtered := False;
end;

procedure TfrmProjectScheduleDEF.cbBuilderIDPropertiesInitPopup(Sender: TObject);
begin
  qryBuilders.Filtered := True;
end;

procedure TfrmProjectScheduleDEF.cbStatusPropertiesChange(Sender: TObject);
begin
  if datProductProjects.State in [dsInsert, dsEdit] then
  begin
    datProductProjects.FieldByName('StatusLoggedDate').AsDateTime := Now;
    datProductProjects.FieldByName('StatusLoggedBy').AsString := FUserID;
  end;
end;

procedure TfrmProjectScheduleDEF.datProductProjectsBeforeInsert(DataSet: TDataSet);
begin
  if NameExists(DataSet.FieldByName('ProjectName').AsString) then
  begin
    MessageDlg('Project Name already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmProjectScheduleDEF.datProductProjectsBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('ProjectName').AsString) = 0 then
  begin
    MessageDlg('Project must have a name.', mtError, [mbOK], 0);
    Abort;
  end;

  if Length(DataSet.FieldByName('ProjectType').AsString) = 0 then
  begin
    MessageDlg('Project must have a Type.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmProjectScheduleDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datProductProjects.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datProductProjects.Post;
    end
    else
    begin
      datProductProjects.Cancel;
    end;
  end;
end;

procedure TfrmProjectScheduleDEF.FormShow(Sender: TObject);
begin
  GetData;
end;

procedure TfrmProjectScheduleDEF.GetData;
begin
  qryBuilders.Close;
  qryBuilders.Open();
  qryFieldMeasure.Close;
  qryFieldMeasure.Open();
  qryLocations.Close;
  qryLocations.Open();

  datProductProjects.Close;
  datProductProjects.ParamByName('ProjectID').AsInteger := FProjectID;
  datProductProjects.Open();

  cbBuilderID.Enabled := datProductProjects.RecordCount = 0;
end;

function TfrmProjectScheduleDEF.NameExists(const aProjectName: string): boolean;
begin
  qryProjectNameExists.Close;
  qryProjectNameExists.ParamByName('ProjectName').AsString := aProjectName;
  qryProjectNameExists.Open();
  Result :=
    (qryProjectNameExists.RecordCount = 1) and (qryProjectNameExists.FieldByName('Count').AsInteger <> 0);
  qryProjectNameExists.Close;
end;

end.
