unit ufrmMasterCabinetFileEditsDEF;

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
  cxButtons, cxLabel, cxCheckBox, cxHyperLinkEdit, cxStyles, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxCurrencyEdit, cxImage,
  dxBarBuiltInMenu, cxPC, cxGridCardView, cxGridDBCardView,
  cxGridCustomLayoutView, AdvSmoothImageListBox, DBAdvSmoothImageListBox,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TfrmMasterCabinetFileEditsDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsEdit: TDataSource;
    acNew: TAction;
    ToolButton1: TToolButton;
    btnNew: TToolButton;
    pnlMasterCabinetFileEdits: TJvCaptionPanel;
    datEdit: TFDQuery;
    btnCancelEdit: TcxButton;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    cxLabel1: TcxLabel;
    edtBuilder: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edtProjectName: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    cxLabel4: TcxLabel;
    edtLotNumber: TcxDBTextEdit;
    cxLabel5: TcxLabel;
    edtLoggedBy: TcxDBTextEdit;
    edtLoggedDate: TcxDBDateEdit;
    cxLabel6: TcxLabel;
    JvCaptionPanel1: TJvCaptionPanel;
    qryMasterFile: TFDQuery;
    dsMasterFile: TDataSource;
    cxLabel7: TcxLabel;
    edtVersion: TcxDBTextEdit;
    cxLabel8: TcxLabel;
    edtMasterFileLink: TcxDBHyperLinkEdit;
    cxLabel9: TcxLabel;
    ckWalls: TcxDBCheckBox;
    ckCabinets: TcxDBCheckBox;
    ckDrawingNotes: TcxDBCheckBox;
    cxLabel10: TcxLabel;
    mDescription: TcxDBMemo;
    datPlans: TFDQuery;
    qryImages: TFDQuery;
    dsPlans: TDataSource;
    dsImages: TDataSource;
    datPlansID: TFDAutoIncField;
    datPlansMasterCabinetFileID: TIntegerField;
    datPlansPlanID: TIntegerField;
    datPlansPlan: TStringField;
    datPlansAffected: TBooleanField;
    updEditPlans: TFDCommand;
    datPlansAffectedCount: TIntegerField;
    JvCaptionPanel4: TJvCaptionPanel;
    cxLabel12: TcxLabel;
    edtCompletedDate: TcxDBDateEdit;
    cxLabel13: TcxLabel;
    edtCompletedBy: TcxDBTextEdit;
    mCompletedComments: TcxDBMemo;
    cxLabel14: TcxLabel;
    Panel1: TPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    cxLabel11: TcxLabel;
    ckStandard: TcxDBCheckBox;
    ckReverse: TcxDBCheckBox;
    grdPlans: TcxGrid;
    tvPlans: TcxGridDBTableView;
    tvPlansID: TcxGridDBColumn;
    tvPlansMasterCabinetFileID: TcxGridDBColumn;
    tvPlansPlanID: TcxGridDBColumn;
    tvPlansPlan: TcxGridDBColumn;
    tvPlansAffected: TcxGridDBColumn;
    tvPlansAffectedCount: TcxGridDBColumn;
    lvPlans: TcxGridLevel;
    JvCaptionPanel3: TJvCaptionPanel;
    DBAdvSmoothImageListBox1: TDBAdvSmoothImageListBox;
    btnNewImage: TcxButton;
    qryCategories: TFDQuery;
    dsCategories: TDataSource;
    cxLabel16: TcxLabel;
    cbCategoryID: TcxDBLookupComboBox;
    JvCaptionPanel5: TJvCaptionPanel;
    btnAffected: TcxButton;
    cxLabel15: TcxLabel;
    edtReviewedBy: TcxDBTextEdit;
    cxLabel17: TcxLabel;
    edtReviewedDate: TcxDBDateEdit;
    btnDelete: TcxButton;
    cmdDeleteImage: TFDCommand;
    cxLabel18: TcxLabel;
    cbPriority: TcxDBComboBox;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datBeforePost(DataSet: TDataSet);
    procedure datEditNewRecord(DataSet: TDataSet);
    procedure qryMasterFileAfterOpen(DataSet: TDataSet);
    procedure datEditBeforePost(DataSet: TDataSet);
    procedure btnAffectedClick(Sender: TObject);
    procedure btnCancelEditClick(Sender: TObject);
    procedure qryImagesNewRecord(DataSet: TDataSet);
    procedure datEditAfterPost(DataSet: TDataSet);
    procedure DBAdvSmoothImageListBox1DblClick(Sender: TObject);
    procedure datPlansCalcFields(DataSet: TDataSet);
    procedure btnNewImageClick(Sender: TObject);
    procedure edtCompletedDatePropertiesChange(Sender: TObject);
    procedure btnDeleteClick(Sender: TObject);
  private
    FID: integer;
    FUserID: String;
    FJobID: integer;
    FMasterCabinetFileID: integer;
    procedure SavePlans;
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
    property MasterCabinetFileID: integer read FMasterCabinetFileID write FMasterCabinetFileID;
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmMasterCabinetFileEditsDEF: TfrmMasterCabinetFileEditsDEF;

