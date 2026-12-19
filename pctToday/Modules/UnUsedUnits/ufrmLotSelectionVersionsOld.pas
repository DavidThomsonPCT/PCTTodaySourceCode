unit ufrmLotSelectionVersionsOld;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, dxUIAClasses, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel, cxClasses,
  cxGridCustomView, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxGrid, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxCurrencyEdit, cxTextEdit,
  cxCalendar, cxButtonEdit, System.UITypes, cxEditRepositoryItems,
  PCTRefreshButton, cxDropDownEdit, System.Actions, Vcl.ActnList, PCTResetGrid,
  cxVariants, cxDataUtils, cxContainer, cxDBEdit, cxLabel;

type
  TfrmLotSelectionVersionsOld = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnNewVersion: TToolButton;
    tvVersions: TcxGridDBTableView;
    lvVersions: TcxGridLevel;
    grdVersions: TcxGrid;
    dsVersions: TDataSource;
    tvVersionsID: TcxGridDBColumn;
    tvVersionsDescription: TcxGridDBColumn;
    tvVersionsLoginDate: TcxGridDBColumn;
    tvVersionsLoginBy: TcxGridDBColumn;
    tvVersionsLastUpdatedDate: TcxGridDBColumn;
    tvVersionsLastUpdateBy: TcxGridDBColumn;
    tvVersionsFinalVersionDate: TcxGridDBColumn;
    tvVersionsFinalVersionBy: TcxGridDBColumn;
    tvVersionCurrentAmount: TcxGridDBColumn;
    tvVersionsJobID: TcxGridDBColumn;
    tvVersionsEdit: TcxGridDBColumn;
    tvVersionsNew: TcxGridDBColumn;
    cmdCopyVersion: TFDCommand;
    tvVersionsVersionNumber: TcxGridDBColumn;
    datNewVersion: TFDQuery;
    datCopyVersion: TFDQuery;
    tvVersionsFinal: TcxGridDBColumn;
    datFinalVersion: TFDQuery;
    cxEditRepository1: TcxEditRepository;
    btnEditYes: TcxEditRepositoryButtonItem;
    btnEditNo: TcxEditRepositoryButtonItem;
    btnCopyYes: TcxEditRepositoryButtonItem;
    btnCopyNo: TcxEditRepositoryButtonItem;
    btnFinalYes: TcxEditRepositoryButtonItem;
    btnFinalNo: TcxEditRepositoryButtonItem;
    tvVersionsFinalized: TcxGridDBColumn;
    ToolButton1: TToolButton;
    btnAdmin: TToolButton;
    tvVersionsLastUpdateComments: TcxGridDBColumn;
    ToolButton2: TToolButton;
    tvVersionsRevisionStatus: TcxGridDBColumn;
    tvVersionsRevisionStatusDate: TcxGridDBColumn;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datVersions: TFDQuery;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    datVersionsID: TFDAutoIncField;
    datVersionsJobID: TIntegerField;
    datVersionsVersionNumber: TIntegerField;
    datVersionsDescription: TStringField;
    datVersionsLoginDate: TSQLTimeStampField;
    datVersionsLoginBy: TStringField;
    datVersionsLastUpdatedDate: TSQLTimeStampField;
    datVersionsLastUpdateBy: TStringField;
    datVersionsFinalVersionDate: TSQLTimeStampField;
    datVersionsFinalVersionBy: TStringField;
    datVersionsLastUpdateComments: TStringField;
    datVersionsRevisionStatus: TStringField;
    datVersionsRevisionStatusDate: TSQLTimeStampField;
    cxLabel1: TcxLabel;
    edtBuilder: TcxDBTextEdit;
    cxLabel2: TcxLabel;
    edtJobName: TcxDBTextEdit;
    cxLabel3: TcxLabel;
    edtJobNum: TcxDBTextEdit;
    btnRefresh: TPCTRefreshButton;
    datVersionsFinalized: TStringField;
    datVersionsProjectOptions: TIntegerField;
    tvVersionsProjectOptions: TcxGridDBColumn;
    qryCurrentAmount: TFDQuery;
    dsCurrentAmount: TDataSource;
    datVersionsCurrentAmount: TCurrencyField;
    procedure FormShow(Sender: TObject);
    procedure tvVersionsDblClick(Sender: TObject);
    procedure tvVersionsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnNewVersionClick(Sender: TObject);
    procedure datVersionsAfterOpen(DataSet: TDataSet);
    procedure btnEditYesPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure btnOpenCopyYesPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure btnFinalYesPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure tvVersionsEditGetProperties(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AProperties: TcxCustomEditProperties);
    procedure tvVersionsNewGetProperties(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AProperties: TcxCustomEditProperties);
    procedure tvVersionsFinalGetProperties(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AProperties: TcxCustomEditProperties);
    procedure btnAdminClick(Sender: TObject);
    procedure tvVersionsRevisionStatusStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvVersionsRevisionStatusPropertiesEditValueChanged(
      Sender: TObject);
  private
    FJobID: integer;
    FUserID: String;
    FRetailVersion: boolean;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property UserID: String read FUserID write FUserID;
    property RetailVersion: boolean read FRetailVersion write FRetailVersion;
  end;

