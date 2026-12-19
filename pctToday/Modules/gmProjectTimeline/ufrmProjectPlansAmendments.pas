unit ufrmProjectPlansAmendments;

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
  cxGrid, cxMemo, cxHyperLinkEdit, dxUIAClasses, dxBarBuiltInMenu, cxPC,
  Vcl.Menus;

type
  TfrmProjectPlansAmendments = class(TForm)
    pnlProject: TJvCaptionPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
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
    Label7: TLabel;
    qryLocations: TFDQuery;
    dsLocations: TDataSource;
    cbProjectLocation: TcxDBLookupComboBox;
    btnPlans: TButton;
    btnAmendments: TButton;
    qryAmendments: TFDQuery;
    dsAmendments: TDataSource;
    Label30: TLabel;
    edtProjectFolderLink: TcxDBHyperLinkEdit;
    btnAmendmenntstoPlans: TButton;
    Label8: TLabel;
    edtMarketingName: TcxDBTextEdit;
    cxPageControl1: TcxPageControl;
    tsContract: TcxTabSheet;
    tsArchitectural: TcxTabSheet;
    grdAmendments: TcxGrid;
    tvAmendments: TcxGridDBTableView;
    tvAmendmentsID: TcxGridDBColumn;
    tvAmendmentsProjectID: TcxGridDBColumn;
    tvAmendmentsVersion: TcxGridDBColumn;
    tvAmendmentsBidRevision: TcxGridDBColumn;
    tvAmendmentsReleasePhase: TcxGridDBColumn;
    tvAmendmentsNotes: TcxGridDBColumn;
    tvAmendmentsLoggedDate: TcxGridDBColumn;
    tvAmendmentsLoggedBy: TcxGridDBColumn;
    lvAmendments: TcxGridLevel;
    btnArchitecturalChange: TButton;
    btnArchitecturalPlanNotes: TButton;
    qryArchitecturals: TFDQuery;
    dsArchitecturals: TDataSource;
    tvArchitecturals: TcxGridDBTableView;
    lvArchitecturals: TcxGridLevel;
    grdArchitecturals: TcxGrid;
    tvArchitecturalsID: TcxGridDBColumn;
    tvArchitecturalsProjectID: TcxGridDBColumn;
    tvArchitecturalsDeltaNumber: TcxGridDBColumn;
    tvArchitecturalsComments: TcxGridDBColumn;
    tvArchitecturalsLoggedDate: TcxGridDBColumn;
    tvArchitecturalsLoggedBy: TcxGridDBColumn;
    btnAddOptions: TButton;
    pmAmendments: TPopupMenu;
    AmendmentDataEntry1: TMenuItem;
    qryHasOptions: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datProductProjectsBeforeInsert(DataSet: TDataSet);
    procedure datProductProjectsBeforePost(DataSet: TDataSet);
    procedure cbStatusPropertiesChange(Sender: TObject);
    procedure cbBuilderIDPropertiesInitPopup(Sender: TObject);
    procedure cbBuilderIDPropertiesCloseUp(Sender: TObject);
    procedure btnPlansClick(Sender: TObject);
    procedure btnAmendmentsClick(Sender: TObject);
    procedure btnAmendmenntstoPlansClick(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure tvPlansAmendmentsDblClick(Sender: TObject);
    procedure tvAmendmentsDblClick(Sender: TObject);
    procedure tvAmendmentsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure cxPageControl1Change(Sender: TObject);
    procedure btnArchitecturalChangeClick(Sender: TObject);
    procedure tvArchitecturalsDblClick(Sender: TObject);
    procedure btnArchitecturalPlanNotesClick(Sender: TObject);
    procedure btnAddOptionsClick(Sender: TObject);
    procedure AmendmentDataEntry1Click(Sender: TObject);
  private
    { Private declarations }
    FProjectID: integer;
    FUserID: String;
    function NameExists(const aProjectName: string): boolean;
    procedure GetData;
    function HasOptions(const aProjectID: integer): boolean;
  public
    { Public declarations }
    property ProjectID: integer read FProjectID write FProjectID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmProjectPlansAmendments: TfrmProjectPlansAmendments;

implementation

{$R *.dfm}

uses udmProjectTimeline, ufrmPlanDEF, ufrmAmendmentDEF, ufrmAmendmentPlanInfo,
  ufrmArchitecturalChangeDEF, ufrmArchitecturalPlanInfo, ufrmCabinetOptionsProgramDEF,
  ufrmOptionsPriceDEF;

procedure TfrmProjectPlansAmendments.acCancelExecute(Sender: TObject);
begin
  datProductProjects.Cancel;
end;

procedure TfrmProjectPlansAmendments.acNewExecute(Sender: TObject);
begin
  if datProductProjects.State in [dsEdit, dsInsert] then datProductProjects.Post;
  datProductProjects.Insert;

  cbBuilderID.SetFocus;
end;

procedure TfrmProjectPlansAmendments.acSaveExecute(Sender: TObject);
begin
  if datProductProjects.State in [dsEdit, dsInsert] then datProductProjects.Post;
end;

procedure TfrmProjectPlansAmendments.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    (datProductProjects.Active and (datProductProjects.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmProjectPlansAmendments.AmendmentDataEntry1Click(Sender: TObject);
var
  frmAmendmentDEF :TfrmAmendmentDEF;
  iRecordID: Integer;
  sAmendmentID: String;
begin
  inherited;
  if tvAmendments.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvAmendments.Controller.SelectedRecords[0].RecordIndex;
  sAmendmentID := VarToStr(tvAmendments.DataController.GetValue(iRecordID, tvAmendmentsID.Index));

  frmAmendmentDEF := TfrmAmendmentDEF.Create(Self);
  try
    frmAmendmentDEF.ProjectID := FProjectID;
    frmAmendmentDEF.AmendmentID := StrToIntDef(sAmendmentID,0);
    frmAmendmentDEF.UserID := FUserID;
    frmAmendmentDEF.ShowModal;
  finally
    frmAmendmentDEF.Release;
    GetData;
  end;
end;

procedure TfrmProjectPlansAmendments.btnAmendmentsClick(Sender: TObject);
var
  frmAmendmentDEF :TfrmAmendmentDEF;
begin
  frmAmendmentDEF := TfrmAmendmentDEF.Create(Self);
  try
    frmAmendmentDEF.ProjectID := FProjectID;
    frmAmendmentDEF.AmendmentID := 0;
    frmAmendmentDEF.UserID := FUserID;
    frmAmendmentDEF.ShowModal;
  finally
    frmAmendmentDEF.Release;
    GetData;
  end;
end;

procedure TfrmProjectPlansAmendments.btnArchitecturalChangeClick(
  Sender: TObject);
var
  frmArchitecturalChangeDEF: TfrmArchitecturalChangeDEF;
begin
  frmArchitecturalChangeDEF := TfrmArchitecturalChangeDEF.Create(self);
  try
    frmArchitecturalChangeDEF.ID := 0;
    frmArchitecturalChangeDEF.UserID := FUserID;
    frmArchitecturalChangeDEF.ProjectID := FProjectID;
    frmArchitecturalChangeDEF.ShowModal;
  finally
    frmArchitecturalChangeDEF.Release;
    qryArchitecturals.Close;
    qryArchitecturals.Open();
  end;
end;

procedure TfrmProjectPlansAmendments.btnArchitecturalPlanNotesClick(
  Sender: TObject);
var
  frmArchitecturalPlanInfo: TfrmArchitecturalPlanInfo;
begin
  frmArchitecturalPlanInfo := TfrmArchitecturalPlanInfo.Create(Self);
  try
    frmArchitecturalPlanInfo.ProjectID := FProjectID;
    frmArchitecturalPlanInfo.UserID := FUserID;
    frmArchitecturalPlanInfo.ShowModal;
  finally
    frmArchitecturalPlanInfo.Release;
  end;
end;

procedure TfrmProjectPlansAmendments.btnPlansClick(Sender: TObject);
var
  frmPlanDEF: TfrmPlanDEF;
begin
  frmPlanDEF := TfrmPlanDEF.Create(Self);
  try
    frmPlanDEF.ProjectID := FProjectID;
    frmPlanDEF.ShowModal;
  finally
    frmPlanDEF.Release;
    GetData;
  end;
end;

procedure TfrmProjectPlansAmendments.btnAddOptionsClick(Sender: TObject);
var
  frmCabinetOptionsProgramDEF: TfrmCabinetOptionsProgramDEF;
begin
  frmCabinetOptionsProgramDEF := TfrmCabinetOptionsProgramDEF.Create(Self);
  try
    frmCabinetOptionsProgramDEF.ProjectID := FProjectID;
    frmCabinetOptionsProgramDEF.UserID := FUserID;
    frmCabinetOptionsProgramDEF.ShowModal;
  finally
    frmCabinetOptionsProgramDEF.Release;
  end;
end;

procedure TfrmProjectPlansAmendments.btnAmendmenntstoPlansClick(Sender: TObject);
//var
//  frmAmendmentPlanInfo: TfrmAmendmentPlanInfo;
begin
  //frmAmendmentPlanInfo := TfrmAmendmentPlanInfo.Create(Self);
  try
    frmAmendmentPlanInfo.ProjectID := FProjectID;
    frmAmendmentPlanInfo.UserID := FUserID;
//    frmAmendmentPlanInfo.ShowModal;
    frmAmendmentPlanInfo.Show;
  finally
    //frmAmendmentPlanInfo.Release;
  end;
end;

procedure TfrmProjectPlansAmendments.cbBuilderIDPropertiesCloseUp(Sender: TObject);
begin
  qryBuilders.Filtered := False;
end;

procedure TfrmProjectPlansAmendments.cbBuilderIDPropertiesInitPopup(Sender: TObject);
begin
  qryBuilders.Filtered := True;
end;

procedure TfrmProjectPlansAmendments.cbStatusPropertiesChange(Sender: TObject);
begin
  if datProductProjects.State in [dsInsert, dsEdit] then
  begin
    datProductProjects.FieldByName('StatusLoggedDate').AsDateTime := Now;
    datProductProjects.FieldByName('StatusLoggedBy').AsString := FUserID;
  end;
end;

procedure TfrmProjectPlansAmendments.cxPageControl1Change(Sender: TObject);
begin
  if cxPageControl1.ActivePageIndex = 0 then
  begin
    btnAmendments.Visible := True;
    btnAmendmenntstoPlans.Visible := True;
    btnArchitecturalChange.Visible := False;
    btnArchitecturalPlanNotes.Visible := False;
  end
  else
  if cxPageControl1.ActivePageIndex = 1 then
  begin
    btnAmendments.Visible := False;
    btnAmendmenntstoPlans.Visible := False;
    btnArchitecturalChange.Visible := True;
    btnArchitecturalPlanNotes.Visible := True;
  end;
end;

procedure TfrmProjectPlansAmendments.datProductProjectsBeforeInsert(DataSet: TDataSet);
begin
  if NameExists(DataSet.FieldByName('ProjectName').AsString) then
  begin
    MessageDlg('Project Name already exists.', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmProjectPlansAmendments.datProductProjectsBeforePost(DataSet: TDataSet);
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

procedure TfrmProjectPlansAmendments.FormClose(Sender: TObject; var Action: TCloseAction);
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

procedure TfrmProjectPlansAmendments.FormCreate(Sender: TObject);
begin
  frmAmendmentPlanInfo := TfrmAmendmentPlanInfo.Create(Application);
end;

procedure TfrmProjectPlansAmendments.FormShow(Sender: TObject);
begin
  cxPageControl1.ActivePageIndex := 0;

  btnAmendments.Top := btnPlans.Top;
  btnAmendmenntstoPlans.Top := btnPlans.Top;
  btnArchitecturalChange.Top := btnPlans.Top;
  btnArchitecturalPlanNotes.Top := btnPlans.Top;

  GetData;
end;

procedure TfrmProjectPlansAmendments.GetData;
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

  qryAmendments.Close;
  qryAmendments.ParamByName('ProjectID').AsInteger := FProjectID;
  qryAmendments.Open();

  qryArchitecturals.Close;
  qryArchitecturals.ParamByName('ProjectID').AsInteger := FProjectID;
  qryArchitecturals.Open();
end;

function TfrmProjectPlansAmendments.HasOptions(
  const aProjectID: integer): boolean;
begin
  Result :=  False;
  qryHasOptions.Close;
  qryHasOptions.ParamByName('ProjectID').AsInteger := aProjectID;
  qryHasOptions.Open();
  if qryHasOptions.RecordCount = 1 then
  begin
    Result := qryHasOptions.FieldByName('OptionsCount').AsInteger > 0;
  end;
  qryHasOptions.Close;
end;

function TfrmProjectPlansAmendments.NameExists(const aProjectName: string): boolean;
begin
  qryProjectNameExists.Close;
  qryProjectNameExists.ParamByName('ProjectName').AsString := aProjectName;
  qryProjectNameExists.Open();
  Result :=
    (qryProjectNameExists.RecordCount = 1) and (qryProjectNameExists.FieldByName('Count').AsInteger <> 0);
  qryProjectNameExists.Close;
end;

procedure TfrmProjectPlansAmendments.tvAmendmentsDblClick(Sender: TObject);
var
  frmOptionsPriceDEF :TfrmOptionsPriceDEF;
  iRecordID: Integer;
  sAmendmentID: String;
begin
  inherited;
  if tvAmendments.Controller.SelectedRecordCount < 1 then exit;

  if HasOptions(FProjectID) then
  begin
    iRecordID := tvAmendments.Controller.SelectedRecords[0].RecordIndex;
    sAmendmentID := VarToStr(tvAmendments.DataController.GetValue(iRecordID, tvAmendmentsID.Index));

    frmOptionsPriceDEF := TfrmOptionsPriceDEF.Create(Self);
    try
      frmOptionsPriceDEF.ProjectID := FProjectID;
//      frmOptionsPriceDEF.AmendmentID := StrToIntDef(sAmendmentID,0);
      frmOptionsPriceDEF.UserID := FUserID;
      frmOptionsPriceDEF.ShowModal;
    finally
      frmOptionsPriceDEF.Release;
      GetData;
    end;
  end
  else
  begin
    MessageDlg('This Project has no Cabinet Options.', mtError, [mbOK], 0);
  end;
end;

procedure TfrmProjectPlansAmendments.tvAmendmentsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmProjectPlansAmendments.tvArchitecturalsDblClick(Sender: TObject);
var
  frmArchitecturalChangeDEF :TfrmArchitecturalChangeDEF;
  iRecordID: Integer;
  sArchitecturalID: String;
begin
  inherited;
  if tvArchitecturals.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvArchitecturals.Controller.SelectedRecords[0].RecordIndex;
  sArchitecturalID := VarToStr(tvArchitecturals.DataController.GetValue(iRecordID, tvArchitecturalsID.Index));

  frmArchitecturalChangeDEF := TfrmArchitecturalChangeDEF.Create(Self);
  try
    frmArchitecturalChangeDEF.ProjectID := FProjectID;
    frmArchitecturalChangeDEF.ID := StrToIntDef(sArchitecturalID,0);
    frmArchitecturalChangeDEF.UserID := FUserID;
    frmArchitecturalChangeDEF.ShowModal;
  finally
    frmArchitecturalChangeDEF.Release;
    GetData;
  end;
end;

procedure TfrmProjectPlansAmendments.tvPlansAmendmentsDblClick(Sender: TObject);
var
  frmAmendmentDEF :TfrmAmendmentDEF;
  iRecordID: Integer;
  sAmendmentID: String;
begin
  inherited;
  if tvAmendments.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvAmendments.Controller.SelectedRecords[0].RecordIndex;
  sAmendmentID  := VarToStr(tvAmendments.DataController.GetValue(iRecordID, tvAmendmentsID.Index));

  frmAmendmentDEF := TfrmAmendmentDEF.Create(Self);
  try
    frmAmendmentDEF.ProjectID := FProjectID;
    frmAmendmentDEF.AmendmentID := StrToIntDef(sAmendmentID,0);
    frmAmendmentDEF.UserID := FUserID;
    frmAmendmentDEF.ShowModal;
  finally
    frmAmendmentDEF.Release;
    GetData;
  end;
end;

end.