implementation

uses udmMasterCabinetFileEdits, ufrmAffectedLots, ufrmCancelEdit, ufrmLargeEditImage;

{$R *.dfm}

procedure TfrmMasterCabinetFileEditsDEF.acCancelExecute(Sender: TObject);
begin
  datEdit.Cancel;
  datPlans.Cancel;
end;

procedure TfrmMasterCabinetFileEditsDEF.acNewExecute(Sender: TObject);
begin
  if datEdit.State in dsEditModes then datEdit.Post;
  if datPlans.State in dsEditModes then datPlans.Post;
  datEdit.Insert;
//  edtDescription.SetFocus;
end;

procedure TfrmMasterCabinetFileEditsDEF.acSaveExecute(Sender: TObject);
begin
  if datEdit.State in dsEditModes then datEdit.Post;
  if datPlans.State in dsEditModes then
  begin
    datPlans.Post;
    SavePlans;
  end;
end;

procedure TfrmMasterCabinetFileEditsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datEdit.Active and (datEdit.State in dsEditModes)) or
     (datPlans.Active and (datPlans.State in dsEditModes));
  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmMasterCabinetFileEditsDEF.btnAffectedClick(Sender: TObject);
var
  frmAffectedLots: TfrmAffectedLots;
  sLayout: String;
begin
  if datEdit.State in dsEditModes then datEdit.Post;

  sLayout := '';

  if (datEdit.FieldByName('Standard').AsBoolean) and (datEdit.FieldByName('Reverse').AsBoolean) then
    sLayout := ''
  else
  if (datEdit.FieldByName('Standard').AsBoolean) then
    sLayout := 'Standard'
  else
  if (datEdit.FieldByName('Reverse').AsBoolean) then
    sLayout := 'Reverse';

  frmAffectedLots := TfrmAffectedLots.Create(Self);
  try
    frmAffectedLots.EditID := FID;
    frmAffectedLots.Layout := sLayout;
    frmAffectedLots.UserID := FUserID;
    frmAffectedLots.ShowModal;
  finally
    frmAffectedLots.Release;
    datEdit.Close;
    datEdit.ParamByName('ID').AsInteger := FID;
    datEdit.Open;
  end;
end;

procedure TfrmMasterCabinetFileEditsDEF.btnCancelEditClick(Sender: TObject);
var
  frmCancelEdit: TfrmCancelEdit;
begin
  frmCancelEdit := TfrmCancelEdit.Create(Self);
  try
    frmCancelEdit.EditID := FID;
    frmCancelEdit.UserID := FUserID;
    frmCancelEdit.ShowModal;
  finally
    frmCancelEdit.Release;
  end;
end;