var
  frmLotSelectionVersionsOld: TfrmLotSelectionVersionsOld;

implementation

{$R *.dfm}

uses udmOptionsSelector, ufrmOptionsSelectorDEF, ufrmLastUpdateCommentsDEF,
  ufrmViewOptionsSelector;

procedure TfrmLotSelectionVersionsOld.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datVersions.State in [dsEdit, dsinsert] then
  begin
  if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    datVersions.Post
  else
    datVersions.Cancel;
  end;
end;

procedure TfrmLotSelectionVersionsOld.FormShow(Sender: TObject);
begin
  btnAdmin.Enabled :=
    ((FUserID = 'Paul') or (FUserID = 'AustinP') or (FUserID = 'AndrewB') or (FUserID = 'JakeS') or (FUserID = 'DavidT'));

  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open();

  qryCurrentAmount.Close;
  qryCurrentAmount.ParamByName('JobID').AsInteger := FJobID;
  qryCurrentAmount.Open();

  datVersions.Close;
  datVersions.ParamByName('JobID').AsInteger := FJobID;
  datVersions.Open();
end;

procedure TfrmLotSelectionVersionsOld.datVersionsAfterOpen(DataSet: TDataSet);
begin
//  btnNewVersion.Enabled := DataSet.RecordCount = 0;
end;

procedure TfrmLotSelectionVersionsOld.acCancelExecute(Sender: TObject);
begin
  datVersions.Cancel;
end;

procedure TfrmLotSelectionVersionsOld.acSaveExecute(Sender: TObject);
begin
  if datVersions.State in [dsEdit, dsinsert] then datVersions.Post;
end;

