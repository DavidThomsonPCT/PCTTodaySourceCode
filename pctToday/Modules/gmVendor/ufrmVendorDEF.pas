unit ufrmVendorDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, Vcl.ExtCtrls,
  cxGraphics, cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer,
  cxEdit, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, cxDBData, cxTextEdit, cxCalendar, cxDBLookupComboBox,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxGridCustomView, cxGrid, Vcl.StdCtrls, cxMemo, cxDBEdit,
  System.Actions, Vcl.ActnList, PCTPageSetup, PCTPrintPreview, PCTPrint,
  Vcl.ComCtrls, Vcl.ToolWin, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd,
  dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPSCore, cxMaskEdit,
  cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxImageComboBox, cxLabel,
  cxDBLabel, Datasnap.DBClient, Datasnap.Provider, cxHyperLinkEdit,
  System.UITypes, dxScrollbarAnnotations, Vcl.Buttons, dxmdaset, dxPSPrVwAdv,
  dxPSPrVwRibbon, System.StrUtils, Vcl.Menus, dxPScxDBEditorLnks, dxPSTextLnk,
  cxCheckBox, ShellAPI, System.IOUtils, System.Types, Vcl.Grids, Vcl.DBGrids,
  cxCurrencyEdit, JvExExtCtrls, JvExtComponent, JvCaptionPanel, dxUIAClasses;

type
  TcxIMageComboBoxPropertiesAccess = class(TcxImageComboBoxProperties);

