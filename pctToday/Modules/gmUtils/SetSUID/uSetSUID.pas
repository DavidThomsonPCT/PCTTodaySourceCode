unit uSetSUID;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Error, FireDAC.UI.Intf, FireDAC.Phys.Intf, FireDAC.Stan.Def,
  FireDAC.Stan.Pool, FireDAC.Stan.Async, FireDAC.Phys, FireDAC.Phys.MSSQL,
  FireDAC.Phys.MSSQLDef, FireDAC.VCLUI.Wait, FireDAC.Stan.Param, FireDAC.DatS,
  FireDAC.DApt.Intf, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, dxSkinsCore, Vcl.StdCtrls,
  cxTextEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids, Vcl.DBCtrls, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, cxDBData, cxClasses, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxGridCustomView, cxGrid, Vcl.Menus,
  Vcl.ComCtrls, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxDateRanges, System.ImageList, Vcl.ImgList, cxImageList, System.UITypes,
  dxScrollbarAnnotations, cxCurrencyEdit;

type
  TfrmComponentSUID = class(TForm)
    pnlMain: TPanel;
    pnlBottom: TPanel;
    btnSave: TButton;
    btnClose: TButton;
    qryUsers: TFDQuery;
    dsUsers: TDataSource;
    qryApplications: TFDQuery;
    dsApplications: TDataSource;
    qryComponentList: TFDQuery;
    dsComponentList: TDataSource;
    qryForms: TFDQuery;
    dsForms: TDataSource;
    qryCompoNameSUID: TFDQuery;
    dsCompoNameSUID: TDataSource;
    mCompoName: TFDMemTable;
    dsCompoName: TDataSource;
    pnlUsers: TPanel;
    Panel5: TPanel;
    Label1: TLabel;
    grdUsers: TcxGrid;
    tvUsers: TcxGridDBTableView;
    lvUsers: TcxGridLevel;
    tvUsersUserID: TcxGridDBColumn;
    pnlApps: TPanel;
    Panel6: TPanel;
    grdApps: TcxGrid;
    tvApps: TcxGridDBTableView;
    lvApps: TcxGridLevel;
    tvAppsAppID: TcxGridDBColumn;
    Label2: TLabel;
    pnlForms: TPanel;
    Panel7: TPanel;
    grdForms: TcxGrid;
    tvForms: TcxGridDBTableView;
    lvForms: TcxGridLevel;
    Label3: TLabel;
    tvFormsFormID: TcxGridDBColumn;
    pnlCompoSUID: TPanel;
    grdCompoSUID: TcxGrid;
    tvCompoSUID: TcxGridDBTableView;
    lvCompoSUID: TcxGridLevel;
    tvCompoSUIDComponentName: TcxGridDBColumn;
    tvCompoSUIDSUID: TcxGridDBColumn;
    Panel8: TPanel;
    Label4: TLabel;
    cmdUpdateSUID: TFDCommand;
    pmLiveDev: TPopupMenu;
    Development1: TMenuItem;
    Production1: TMenuItem;
    StatusBar1: TStatusBar;
    tvUsersStatus: TcxGridDBColumn;
    tvAppsActive: TcxGridDBColumn;
    btnByComponent: TButton;
    edtUser: TEdit;
    edtApp: TEdit;
    edtForm: TEdit;
    edtComponentName: TEdit;
    Label6: TLabel;
    Splitter1: TSplitter;
    Splitter2: TSplitter;
    Splitter3: TSplitter;
    tvCompoSUIDID: TcxGridDBColumn;
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure edtAppChange(Sender: TObject);
    procedure dsFormsDataChange(Sender: TObject; Field: TField);
    procedure Development1Click(Sender: TObject);
    procedure Production1Click(Sender: TObject);
    procedure tvUsersDblClick(Sender: TObject);
    procedure tvAppsDblClick(Sender: TObject);
    procedure tvFormsDblClick(Sender: TObject);
    procedure edtUserKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure edtUserChange(Sender: TObject);
    procedure edtAppKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure edtFormKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure btnByComponentClick(Sender: TObject);
  private
    { Private declarations }
    procedure DevelopmentProduction(const aServer: String);
    procedure FilterApps(const aAppID: String);
    procedure FilterComponentName(const aComponentName: String);
    procedure FilterForms(const aFormID: String);
    procedure FilterUsers(const aUserID: String);
    procedure FilterAll;
    procedure OpenDataSets();
    procedure Setservername();
    procedure UpdateSUID();
  public
    { Public declarations }
  end;