procedure TfrmLotSelectionVersionsOld.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datVersions.Active and (datVersions.State in [dsEdit, dsinsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmLotSelectionVersionsOld.btnAdminClick(Sender: TObject);
begin
  btnRefresh.Click;
end;

procedure TfrmLotSelectionVersionsOld.btnEditYesPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  iRecordID : integer;
  sVersionID: String;
  frmOptionsSelectorDEF : TfrmOptionsSelectorDEF;
  frmLastUpdateCommentsDEF: TfrmLastUpdateCommentsDEF;
  bSaved: boolean;
begin
  inherited;
  if tvVersions.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crHourGlass;
  iRecordID := tvVersions.Controller.SelectedRecords[0].RecordIndex;
  sVersionID := VarToStr(tvVersions.DataController.GetValue(iRecordID, tvVersionsID.Index));

  if datVersions.FieldByName('FinalVersionDate').IsNull then
  begin
    frmOptionsSelectorDEF := TfrmOptionsSelectorDEF.Create(self);
    try
      frmOptionsSelectorDEF.JobID := FJobID;
      frmOptionsSelectorDEF.UserID := FUserID;
      frmOptionsSelectorDEF.VersionID := StrToIntDef(sVersionID,0);
      frmOptionsSelectorDEF.RetailVersion := FRetailVersion;
      frmOptionsSelectorDEF.ShowModal;
    finally
      frmOptionsSelectorDEF.Release;
      datVersions.Close;
      datVersions.ParamByName('JobID').AsInteger := FJobID;
      datVersions.Open();
    end;
  end
  else
  begin
    frmLastUpdateCommentsDEF := TfrmLastUpdateCommentsDEF.Create(Self);
    try
      frmLastUpdateCommentsDEF.JobID := FJobID;
      frmLastUpdateCommentsDEF.UserID := FUserID;
      frmLastUpdateCommentsDEF.ShowModal;
      bSaved := frmLastUpdateCommentsDEF.Saved;
    finally
      frmLastUpdateCommentsDEF.Release;
      if bSaved then
      begin
        frmOptionsSelectorDEF := TfrmOptionsSelectorDEF.Create(self);
        try
          frmOptionsSelectorDEF.JobID := FJobID;
          frmOptionsSelectorDEF.UserID := FUserID;
          frmOptionsSelectorDEF.VersionID := StrToIntDef(sVersionID,0);
          frmOptionsSelectorDEF.RetailVersion := FRetailVersion;
          frmOptionsSelectorDEF.ShowModal;
        finally
          frmOptionsSelectorDEF.Release;
          datVersions.Close;
          datVersions.ParamByName('JobID').AsInteger := FJobID;
          datVersions.Open();
        end;
      end
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmLotSelectionVersionsOld.btnFinalYesPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  iRecordID: integer;
  sVersionID: String;
begin
  if tvVersions.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvVersions.Controller.SelectedRecords[0].RecordIndex;
  sVersionID := VarToStr(tvVersions.DataController.GetValue(iRecordID, tvVersionsID.Index));

  if (MessageDlg('This will Finalize this version.'+#13+#10+'Continue?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    datFinalVersion.Close;
    datFinalVersion.ParamByName('JobID').AsInteger := FJobID;
    datFinalVersion.ParamByName('VersionID').AsInteger := StrToIntDef(sVersionID,0);
    datFinalVersion.ParamByName('UserID').AsString := FUserID;
    datFinalVersion.Open();
    datFinalVersion.Close;
  end;
  Screen.Cursor := crDefault;

  datVersions.Close;
  datVersions.ParamByName('JobID').AsInteger := FJobID;
  datVersions.Open();
end;

procedure TfrmLotSelectionVersionsOld.btnNewVersionClick(Sender: TObject);
var
  frmOptionsSelectorDEF : TfrmOptionsSelectorDEF;
  FVersionID : integer;
begin
  inherited;
  datVersions.Close;
  datVersions.ParamByName('JobID').AsInteger := FJobID;
  datVersions.Open();

//  if datVersions.RecordCount = 1 then
//  begin
//    FVersionID := datVersions.FieldByName('VersionID').AsInteger;
//  end
//  else
//  if datVersions.RecordCount = 0 then
//  begin
    datNewVersion.Close;
    datNewVersion.ParamByName('JobID').AsInteger := FJobID;
    datNewVersion.ParamByName('UserID').AsString := FUserID;
    datNewVersion.Open();
    FVersionID  := datNewVersion.FieldByName('VersionID').AsInteger;
//  end;
    datVersions.Close;

  frmOptionsSelectorDEF := TfrmOptionsSelectorDEF.Create(self);
  try
    frmOptionsSelectorDEF.JobID := FJobID;
    frmOptionsSelectorDEF.VersionID := FVersionID;
    frmOptionsSelectorDEF.UserID := FUserID;
    frmOptionsSelectorDEF.RetailVersion := FRetailVersion;
    frmOptionsSelectorDEF.ShowModal;
  finally
    frmOptionsSelectorDEF.Release;

    datVersions.Close;
    datVersions.ParamByName('JobID').AsInteger := FJobID;
    datVersions.Open();

    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmLotSelectionVersionsOld.btnOpenCopyYesPropertiesButtonClick(
  Sender: TObject; AButtonIndex: Integer);
var
  iRecordID, iNewVersionID: integer;
  sVersionID: String;
  frmOptionsSelectorDEF : TfrmOptionsSelectorDEF;
begin
  iNewVersionID := 0;
  if tvVersions.Controller.SelectedRecordCount < 1 then exit;
  Screen.Cursor := crHourGlass;
  iRecordID := tvVersions.Controller.SelectedRecords[0].RecordIndex;
  sVersionID := VarToStr(tvVersions.DataController.GetValue(iRecordID, tvVersionsID.Index));

  if (MessageDlg('This will copy the select version to a new version.'+#13+#10+'Continue?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    datCopyVersion.Close;
    datCopyVersion.ParamByName('JobID').AsInteger := FJobID;
    datCopyVersion.ParamByName('VersionID').AsInteger := StrToIntDef(sVersionID,0);
    datCopyVersion.ParamByName('UserID').AsString := FUserID;
    datCopyVersion.Open();
    if datCopyVersion.RecordCount = 1 then
    begin
      iNewVersionID := datCopyVersion.FieldByName('VersionID').AsInteger;
    end;
    datCopyVersion.Close;
    if iNewVersionID <> 0 then
    begin
      frmOptionsSelectorDEF := TfrmOptionsSelectorDEF.Create(self);
      try
        frmOptionsSelectorDEF.JobID := FJobID;
        frmOptionsSelectorDEF.UserID := FUserID;
        frmOptionsSelectorDEF.VersionID := iNewVersionID;
        frmOptionsSelectorDEF.RetailVersion := FRetailVersion;
        frmOptionsSelectorDEF.ShowModal;
      finally
        frmOptionsSelectorDEF.Release;
      end;
    end;
//    cmdCopyVersion.ParamByName('JobID').AsInteger := FJobID;
//    cmdCopyVersion.ParamByName('VersionID').AsInteger := StrToIntDef(sVersionID,0);
//    cmdCopyVersion.ParamByName('UserID').AsString := FUserID;
//    cmdCopyVersion.Execute();
  end;
  Screen.Cursor := crDefault;

  datVersions.Close;
  datVersions.ParamByName('JobID').AsInteger := FJobID;
  datVersions.Open();
end;

procedure TfrmLotSelectionVersionsOld.tvVersionsDblClick(Sender: TObject);
//var
//  iRecordID : integer;
//  sVersionID: String;
//  frmViewOptionsSelector: TfrmViewOptionsSelector;
begin
  inherited;
//  if tvVersions.Controller.SelectedRecordCount < 1 then exit;
//  IF not(FRetailVersion) then Exit;
//
//  Screen.Cursor := crHourGlass;
//  iRecordID := tvVersions.Controller.SelectedRecords[0].RecordIndex;
//  sVersionID := VarToStr(tvVersions.DataController.GetValue(iRecordID, tvVersionsID.Index));
//
//  frmViewOptionsSelector := TfrmViewOptionsSelector.Create(Self);
//  try
//    frmViewOptionsSelector.JobID := FJobID;
//    frmViewOptionsSelector.VersionID := StrToIntDef(sVersionID,0);;
//    frmViewOptionsSelector.UserID := FUserID;
//    frmViewOptionsSelector.ShowButtons := True;
//    frmViewOptionsSelector.ShowModal;
//  finally
//    frmViewOptionsSelector.Release;
//    Screen.Cursor := crDefault;
//  end;
end;

procedure TfrmLotSelectionVersionsOld.tvVersionsEditGetProperties(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
begin
  if (VarToStr(ARecord.Values[tvVersionsFinalized.Index]) = 'No') or btnAdmin.Down then
    AProperties := btnEditYes.Properties
  else
    AProperties := btnEditNo.Properties;
end;

procedure TfrmLotSelectionVersionsOld.tvVersionsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
  if (AItem = tvVersionsEdit) or
      (AItem = tvVersionsNew) or
       (AItem = tvVersionsFinal) or
        (AItem = tvVersionsRevisionStatus) or
         (AItem = tvVersionsRevisionStatusDate) then
    AAllow := True;
end;

procedure TfrmLotSelectionVersionsOld.tvVersionsFinalGetProperties(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
begin
  if VarToStr(ARecord.Values[tvVersionsFinalized.Index]) = 'No' then
    AProperties := btnFinalYes.Properties
  else
    AProperties := btnFinalNo.Properties;
end;

procedure TfrmLotSelectionVersionsOld.tvVersionsNewGetProperties(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AProperties: TcxCustomEditProperties);
begin
  if VarToStr(ARecord.Values[tvVersionsFinalized.Index]) = 'No' then
    AProperties := btnCopyYes.Properties
  else
    AProperties := btnCopyNo.Properties;
end;

procedure TfrmLotSelectionVersionsOld.tvVersionsRevisionStatusPropertiesEditValueChanged(
  Sender: TObject);
var
  Edit: TcxCustomEdit;
  Value: Double;
  View: TcxGridDBTableView;
  AnotherColumn: TcxGridColumn;
begin
  Edit := Sender as TcxCustomEdit;
  if Length(VartoStr(Edit.EditValue)) > 0 then
  begin
    Edit.PostEditValue; // To 'stick' the new value in the active cell
    View := grdVersions.FocusedView as TcxGridDBTableView;
    AnotherColumn := View.GetColumnByFieldName('RevisionStatusDate');
    View.DataController.SetEditValue(AnotherColumn.Index, Now, evsValue);
end;
end;

procedure TfrmLotSelectionVersionsOld.tvVersionsRevisionStatusStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
begin
  if VarToStr(ARecord.Values[AItem.Index]) = 'Active' then AStyle := dmOptionsSelector .styActive;
  if VarToStr(ARecord.Values[AItem.Index]) = 'Submitted' then AStyle := dmOptionsSelector.stySubmitted;
  if VarToStr(ARecord.Values[AItem.Index]) = 'Approved' then AStyle := dmOptionsSelector.styApproved;
  if VarToStr(ARecord.Values[AItem.Index]) = 'Cancelled' then AStyle := dmOptionsSelector.styCancelled;
end;

end.