type
  TfrmVendorDEF = class(TForm)
    pnlTop: TPanel;
    pnlVendor: TPanel;
    pnlContact: TPanel;
    pnlFollowUp: TPanel;
    datVendor: TADODataSet;
    qryContact: TADODataSet;
    datFollowUp: TADODataSet;
    dsVendor: TDataSource;
    dsContact: TDataSource;
    dsFollowUp: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    tbSeparator1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    btnPrint: TPCTPrint;
    btnPrintPreview: TPCTPrintPreview;
    btnPrintSetup: TPCTPageSetup;
    ToolButton4: TToolButton;
    btnAdminMode: TToolButton;
    acNew: TAction;
    dxComponentPrinter1: TdxComponentPrinter;
    qryProjectType: TADODataSet;
    dsProjectType: TDataSource;
    qryActionTaken: TADOQuery;
    dsActionTaken: TDataSource;
    OpenDialog1: TOpenDialog;
    qryProductLines: TADODataSet;
    dsProductLines: TDataSource;
    cmdProductLines: TADOCommand;
    datProductLines: TdxMemData;
    datProductLinesProductLineID: TIntegerField;
    datProductLinesProductLineName: TStringField;
    ToolButton2: TToolButton;
    datProductLinesSortOrder: TIntegerField;
    datProductLinesMaterial: TBooleanField;
    datProductLinesLabor: TBooleanField;
    pmContact: TPopupMenu;
    NewContact1: TMenuItem;
    cxLookAndFeelController1: TcxLookAndFeelController;
    datProductLinesShowroom: TBooleanField;
    qryMainContact: TADODataSet;
    dsMainContact: TDataSource;
    spUpdateVendorBusinessLinks: TADOStoredProc;
    datProductLinesMaterialLabor: TIntegerField;
    Label14: TLabel;
    btnBusinessLinkDocs: TButton;
    qryGetStatus: TADODataSet;
    qryAddresses: TADODataSet;
    dsAddresses: TDataSource;
    pnlContactInfo: TJvCaptionPanel;
    grdContact: TcxGrid;
    tvContact: TcxGridDBTableView;
    tvContactID: TcxGridDBColumn;
    tvContactVendorID: TcxGridDBColumn;
    tvContactFirst_Name: TcxGridDBColumn;
    tvContactLast_Name: TcxGridDBColumn;
    tvContactTitle: TcxGridDBColumn;
    tvContactPhone: TcxGridDBColumn;
    tvContactCell: TcxGridDBColumn;
    tvContactFax: TcxGridDBColumn;
    tvContactEmail: TcxGridDBColumn;
    lvContact: TcxGridLevel;
    btnNewContact: TButton;
    pnlFollowUpInfo: TJvCaptionPanel;
    grdFollowUp: TcxGrid;
    tvFollowUp: TcxGridDBTableView;
    tvFollowUpLogin_Date: TcxGridDBColumn;
    tvFollowUpUser_Name: TcxGridDBColumn;
    tvFollowUpContact: TcxGridDBColumn;
    tvFollowUpComments: TcxGridDBColumn;
    tvFollowUpActionTaken: TcxGridDBColumn;
    tvFollowUpFollowUp_Date: TcxGridDBColumn;
    lvFollowUp: TcxGridLevel;
    pnlVendorInfo: TJvCaptionPanel;
    Label1: TLabel;
    cbVendorList: TcxImageComboBox;
    edtVendorName: TcxDBTextEdit;
    Label9: TLabel;
    edtStatus: TcxTextEdit;
    Label12: TLabel;
    edtLisence: TcxDBTextEdit;
    Label13: TLabel;
    cbMainContactID: TcxDBLookupComboBox;
    Label8: TLabel;
    edtWebSite: TcxDBHyperLinkEdit;
    Label11: TLabel;
    edtComments: TcxDBMemo;
    edtLoggedDate: TcxDBDateEdit;
    Label16: TLabel;
    edtLoggedBy: TcxDBTextEdit;
    Label15: TLabel;
    gbProductLines: TGroupBox;
    grdPL: TcxGrid;
    tvPL: TcxGridDBTableView;
    tvPLProductLineID: TcxGridDBColumn;
    tvPLProductLineName: TcxGridDBColumn;
    tvPLMaterial: TcxGridDBColumn;
    tvPLLabor: TcxGridDBColumn;
    tvPLSortOrder: TcxGridDBColumn;
    tvPLShowroom: TcxGridDBColumn;
    lvPL: TcxGridLevel;
    pnlVendorAddresses: TJvCaptionPanel;
    grdAddresses: TcxGrid;
    tvAddresses: TcxGridDBTableView;
    tvAddressesID: TcxGridDBColumn;
    tvAddressesVendorID: TcxGridDBColumn;
    tvAddressesLocationName: TcxGridDBColumn;
    tvAddressesStreetNumber: TcxGridDBColumn;
    tvAddressesStreetName: TcxGridDBColumn;
    tvAddressesSuitePOBox: TcxGridDBColumn;
    tvAddressesCity: TcxGridDBColumn;
    tvAddressesState: TcxGridDBColumn;
    tvAddressesZipCode: TcxGridDBColumn;
    tvAddressesMainPhone: TcxGridDBColumn;
    tvAddressesWebSite: TcxGridDBColumn;
    tvAddressesContact: TcxGridDBColumn;
    tvAddressesComment: TcxGridDBColumn;
    tvAddressesLoggedBy: TcxGridDBColumn;
    tvAddressesLoggedDate: TcxGridDBColumn;
    lvAddresses: TcxGridLevel;
    Button1: TButton;
    tvContactClosedDate: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvFollowUpCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvFollowUpColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnAdminModeClick(Sender: TObject);
    procedure cbVendorListPropertiesCloseUp(Sender: TObject);
    procedure grdContactEnter(Sender: TObject);
    procedure grdFollowUpEnter(Sender: TObject);
    procedure cdsContactNewRecord(DataSet: TDataSet);
    procedure datFollowUpNewRecord(DataSet: TDataSet);
    procedure datVendorAfterPost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datVendorBeforePost(DataSet: TDataSet);
    procedure cdsContactBeforePost(DataSet: TDataSet);
    procedure datFollowUpBeforePost(DataSet: TDataSet);
    procedure btnBusinessLinkDocsClick(Sender: TObject);
    procedure tvPLEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvPLProductLineNameStylesGetContentStyle(
      Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
      AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
    procedure datVendorNewRecord(DataSet: TDataSet);
    procedure NewContact1Click(Sender: TObject);
    procedure tvContactCellClick(Sender: TcxCustomGridTableView;
      ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
      AShift: TShiftState; var AHandled: Boolean);
    procedure tvContactEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnNewContactClick(Sender: TObject);
    procedure edtStatusEnter(Sender: TObject);
    procedure tvAddressesEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvAddressesDblClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
  private
    FVendorID: integer;
    FUserID: string;
    procedure CheckForPost;
    procedure GetVendor(const aVendorID: integer);
    procedure GetContacts(const aVendorID: integer);
    procedure GetFollowUps(const aVendorID: integer);
    procedure GetProductLines(const aVendorID: integer);
    procedure SetVendorComboBox(const aVendorName: String);
    procedure GetBusinessDocCount();
    procedure GetAddresses(const aVendorID: integer);
    { Private declarations }
  public
    { Public declarations }
    property VendorID: integer read FVendorID write FVendorID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmVendorDEF: TfrmVendorDEF;

implementation

{$R *.dfm}

uses udmVendor, ugasBinder, ufrmVendorContactList, ufrmVendorOpenClosed,
  ufrmVendorAddressDEF;

{ TfrmVendorDEF }

procedure TfrmVendorDEF.acCancelExecute(Sender: TObject);
begin
  datVendor.Cancel;
  datFollowUp.Cancel;

//  datVendor.Close;
//  datFollowUp.Close;
//
//  btnAdminMode.Down := False;
//  btnAdminModeClick(Self);
//
  GetVendor(FVendorID);
  GetContacts(FVendorID);
  GetFollowUps(FVendorID);
  GetProductLines(FVendorID);
end;

procedure TfrmVendorDEF.acSaveExecute(Sender: TObject);
var
  bMaterial, bLabor: boolean;
begin
  if datVendor.State in [dsEdit, dsInsert] then datVendor.Post;
  if datFollowUp.State in [dsEdit, dsInsert] then datFollowUp.Post;
  if datProductLines.State in [dsEdit] then datProductLines.Post;

  Screen.Cursor := crSQLWait;
  datProductLines.DisableControls;
  datProductLines.First;
  while not datProductLines.eof do
  begin
    if datProductLines.FieldByName('MaterialLabor').IsNull then
    begin
      bMaterial := False;
      bLabor := False;
    end
    else
    if datProductLines.FieldByName('MaterialLabor').AsInteger = 1 then
    begin
      bMaterial := True;
      bLabor := False;
    end
    else
    if datProductLines.FieldByName('MaterialLabor').AsInteger = 0 then
    begin
      bMaterial := False;
      bLabor := True;
    end
    else
    if datProductLines.FieldByName('MaterialLabor').AsInteger = 2 then
    begin
      bMaterial := True;
      bLabor := True;
    end;

    cmdProductLines.Parameters.ParamByName('VendorID').Value := FVendorID;
    cmdProductLines.Parameters.ParamByName('ProductLineID').Value := datProductLines.FieldByName('ProductLineID').AsInteger;
    cmdProductLines.Parameters.ParamByName('Material').Value := bMaterial;
    cmdProductLines.Parameters.ParamByName('Labor').Value := bLabor;
    cmdProductLines.Parameters.ParamByName('Showroom').Value := datProductLines.FieldByName('Showroom').AsBoolean;
    cmdProductLines.Execute;
    datProductLines.Next;
  end;
  datProductLines.EnableControls;
  Screen.Cursor := crDefault;
  GetProductLines(FVendorID);
end;

procedure TfrmVendorDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    ((datVendor.Active) and (datVendor.State in [dsEdit, dsInsert])) or
    ((datFollowUp.Active) and (datFollowUp.State in [dsEdit, dsInsert])) or
    ((datProductLines.Active) and (datProductLines.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmVendorDEF.btnAdminModeClick(Sender: TObject);
var
  I: Integer;
begin
  CheckForPost;

  for I := 0 to ComponentCount - 1 do
  begin
    if (components[i]).Tag = 1 then
    begin
      TcxControl(components[i]).Enabled := btnAdminMode.Down;
    end;
  end;

  if btnAdminMode.Down then
  begin
    edtVendorName.Visible := True;
    edtVendorName.SetFocus;
    grdContact.Enabled := True;
    acNew.Enabled := True;
    edtWebSite.Properties.ReadOnly := False;
    edtStatus.Enabled := True;
  end
  else
  begin
    ToolBar1.SetFocus;
    grdContact.Enabled := False;
    acNew.Enabled := False;
    edtWebSite.Properties.ReadOnly := True;
    edtStatus.Enabled := False;
  end;
end;

procedure TfrmVendorDEF.btnBusinessLinkDocsClick(Sender: TObject);
var
  FolderName : string;
begin
  inherited;
  Screen.Cursor := crSQLWait;
  FolderName :=
    gasBinder.BusinessFolderLink + datVendor.FieldByName('CompanyName').AsString;
  if DirectoryExists(FolderName) then
  begin
    ShellExecute(Application.Handle, 'open', 'explorer.exe',
      PChar('/open,"' + FolderName+'"'), nil, SW_NORMAL);
  end
  else
  begin
    if (MessageDlg('Folder does not exist.'+#13+#10+'Do you want to create it?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      ForceDirectories(FolderName);
      ShellExecute(Application.Handle, 'open', 'explorer.exe',
        PChar('/open,"' + FolderName+'"'), nil, SW_NORMAL);
    end;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmVendorDEF.btnNewContactClick(Sender: TObject);
var
  frmVendorContactList : TfrmVendorContactList;
begin
  CheckForPost;
  frmVendorContactList := TfrmVendorContactList.Create(Self);
  try
    frmVendorContactList.VendorID := FVendorID;
    frmVendorContactList.UserID := FUserID;
    frmVendorContactList.ShowModal;
  finally
    frmVendorContactList.Release;
    GetContacts(FVendorID);
  end;
end;

procedure TfrmVendorDEF.Button1Click(Sender: TObject);
var
  frmVendorAddressDEF : TfrmVendorAddressDEF;
begin
  frmVendorAddressDEF := TfrmVendorAddressDEF.Create(Self);
  try
    frmVendorAddressDEF.AddressID := 0;
    frmVendorAddressDEF.VendorID := FVendorID;
    frmVendorAddressDEF.UserID := FUserID;
    frmVendorAddressDEF.ShowModal;
  finally
    frmVendorAddressDEF.Release;
    GetAddresses(FVendorID);
  end;
end;

procedure TfrmVendorDEF.cbVendorListPropertiesCloseUp(Sender: TObject);
begin
  CheckForPost;

  FVendorID := cbVendorList.Properties.Items[cbVendorList.ItemIndex].Value;

  GetVendor(FVendorID);
  GetContacts(FVendorID);
  GetFollowUps(FVendorID);
end;

procedure TfrmVendorDEF.cdsContactBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('First_Name').AsString) = 0 then
  begin
    MessageDlg('Please enter a Contact Name', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmVendorDEF.cdsContactNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('VendorID').AsInteger := FVendorID;
  DataSet.FieldByName('Login_Date').AsDateTime := Now;
  DataSet.FieldByName('Login_By').AsString := FUserID;
end;

procedure TfrmVendorDEF.CheckForPost;
begin
  if ((datVendor.Active) and (datVendor.State in [dsEdit, dsInsert])) or
     ((datFollowUp.Active) and (datFollowUp.State in [dsEdit, dsInsert])) then
  begin
    if (MessageDlg('Change have been made.'+#13+#10+'Do you want to save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      acSaveExecute(Self);
    end
    else
    begin
      acCancelExecute(Self);
    end;
  end;
end;

procedure TfrmVendorDEF.datFollowUpBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('NextFollowUp').IsNull then
  begin
    MessageDlg('The next followup date is required.'+#13+#10 +'Please enter a date.', mtInformation, [mbOK], 0);
    Abort;
  end;

  if Dataset.FieldByName('ActionTaken').IsNull then
  begin
    MessageDlg('The Action Taken field is required.'+#13+#10+'Please choose from the list.', mtInformation, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmVendorDEF.datFollowUpNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('VendorID').AsInteger := FVendorID;
  DataSet.FieldByName('LoggedIn_Date').AsDateTime := Now;
  DataSet.FieldByName('LoggedIn_By').AsString := FUserID;
end;

procedure TfrmVendorDEF.datVendorAfterPost(DataSet: TDataSet);
begin
  FVendorID := DataSet.FieldByName('VendorID').AsInteger;
  GetContacts(FVendorID);
  GetFollowUps(FVendorID);
  GetBusinessDocCount();
end;

procedure TfrmVendorDEF.datVendorBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('CompanyName').AsString) = 0 then
  begin
    MessageDlg('Please enter a Company Name', mtError, [], 0);
    Abort;
  end;
end;

procedure TfrmVendorDEF.datVendorNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmVendorDEF.edtStatusEnter(Sender: TObject);
var
  frmVendorOpenClosed: TfrmVendorOpenClosed;
begin
  inherited;
  CheckForPost;

  frmVendorOpenClosed := TfrmVendorOpenClosed.Create(Self);
  try
    frmVendorOpenClosed.VendorID := FVendorID;
    frmVendorOpenClosed.UserID := FUserID;
    frmVendorOpenClosed.ShowModal;
  finally
    frmVendorOpenClosed.Release;
    GetVendor(FVendorID);
  end;
  Toolbar1.Setfocus;
end;

procedure TfrmVendorDEF.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  CheckForPost;
end;

procedure TfrmVendorDEF.FormShow(Sender: TObject);
begin
  btnAdminMode.Enabled := dmVendor.IsAdmin(FUserID);

  qryActionTaken.Close;
  qryActionTaken.Open;

  qryProjectType.Close;
  qryProjectType.Open;

  qryMainContact.Close;
  qryMainContact.Parameters.ParamByName('VendorID').Value := FVendorID;
  qryMainContact.Open;

  GetVendor(FVendorID);
  GetAddresses(FVendorID);
  GetContacts(FVendorID);
  GetFollowUps(FVendorID);
  GetProductLines(FVendorID);

  tvContact.DataController.Filter.BeginUpdate;
  try
    tvContact.DataController.Filter.Root.Clear;
    tvContact.DataController.Filter.Root.AddItem
          (tvContactClosedDate, foEqual, NULL,'Open');
  finally
    tvContact.DataController.Filter.Active := True;
    tvContact.DataController.Filter.EndUpdate;
  end;
end;

procedure TfrmVendorDEF.GetAddresses(const aVendorID: integer);
begin
  qryAddresses.Close;
  qryAddresses.Parameters.ParamByName('VendorID').Value := aVendorID;
  qryAddresses.Open;
end;

procedure TfrmVendorDEF.GetBusinessDocCount;
var
  LList: TStringDynArray;
  I, FileCount: Integer;
  LSearchOption: TSearchOption;
  FolderName: String;
  Attributes: Word;
begin
  FileCount := 0;
  if (datVendor.Active) then
  begin
    FolderName := gasBinder.BusinessFolderLink + datVendor.FieldByName('CompanyName').AsString + '\';
    if DirectoryExists(FolderName) then
    begin
      LSearchOption := TSearchOption.soAllDirectories;
      LList := TDirectory.GetFiles(FolderName, '*.*', LSearchOption);
      FileCount := 0;
      for I := 0 to Length(LList) - 1 do
      begin
        Attributes := FileGetAttr(LList[I]);
        if not((Attributes and faHidden) = faHidden) then Inc(FileCount);
      end;
    end;
    btnBusinessLinkDocs.Caption := 'Docs Available '+ IntToStr(FileCount);
    btnBusinessLinkDocs.Enabled := True;
  end
  else
  begin
    btnBusinessLinkDocs.Caption := 'Docs Available 0';
    btnBusinessLinkDocs.Enabled := False;
  end;
end;

procedure TfrmVendorDEF.GetContacts(const aVendorID: integer);
begin
  qryContact.Close;
  qryContact.Parameters.ParamByName('VendorID').Value := aVendorID;
  qryContact.Open;
end;

procedure TfrmVendorDEF.GetFollowUps(const aVendorID: integer);
begin
  datFollowUp.Close;
  datFollowUp.Parameters.ParamByName('VendorID').Value := aVendorID;
  datFollowUp.Open;
end;

procedure TfrmVendorDEF.GetProductLines(const aVendorID: integer);
begin
  qryProductLines.Close;
  qryProductLines.Parameters.ParamByName('VendorID').Value := aVendorID;
  qryProductLines.Open;

  datProductLines.Close;
  datProductLines.Open;
  while not qryProductLines.eof do
  begin
    datProductLines.Insert;
    datProductLines.FieldByName('ProductLineID').AsInteger := qryProductLines.FieldByName('ProductLineID').AsInteger;
    datProductLines.FieldByName('ProductLineName').AsString := qryProductLines.FieldByName('ProductLineName').AsString;

    if not(qryProductLines.FieldByName('Material').IsNull) then
      datProductLines.FieldByName('Material').AsBoolean := qryProductLines.FieldByName('Material').AsBoolean;

    if not(qryProductLines.FieldByName('Labor').IsNull) then
      datProductLines.FieldByName('Labor').AsBoolean := qryProductLines.FieldByName('Labor').AsBoolean;

    if not(qryProductLines.FieldByName('MaterialLabor').IsNull) then
      datProductLines.FieldByName('MaterialLabor').AsInteger := qryProductLines.FieldByName('MaterialLabor').AsInteger;
    datProductLines.FieldByName('Showroom').AsBoolean := qryProductLines.FieldByName('Showroom').AsBoolean;
    datProductLines.FieldByName('SortOrder').AsInteger := qryProductLines.FieldByName('SortOrder').AsInteger;
    datProductLines.Post;
    qryProductLines.Next;
  end;
  qryProductLines.Close;
end;

procedure TfrmVendorDEF.GetVendor(const aVendorID: integer);
begin
  edtStatus.Text := 'No Status';
  datVendor.Close;
  datVendor.Parameters.ParamByName('VendorID').Value := aVendorID;
  datVendor.Open;

  if datVendor.RecordCount = 1 then
  begin
    ToolBar1.SetFocus;
    GetBusinessDocCount;
    qryGetStatus.Close;
    qryGetStatus.Parameters.ParamByName('VendorID').Value := aVendorID;
    qryGetStatus.Open;
    if qryGetStatus.RecordCount = 1 then
    begin
      edtStatus.Text := qryGetStatus.FieldByName('Status').AsString;
    end;
    qryGetStatus.Close;
  end
  else
  begin
    btnAdminMode.Down := True;
    btnAdminModeClick(Self);
    edtStatus.Enabled := False;
  end;
end;

procedure TfrmVendorDEF.grdContactEnter(Sender: TObject);
begin
  if datVendor.State in [dsInsert] then
  begin
    MessageDlg('Please Post Vendor data before creating a new Contact', mtWarning, [mbOK], 0);
    ToolBar1.SetFocus;
  end;
end;

procedure TfrmVendorDEF.grdFollowUpEnter(Sender: TObject);
begin
  if datVendor.State in [dsInsert] then
  begin
    MessageDlg('Please Post Vendor data before creating a new FollowUp', mtWarning, [mbOK], 0);
    ToolBar1.SetFocus;
  end;
end;

procedure TfrmVendorDEF.NewContact1Click(Sender: TObject);
var
  frmVendorContactList : TfrmVendorContactList;
begin
  CheckForPost;
  frmVendorContactList := TfrmVendorContactList.Create(Self);
  try
    frmVendorContactList.VendorID := FVendorID;
    frmVendorContactList.UserID := FUserID;
    frmVendorContactList.ShowModal;
  finally
    frmVendorContactList.Release;
    GetContacts(FVendorID);
  end;
end;

procedure TfrmVendorDEF.SetVendorComboBox(const aVendorName: String);
var
  AItem : TcxImageComboBoxItem;
begin
  AItem := TcxImageComboBoxPropertiesAccess(cbVendorList.Properties).FindItemByText(aVendorName);
  cbVendorList.ItemIndex := AItem.Index;
end;

procedure TfrmVendorDEF.tvAddressesDblClick(Sender: TObject);
var
  frmVendorAddressDEF : TfrmVendorAddressDEF;
  iAddressID, iRecordID: integer;
begin
  if tvAddresses.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvAddresses.Controller.SelectedRecords[0].RecordIndex;
  iAddressID := StrToIntDef(VarToStr(tvAddresses.DataController.GetValue(iRecordID, tvAddressesID.Index)),0);

  frmVendorAddressDEF := TfrmVendorAddressDEF.Create(Self);
  try
    frmVendorAddressDEF.AddressID := iAddressID;
    frmVendorAddressDEF.VendorID := FVendorID;
    frmVendorAddressDEF.UserID := FUserID;
    frmVendorAddressDEF.ShowModal;
  finally
    frmVendorAddressDEF.Release;
    GetAddresses(FVendorID);
  end;
end;

procedure TfrmVendorDEF.tvAddressesEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmVendorDEF.tvContactCellClick(Sender: TcxCustomGridTableView;
  ACellViewInfo: TcxGridTableDataCellViewInfo; AButton: TMouseButton;
  AShift: TShiftState; var AHandled: Boolean);
//var
//  frmVendorContactList : TfrmVendorContactList;
begin
//  Screen.Cursor := crSQLWait;
//  frmVendorContactList := TfrmVendorContactList.Create(Self);
//  try
//    frmVendorContactList.VendorID := FVendorID;
//    frmVendorContactList.UserID := FUserID;
//    frmVendorContactList.ShowModal;
//  finally
//    frmVendorContactList.Release;
//  end;
//  Screen.Cursor := crDefault;
end;

procedure TfrmVendorDEF.tvContactEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmVendorDEF.tvFollowUpCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
      (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmVendorDEF.tvFollowUpColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmVendorDEF.tvFollowUpEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  if Sender.Controller.SelectedRecordCount <> 0 then AAllow := False;
end;

procedure TfrmVendorDEF.tvFollowUpEditKeyDown(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
  Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

procedure TfrmVendorDEF.tvPLEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  sMaterial: String;
begin
  AAllow := False;
  if (AItem = tvPLMaterial) then
  begin
    AAllow := True;
  end;
  sMaterial := tvPL.DataController.GetDisplayText(tvPL.Controller.SelectedRecords[0].RecordIndex,tvPLMaterial.Index);
  if (AItem = tvPLShowroom) and (sMaterial = 'Material') then AAllow := True;
end;

procedure TfrmVendorDEF.tvPLProductLineNameStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  ProductLine: String;
begin
  ProductLine := VarToStr(ARecord.Values[AItem.Index]);
  if (ContainsText(ProductLine, 'Manager')) then aStyle := gasBinder.styAccountManager;
  if (ContainsText(ProductLine, 'Design Service')) then AStyle := gasBinder.styDesign;
  if (ContainsText(ProductLine, 'Cabinet')) then AStyle := gasBinder.styCabinets;
  if (ContainsText(ProductLine, 'Solid Surface')) then AStyle := gasBinder.stySolidSurface;
  if (ContainsText(ProductLine, 'Flooring')) then AStyle := gasBinder.styFlooring;
  if (ContainsText(ProductLine, 'Tile')) then AStyle := gasBinder.styTile;
  if (ContainsText(ProductLine, 'Wood')) then AStyle := gasBinder.styWood;
  if (ContainsText(ProductLine, 'Carpet')) then AStyle := gasBinder.styCarpet;
  if (ContainsText(ProductLine, 'Appliance')) then AStyle := dmVendor.styAppliances;
  if (ContainsText(ProductLine, 'Window Covering')) then AStyle := gasBinder.styWindow;end;
end.