var
  frmComponentSUID: TfrmComponentSUID;

implementation

{$R *.dfm}

uses udmSUID, uSUIDbyComponent;

procedure TfrmComponentSUID.btnCloseClick(Sender: TObject);
begin
  if mCompoName.ChangeCount > 0 then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      UpdateSUID;
    end;
  end;
  Close;
end;

procedure TfrmComponentSUID.btnSaveClick(Sender: TObject);
begin
  UpdateSUID();
  // Comments
end;

procedure TfrmComponentSUID.btnByComponentClick(Sender: TObject);
var
  frmSUIDByComponent: TfrmSUIDByComponent;
begin
  frmSUIDByComponent := TfrmSUIDByComponent.Create(Self);
  frmSUIDByComponent.ShowModal;
  if Length(frmSUIDByComponent.ComponentName) > 0 then
  begin
    edtUser.Text := frmSUIDByComponent.UserID;
    edtApp.Text := frmSUIDByComponent.AppID;
    edtForm.Text := frmSUIDByComponent.FormID;
    edtComponentName.Text := frmSUIDByComponent.ComponentName;
  end;
  frmSUIDByComponent.Release;
end;

procedure TfrmComponentSUID.Development1Click(Sender: TObject);
begin
  Development1.Checked := True;
  Production1.Checked := False;
  dmSUID.congasBinder.Close;
  DevelopmentProduction('PCT-SQLPROD');
  FilterAll;
end;

procedure TfrmComponentSUID.DevelopmentProduction(const aServer: String);
begin
  dmSUID.congasBinder.Connected := False;
  dmSUID.congasBinder.Close;

  if Length(aServer) > 0 then
  begin
    dmSUID.congasBinder.ConnectionString :=
      'DriverID=MSSQL' +
      ';Server=' + aServer +
      ';Database=gasBinder' +
      ';OSAuthent=yes' +
      ';MARS_Connection=Yes ';
    dmSUID.congasBinder.Connected := True;
  end;
  OpenDataSets;
  SetServerName;
end;

procedure TfrmComponentSUID.dsFormsDataChange(Sender: TObject; Field: TField);
begin
  if qryForms.RecordCount = 1 then
  begin
    qryCompoNameSUID.Close;
    qryCompoNameSUID.Open();
    mCompoName.Close;
    mCompoName.Open;
    mCompoName.CopyDataSet(qryCompoNameSUID,[coStructure, coAppend]);
  end
  else
  begin
    qryCompoNameSUID.Close;
    mCompoName.Close;
  end;
end;

procedure TfrmComponentSUID.edtAppChange(Sender: TObject);
begin
  FilterAll;
end;

procedure TfrmComponentSUID.edtAppKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) or (Key =VK_TAB) then edtForm.SetFocus;
end;

procedure TfrmComponentSUID.edtFormKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) or (Key = VK_TAB) then edtComponentName.SetFocus;
end;

procedure TfrmComponentSUID.edtUserChange(Sender: TObject);
begin
 FilterAll;
end;

procedure TfrmComponentSUID.edtUserKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if (Key = VK_RETURN) or (Key =VK_TAB) then edtApp.SetFocus;
end;

procedure TfrmComponentSUID.FilterAll;
begin
  FilterUsers(edtUser.Text);
  FilterApps(edtApp.Text);
  FilterForms(edtForm.Text);
  FilterComponentName(edtComponentName.Text);
end;

procedure TfrmComponentSUID.FilterApps(const aAppID: String);
begin
  qryApplications.Filter := 'Upper(AppID) LIKE '+QuotedStr('%'+UpperCase(aAppID)+'%');
end;