procedure TfrmMasterCabinetFileEditsDEF.btnDeleteClick(Sender: TObject);
begin
  if (MessageDlg('Delete Image.'+#13+#10+'Are you  sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    cmdDeleteImage.ParamByName('ID').AsInteger := qryImages.FieldByName('ID').AsInteger;
    cmdDeleteImage.Execute();

    qryImages.Close;
    qryImages.ParamByName('EditID').AsInteger := FID;
    qryImages.Open();
  end;
end;

procedure TfrmMasterCabinetFileEditsDEF.btnNewImageClick(Sender: TObject);
var
  frmLargeEditImage: TfrmLargeEditImage;
begin
  frmLargeEditImage := TfrmLargeEditImage.Create(Self);
  try
    frmLargeEditImage.ID := 0;
    frmLargeEditImage.EditID := FID;
    frmLargeEditImage.ShowModal;
  finally
    frmLargeEditImage.Release;
    qryImages.Close;
    qryImages.ParamByName('EditID').AsInteger := FID;
    qryImages.Open();
  end;
end;

procedure TfrmMasterCabinetFileEditsDEF.datBeforePost(
  DataSet: TDataSet);
begin
  if DataSet.FieldByName('ClosedDate').IsNull then
    DataSet.FieldByName('ClosedBy').Clear;
end;

procedure TfrmMasterCabinetFileEditsDEF.datEditAfterPost(DataSet: TDataSet);
begin
  FID := DataSet.FieldByName('ID').AsInteger;
end;

procedure TfrmMasterCabinetFileEditsDEF.datEditBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('CompletedDate').IsNull then
    DataSet.FieldByName('CompletedBy').Clear
  else
    DataSet.FieldByName('CompletedBy').AsString := FUserID;
end;

procedure TfrmMasterCabinetFileEditsDEF.datEditNewRecord(DataSet: TDataSet);
begin
  Dataset.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('MasterCabinetFileID').AsInteger := FMasterCabinetFileID;
end;

procedure TfrmMasterCabinetFileEditsDEF.datPlansCalcFields(DataSet: TDataSet);
begin
  if DataSet.FieldByName('Affected').AsBoolean then
    DataSet.FieldByName('AffectedCount').AsInteger := 1
  else
    DataSet.FieldByName('AffectedCount').AsInteger := 0;
end;

procedure TfrmMasterCabinetFileEditsDEF.qryImagesNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('EditID').AsInteger := FID;
end;

procedure TfrmMasterCabinetFileEditsDEF.DBAdvSmoothImageListBox1DblClick(
  Sender: TObject);
var
  frmLargeEditImage: TfrmLargeEditImage;
begin
  frmLargeEditImage := TfrmLargeEditImage.Create(Self);
  try
    frmLargeEditImage.ID := qryImages.FieldByName('ID').AsInteger;
    frmLargeEditImage.EditID := FID;
    frmLargeEditImage.ShowModal;
  finally
    frmLargeEditImage.Release;
    qryImages.Close;
    qryImages.ParamByName('EditID').AsInteger := FID;
    qryImages.Open();
  end;
end;

procedure TfrmMasterCabinetFileEditsDEF.edtCompletedDatePropertiesChange(
  Sender: TObject);
begin
  if datEdit.State in dsEditModes then
  begin
    if Length(VarToStr(edtCompletedDate.EditingValue)) <> 0 then
    begin
      edtCompletedBy.Text := FUserID;
    end
    else
    begin
      edtCompletedBy.Clear;
    end;
  end;
end;

procedure TfrmMasterCabinetFileEditsDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datEdit.State in dsEditModes) or (datPlans.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
    begin
       if (datEdit.State in dsEditModes) then datEdit.Post;
       if (datPlans.State in dsEditModes) then datPlans.Post;
    end
    else
    begin
      datEdit.Cancel;
      datPlans.Cancel;
    end;
  end;
end;

procedure TfrmMasterCabinetFileEditsDEF.FormShow(Sender: TObject);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open();

  qryMasterFile.Close;
  qryMasterFile.ParamByName('JobID').AsInteger := FJobID;
  qryMasterFile.Open();

  qryImages.Close;
  qryImages.ParamByName('EditID').AsInteger := FID;
  qryImages.Open();

  qryCategories.Close;
  qryCategories.Open();

  datEdit.Close;
  datEdit.ParamByName('ID').AsInteger := FID;
  datEdit.Open;

  if FID = 0 then datEdit.Insert;
end;

procedure TfrmMasterCabinetFileEditsDEF.qryMasterFileAfterOpen(
  DataSet: TDataSet);
begin
  datPlans.Close;
  datPlans.ParamByName('MasterCabinetFileID').AsInteger := DataSet.FieldByName('ID').AsInteger;
  datPlans.ParamByName('EditID').AsInteger := FID;
  datPlans.Open();
end;

procedure TfrmMasterCabinetFileEditsDEF.SavePlans;
begin
  datPlans.DisableControls;
  datPlans.First;
  while not datPlans.eof do
  begin
    updEditPlans.ParamByName('EditID').AsInteger := FID;
    updEditPlans.ParamByName('PlanID').AsInteger := datPlans.FieldByName('PlanID').AsInteger;
    updEditPlans.ParamByName('Affected').AsBoolean := datPlans.FieldByName('Affected').AsBoolean;
    updEditPlans.Execute();
    datPlans.Next;
  end;
  datPlans.EnableControls;
  datPlans.First;
end;

end.