procedure TfrmComponentSUID.FilterComponentName(const aComponentName: String);
begin
  mCompoName.Filter := 'Upper(ComponentName) LIKE '+QuotedStr('%'+UpperCase(aComponentName)+'%');
end;

procedure TfrmComponentSUID.FilterForms(const aFormID: String);
begin
  qryForms.Filter := 'Upper(FormID) LIKE '+QuotedStr('%'+UpperCase(aFormID)+'%');
end;

procedure TfrmComponentSUID.FilterUsers(const aUserID: String);
begin
  qryUsers.Filter := 'Upper(UserID) LIKE '+QuotedStr('%'+UpperCase(aUserID)+'%');
end;

procedure TfrmComponentSUID.FormShow(Sender: TObject);
begin
  SetServerName;
  OpenDataSets();

  with tvUsers.DataController.Filter do
  begin
    Clear;
    Root.BoolOperatorKind := fboAND;
    Root.AddItem(tvUsersStatus, foEqual, 'ENABLED', 'ENABLED');
    Active := True;
  end;
end;

procedure TfrmComponentSUID.OpenDataSets;
begin
  qryUsers.Close;
  qryApplications.Close;
  qryForms.Close;
  qryComponentList.Close;

  qryUsers.Open();
  qryApplications.Open();
  qryForms.Open();
  qryComponentList.Open();
end;

procedure TfrmComponentSUID.Production1Click(Sender: TObject);
begin
  Development1.Checked := False;
  Production1.Checked := True;
  DevelopmentProduction('PCT-SQLPROD');
  FilterAll;
end;

procedure TfrmComponentSUID.Setservername;
var
  sConnectionString : String;
  s,e: integer;
begin
  sConnectionString := dmSUID.congasBinder.ConnectionString;
  s := Pos(';Server=',sConnectionString);
  s := s + 8;
  sConnectionString := Copy(sConnectionstring,s,Length(sConnectionString)-1);
  e := Pos(';',sConnectionString)-1;
  StatusBar1.Panels[0].Text := Copy(sConnectionString,1,e);
end;

procedure TfrmComponentSUID.tvAppsDblClick(Sender: TObject);
var
  iRecordID : Integer;
begin
  iRecordID   := tvApps.Controller.SelectedRecords[0].RecordIndex;
  edtApp.Text := tvApps.DataController.GetValue(iRecordID, tvAppsAppID.Index);
end;

procedure TfrmComponentSUID.tvFormsDblClick(Sender: TObject);
var
  iRecordID : Integer;
begin
  iRecordID    := tvForms.Controller.SelectedRecords[0].RecordIndex;
  edtForm.Text := tvForms.DataController.GetValue(iRecordID, tvFormsFormID.Index);
end;

procedure TfrmComponentSUID.tvUsersDblClick(Sender: TObject);
var
  iRecordID : Integer;
begin
  iRecordID    := tvUsers.Controller.SelectedRecords[0].RecordIndex;
  edtUser.Text := tvUsers.DataController.GetValue(iRecordID, tvUsersUserID.Index);
end;

procedure TfrmComponentSUID.UpdateSUID();
var
  SUID: String;
begin
  if mCompoName.State in [dsEdit] then mCompoName.Post;

  mCompoName.DisableControls;
  mCompoName.Filtered := False;
  SUID := Copy(qryForms.FieldByName('UserSUID').AsString,1,1);
  try
    mCompoName.First;
    while not mCompoName.eof do
    begin
      SUID := SUID + mCompoName.FieldByName('SUID').AsString;
      mCompoName.Next;
    end;
  finally
    mCompoName.Filtered := True;
    mCompoName.First;

    cmdUpdateSUID.Params.ParamByName('UserID').AsString := qryForms.FieldByName('UserID').AsString;
    cmdUpdateSUID.Params.ParamByName('AppID').AsString := qryForms.FieldByName('AppID').AsString;
    cmdUpdateSUID.Params.ParamByName('FormID').AsString := qryForms.FieldByName('FormID').AsString;
    cmdUpdateSUID.Params.ParamByName('SUID').AsString := SUID;
    cmdUpdateSUID.Execute();
  end;
  mCompoName.EnableControls;

  edtUser.SetFocus;
end;

end.
