unit ufrmHelpDeskNew;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, dxSkinsCore, cxGraphics, cxCheckBox, cxMemo, cxDBEdit,
  cxDropDownEdit, cxMaskEdit, cxCalendar, cxTextEdit, cxControls,
  cxContainer, cxEdit, cxLabel, StdCtrls, ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, PCTPageSetup, PCTPrintPreview, PCTPrint,
  ComCtrls, ToolWin, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  JvExControls, JvGradient, uGASBinder, dxPSGlbl, dxPSUtl, dxPSEngn,
  dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSCore, dxPSContainerLnk, cxLookAndFeels,
  cxLookAndFeelPainters, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, cxClasses, Data.DB,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPSLbxLnk,
  dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts, System.Actions, Vcl.ActnList,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, System.UITypes, Vcl.Grids,
  Vcl.DBGrids, System.StrUtils, System.IOUtils, Types, ShellAPI, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxCurrencyEdit, dxBarBuiltInMenu, cxPC;

type
  TfrmHelpDeskNew = class(TForm)
    pnlEmployee: TJvCaptionPanel;
    edtSupervisor: TcxDBTextEdit;
    edtTargetDate: TcxDBDateEdit;
    edtFirstName: TcxDBTextEdit;
    edtLastName: TcxDBTextEdit;
    edtDepartment: TcxDBTextEdit;
    edtTitle: TcxDBTextEdit;
    pnlWorkStation: TJvCaptionPanel;
    edLocation: TcxDBTextEdit;
    cbDeskPhone: TcxDBCheckBox;
    cbMobilePhone: TcxDBCheckBox;
    cbCompReqStandard: TcxDBCheckBox;
    mSoftware: TcxDBMemo;
    mNotes: TcxDBMemo;
    lblTitle: TLabel;
    lblTargetDT: TLabel;
    lblSupervisor: TLabel;
    lblRequestedBy: TLabel;
    lblDepartment: TLabel;
    lblFirstName: TLabel;
    lblLastName: TLabel;
    lblNote: TLabel;
    lblLocation: TLabel;
    lblCheck1: TLabel;
    lblCheck2: TLabel;
    lblCheck3: TLabel;
    lblTelco: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    lblSoftware: TLabel;
    lblNotes: TLabel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link2: TdxCustomContainerReportLink;
    dsMove: TDataSource;
    ActionList1: TActionList;
    dsEmployees: TDataSource;
    Label3: TLabel;
    dsRequestBy: TDataSource;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton3: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton2: TToolButton;
    Label1: TLabel;
    Label4: TLabel;
    dsTech: TDataSource;
    cbLaptop: TcxDBCheckBox;
    btnDocs: TButton;
    datMove: TFDQuery;
    qryRequestBy: TFDQuery;
    qryEmployees: TFDQuery;
    qryAllowHelpdesk: TFDQuery;
    qryTicketCount: TFDQuery;
    qryIsHelpdesk: TFDQuery;
    qryTech: TFDQuery;
    spSendSQLEmail: TFDStoredProc;
    btnTickets: TButton;
    cbWebCam: TcxDBCheckBox;
    pnlAssets: TJvCaptionPanel;
    tvAssets: TcxGridDBTableView;
    lvAssets: TcxGridLevel;
    grdAssets: TcxGrid;
    qryAssets: TFDQuery;
    dsAssets: TDataSource;
    tvAssetsAssetType: TcxGridDBColumn;
    tvAssetsMake: TcxGridDBColumn;
    tvAssetsModel: TcxGridDBColumn;
    tvAssetsServiceTag: TcxGridDBColumn;
    tvAssetsLocation: TcxGridDBColumn;
    tvAssetsFullName: TcxGridDBColumn;
    tvAssetsUserStatus: TcxGridDBColumn;
    tvAssetsAssignedDate: TcxGridDBColumn;
    tvAssetsgrdKey: TcxGridDBColumn;
    tvAssetsInstalledSoftware: TcxGridDBColumn;
    tvAssetsAssetID: TcxGridDBColumn;
    tvAssetsAssetAssetStatus: TcxGridDBColumn;
    pmAssetRefresh: TPopupMenu;
    Refresh1: TMenuItem;
    pnlWIBrentwood: TPanel;
    cbCompAppStandard: TcxDBCheckBox;
    cbCompAppAdobe: TcxDBCheckBox;
    cbCainetWareVision: TcxDBCheckBox;
    cbCompAppAcc: TcxDBCheckBox;
    cbDropBox: TcxDBCheckBox;
    pnlWIPleasanton: TPanel;
    cxDBCheckBox1: TcxDBCheckBox;
    cxDBCheckBox2: TcxDBCheckBox;
    cxDBCheckBox3: TcxDBCheckBox;
    cxDBCheckBox4: TcxDBCheckBox;
    cxDBCheckBox5: TcxDBCheckBox;
    cxDBCheckBox6: TcxDBCheckBox;
    cxPageControl1: TcxPageControl;
    tsBrentwood: TcxTabSheet;
    tsPleasanton: TcxTabSheet;
    pnlITUse: TJvCaptionPanel;
    lblTech: TLabel;
    lblDate: TLabel;
    lblADUID: TLabel;
    lblPCTID: TLabel;
    lblTelNum: TLabel;
    lblEmail: TLabel;
    lblMobileNum: TLabel;
    Label2: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    edPCTUID: TcxDBTextEdit;
    dePCTUID_DT: TcxDBDateEdit;
    deUID_DT: TcxDBDateEdit;
    edTeleNum: TcxDBTextEdit;
    edEmail: TcxDBTextEdit;
    deEmail_DT: TcxDBDateEdit;
    edMobileNum: TcxDBTextEdit;
    deMobileNum_DT: TcxDBDateEdit;
    edSysIDTag: TcxDBTextEdit;
    deCompleteDT: TcxDBDateEdit;
    cbUIDTech: TcxDBLookupComboBox;
    cbPCTUIDTech: TcxDBLookupComboBox;
    cbTeleNumTech: TcxDBLookupComboBox;
    cbEmailTech: TcxDBLookupComboBox;
    cbMobileNumTech: TcxDBLookupComboBox;
    cbCompletedBy: TcxDBLookupComboBox;
    mITNotes: TcxDBMemo;
    edtDeskPhoneNumber: TcxDBTextEdit;
    cbDeskPhoneNumberBy: TcxDBLookupComboBox;
    edtDeskPhoneNumberDate: TcxDBDateEdit;
    cbpctTodatShortCutBy: TcxDBLookupComboBox;
    edtpctTodatShortCutDate: TcxDBDateEdit;
    cbPrintersInstalledBy: TcxDBLookupComboBox;
    edtPrintersInstalledDate: TcxDBDateEdit;
    cbEmailSignatureBy: TcxDBLookupComboBox;
    edtEmailSignatureDate: TcxDBDateEdit;
    cbNetworkDrivesDate: TcxDBLookupComboBox;
    edtNetworkDrivesDate: TcxDBDateEdit;
    cbDesktopBy: TcxDBLookupComboBox;
    edtDesktopDate: TcxDBDateEdit;
    JvCaptionPanel1: TJvCaptionPanel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label32: TLabel;
    edtPCTUID: TcxDBTextEdit;
    edtPCTUIDDate: TcxDBDateEdit;
    edtUIDDate: TcxDBDateEdit;
    edtDoorCode: TcxDBTextEdit;
    edtDoorCodeDate: TcxDBDateEdit;
    edtMobileNumDatePleasanton: TcxDBDateEdit;
    CellPhoneSignatureDate: TcxDBDateEdit;
    edtSysIDTag: TcxDBTextEdit;
    edtCompleteDatePleasanton: TcxDBDateEdit;
    cbUIDTechBy: TcxDBLookupComboBox;
    cbPCTUIDTechBy: TcxDBLookupComboBox;
    cbDoorCodeBy: TcxDBLookupComboBox;
    cbMobileNumTechPleasanton: TcxDBLookupComboBox;
    cbCellPhoneSignatureBy: TcxDBLookupComboBox;
    cbCompletedByPleasanton: TcxDBLookupComboBox;
    mITNotesPleasanton: TcxDBMemo;
    cbOffice365AppsBy: TcxDBLookupComboBox;
    Office365AppsDate: TcxDBDateEdit;
    cbRingCentralBy: TcxDBLookupComboBox;
    edtRingCentralDate: TcxDBDateEdit;
    cbPrintersInstalledByPleasanton: TcxDBLookupComboBox;
    edtPrintersInstalledDatePleasanton: TcxDBDateEdit;
    cbEmailSignatureByPleasanton: TcxDBLookupComboBox;
    edtEmailSignatureDatePleasanton: TcxDBDateEdit;
    cbNetworkDrivesByPleasanton: TcxDBLookupComboBox;
    edtNetworkDrivesDatePleasanton: TcxDBDateEdit;
    cbAdobeAcrobatBy: TcxDBLookupComboBox;
    edtAdobeAcrobatDate: TcxDBDateEdit;
    edtMobileNumPleasanton: TcxDBTextEdit;
    Label33: TLabel;
    cbClosingRoomBy: TcxDBLookupComboBox;
    edtClosingRoomDate: TcxDBDateEdit;
    Label34: TLabel;
    cbDesktopByPleasanton: TcxDBLookupComboBox;
    edtDesktopDatePleasanton: TcxDBDateEdit;
    Label35: TLabel;
    cbpctTodatShortCutByPleasanton: TcxDBLookupComboBox;
    edtpctTodatShortCutDatePleasanton: TcxDBDateEdit;
    Label36: TLabel;
    Label37: TLabel;
    cbSeatingChartUpdatedBy: TcxDBLookupComboBox;
    edtSeatingChartUpdatedDate: TcxDBDateEdit;
    Label38: TLabel;
    cbSeatingChartUpdatedByPleasanton: TcxDBLookupComboBox;
    edtSeatingChartUpdatedDatePlesanton: TcxDBDateEdit;
    updHRComplete: TFDCommand;
    qryPctTodayMimic: TFDQuery;
    dsPctTodayMimic: TDataSource;
    qryFolderAccessMimic: TFDQuery;
    dsFolderAccessMimic: TDataSource;
    Label39: TLabel;
    edtFullName: TcxDBTextEdit;
    edtRequestedBy: TcxDBTextEdit;
    edtOffice: TcxDBTextEdit;
    edtPCTMimic: TcxDBTextEdit;
    edtFolderAcceessMimic: TcxDBTextEdit;
    ckTeams: TcxDBCheckBox;
    deTeleNum_DT: TcxDBDateEdit;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datMoveNewRecord(DataSet: TDataSet);
    procedure cbEmployeePropertiesCloseUp(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acCancelExecute(Sender: TObject);
    procedure datMoveBeforePost(DataSet: TDataSet);
    procedure cbUIDTechPropertiesChange(Sender: TObject);
    procedure cbPCTUIDTechPropertiesChange(Sender: TObject);
    procedure cbTeleNumTechPropertiesChange(Sender: TObject);
    procedure cbEmailTechPropertiesChange(Sender: TObject);
    procedure cbMobileNumTechPropertiesChange(Sender: TObject);
    procedure cbSysTechPropertiesChange(Sender: TObject);
    procedure cbCompletedByPropertiesChange(Sender: TObject);
    procedure btnTicketsClick(Sender: TObject);
    procedure datMoveAfterOpen(DataSet: TDataSet);
    procedure datMoveAfterPost(DataSet: TDataSet);
    procedure btnDocsClick(Sender: TObject);
    procedure cbDeskPhoneNumberByPropertiesChange(Sender: TObject);
    procedure cbpctTodatShortCutByPropertiesChange(Sender: TObject);
    procedure cbPrintersInstalledByPropertiesChange(Sender: TObject);
    procedure cbNetworkDrivesDatePropertiesChange(Sender: TObject);
    procedure cbDesktopByPropertiesChange(Sender: TObject);
    procedure Refresh1Click(Sender: TObject);
    procedure cbMobilePhoneClick(Sender: TObject);
    procedure cbDoorCodeByPropertiesChange(Sender: TObject);
    procedure cbMobileNumTechPleasantonPropertiesChange(Sender: TObject);
    procedure cbCellPhoneSignatureByPropertiesChange(Sender: TObject);
    procedure cbOffice365AppsByPropertiesChange(Sender: TObject);
    procedure cbAdobeAcrobatByPropertiesChange(Sender: TObject);
    procedure cbRingCentralByPropertiesChange(Sender: TObject);
    procedure cbClosingRoomByPropertiesChange(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure cbSeatingChartUpdatedByPropertiesChange(Sender: TObject);
    procedure edMobileNumEnter(Sender: TObject);
  private
    FUserID: String;
    FMoveID, FEmployeeID: integer;
    FSendEmail: boolean;
    { Private declarations }
    procedure SendSQLEmail(lstRecipients: String; slBody, slAttachments: TStringList;
      sSubject: String);
    function AllowHelpdesk(const sUserID: String): Boolean;
    function IsHelpdesk(const aUserID: String): Boolean;
    function GetDocCount(const aPath: String): integer;
  public
    { Public declarations }
    property MoveID: integer read FMoveID write FMoveID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmHelpDeskNew: TfrmHelpDeskNew;

implementation

uses udmHelpDeskRequest, udmGasBinder, ufrmNewHireTickets, ufrmShowEmailInfo,
  ufrmPhoneListDEF;

{$R *.dfm}

procedure TfrmHelpDeskNew.acCancelExecute(Sender: TObject);
begin
  datMove.Cancel;
end;

procedure TfrmHelpDeskNew.acSaveExecute(Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then datMove.Post;
end;

procedure TfrmHelpDeskNew.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datMove.Active and (datMove.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

function TfrmHelpDeskNew.AllowHelpdesk(const sUserID: String): Boolean;
begin
  Result := False;
  qryAllowHelpdesk.Close;
  qryAllowHelpdesk.ParamByName('UserID').AsString := sUserID;
  qryAllowHelpdesk.Open();
  if qryAllowHelpdesk.RecordCount = 1 then
  begin
    Result := qryAllowHelpdesk.FieldByName('AllowHelpDesk').AsBoolean;;
  end;
  qryAllowHelpdesk.Close;
end;

procedure TfrmHelpDeskNew.btnDocsClick(Sender: TObject);
begin
  if DirectoryExists('\\PCT-FS1\HelpDesk-Attachments\NewHires\'+IntToStr(FMoveID)) then
  begin
    ShellExecute(Handle,'open', PChar('\\PCT-FS1\HelpDesk-Attachments\NewHires\'+IntToStr(FMoveID)), nil, nil, SW_SHOWNORMAL);
  end
  else
  begin
    if (MessageDlg('Create Folder?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      ForceDirectories('\\PCT-FS1\HelpDesk-Attachments\NewHires\'+IntToStr(FMoveID));
      ShellExecute(Handle,'open', PChar('\\PCT-FS1\HelpDesk-Attachments\NewHires\'+IntToStr(FMoveID)), nil, nil, SW_SHOWNORMAL);
    end;
  end;
end;

procedure TfrmHelpDeskNew.btnTicketsClick(Sender: TObject);
var
  frmNewHireTickets: TfrmNewHireTickets;
begin
  frmNewHireTickets := TfrmNewHireTickets.Create(Self);
  try
    frmNewHireTickets.UserID := FUserID;
    frmNewHireTickets.NewHireID := FMoveID;
    frmNewHireTickets.ShowModal;
  finally
    frmNewHireTickets.Release;
  end;
end;

procedure TfrmHelpDeskNew.cbAdobeAcrobatByPropertiesChange(Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('AdobeAcrobatDate').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('AdobeAcrobatDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.cbCellPhoneSignatureByPropertiesChange(
  Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('CellPhoneSigntureDate').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('CellPhoneSigntureDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.cbClosingRoomByPropertiesChange(Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('ClosingRoomDate').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('ClosingRoomDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.cbCompletedByPropertiesChange(Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('Complete_DT').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('Complete_DT').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.cbDeskPhoneNumberByPropertiesChange(Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('DeskPhoneNumberDate').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('DeskPhoneNumberDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.cbDesktopByPropertiesChange(Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('DesktopDate').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('DesktopDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.cbDoorCodeByPropertiesChange(Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('DoorCodeDate').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('DoorCodeDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.cbEmailTechPropertiesChange(Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('Email_DT').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('Email_DT').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.cbEmployeePropertiesCloseUp(Sender: TObject);
begin
  if not(datMove.State in [dsEdit, dsinsert]) then datMove.Edit;
  datMove.FieldByName('FirstName').AsString := qryEmployees.FieldByName('FirstName').AsString;
  datMove.FieldByName('LastName').AsString := qryEmployees.FieldByName('LastName').AsString;
  datMove.FieldByName('Supervisor').AsString := qryEmployees.FieldByName('Manager').AsString;
  datMove.FieldByName('Department').AsString := qryEmployees.FieldByName('Department').AsString;
  datMove.FieldByName('Title').AsString := qryEmployees.FieldByName('Title').AsString;
  FEmployeeID := qryEmployees.FieldByName('ID').AsInteger;
end;

procedure TfrmHelpDeskNew.cbMobileNumTechPleasantonPropertiesChange(
  Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('MobileNum_DT').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('MobileNum_DT').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.cbMobileNumTechPropertiesChange(Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('MobileNum_DT').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('MobileNum_DT').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.cbMobilePhoneClick(Sender: TObject);
begin
  edMobileNum.Enabled := cbMobilePhone.Checked;
  cbMobileNumTech.Enabled := cbMobilePhone.Checked;
  deMobileNum_DT.Enabled := cbMobilePhone.Checked;
  edtMobileNumPleasanton.Enabled := cbMobilePhone.Checked;
  cbMobileNumTechPleasanton.Enabled := cbMobilePhone.Checked;
  edtMobileNumDatePleasanton.Enabled := cbMobilePhone.Checked;
end;

procedure TfrmHelpDeskNew.cbNetworkDrivesDatePropertiesChange(Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('NetworkDrivesDate').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('NetworkDrivesDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.cbOffice365AppsByPropertiesChange(Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('Office365AppsDate').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('Office365AppsDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.cbpctTodatShortCutByPropertiesChange(Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('pctTodatShortCutDate').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('pctTodatShortCutDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.cbPCTUIDTechPropertiesChange(Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('PCTUID_DT').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('PCTUID_DT').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.cbPrintersInstalledByPropertiesChange(
  Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('PrintersInstalledDate').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('PrintersInstalledDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.cbRingCentralByPropertiesChange(Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('RingCentralDate').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('RingCentralDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.cbSeatingChartUpdatedByPropertiesChange(
  Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('SeatingChartUpdatedDate').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('SeatingChartUpdatedDate').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.cbSysTechPropertiesChange(Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('Sys_DT').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('Sys_DT').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.cbTeleNumTechPropertiesChange(Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('TeleNum_DT').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('TeleNum_DT').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.cbUIDTechPropertiesChange(Sender: TObject);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if datMove.FieldByName('UID_DT').IsNull then
    begin
      if datMove.State in [dsEdit, dsInsert] then datMove.Edit;
      datMove.FieldByName('UID_DT').AsDateTime := Now;
    end;
  end;
end;

procedure TfrmHelpDeskNew.datMoveAfterOpen(DataSet: TDataSet);
begin
  qryTicketCount.Close;
  qryTicketCount.ParamByName('HewHireID').AsInteger := FMoveID;
  qryTicketCount.Open;
  btnTickets.Enabled :=
    (qryTicketCount.RecordCount = 1) and
      (qryTicketCount.FieldByName('TicketCount').AsInteger = 0) and
        (DataSet.RecordCount > 0);
  qryTicketCount.Close;

  qryAssets.Close;
  qryAssets.ParamByName('FullName').AsString := DataSet.FieldByName('FullName').AsString;
  qryAssets.Open();

  edMobileNum.Enabled := DataSet.FieldByName('MobilePhone').AsString = 'True';
  cbMobileNumTech.Enabled := DataSet.FieldByName('MobilePhone').AsString = 'True';
  deMobileNum_DT.Enabled := DataSet.FieldByName('MobilePhone').AsString = 'True';

  pnlWIBrentwood.Visible := True;
  pnlWIPleasanton.Visible := True;

  if DataSet.FieldByName('Office').AsString = 'Pleasanton' then
  begin
    pnlWIBrentwood.Visible := False;
    pnlWIPleasanton.Visible := True;
    cxPageControl1.ActivePage := tsPleasanton;
    end
  else
  begin
    pnlWIBrentwood.Visible := True;
    pnlWIPleasanton.Visible := False;
    cxPageControl1.ActivePage := tsBrentwood;
  end;
  FEmployeeID := DataSet.FieldByName('EmployeeID').AsInteger;
end;

procedure TfrmHelpDeskNew.datMoveAfterPost(DataSet: TDataSet);
begin
  FMoveID := DataSet.FieldByName('ID').AsInteger;
  qryTicketCount.Close;
  qryTicketCount.ParamByName('HewHireID').AsInteger := FMoveID;
  qryTicketCount.Open;
  btnTickets.Enabled :=
    (qryTicketCount.RecordCount = 1) and
      (qryTicketCount.FieldByName('TicketCount').AsInteger = 0) and
        (DataSet.RecordCount > 0);
  qryTicketCount.Close;

  qryAssets.Close;
  qryAssets.ParamByName('FullName').AsString := DataSet.FieldByName('FullName').AsString;
  qryAssets.Open();

  if not(DataSet.FieldByName('Complete_DT').IsNull) then
  begin
    updHRComplete.ParamByName('NewUserMoveID').AsInteger := DataSet.FieldByName('ID').AsInteger;
    updHRComplete.ParamByName('UserID').AsString := FUserID;
    updHRComplete.Execute();
  end;
end;

procedure TfrmHelpDeskNew.datMoveBeforePost(DataSet: TDataSet);
begin
  if (Length(DataSet.FieldByName('Department').AsString) = 0) then
  begin
    MessageDlg('Please enter the employee''s Department.', mtError, [mbOK],0);
    edtDepartment.SetFocus;
    Abort;
  end;

  if (Length(DataSet.FieldByName('FirstName').AsString) = 0) then
  begin
    MessageDlg('Please enter the employee''s First Name.', mtError, [mbOK],0);
    edtFirstName.SetFocus;
    Abort;
  end;

  if (Length(DataSet.FieldByName('LastName').AsString) = 0) then
  begin
    MessageDlg('Please enter the employee''s Last Name.', mtError, [mbOK],0);
    edtLastName.SetFocus;
    Abort;
  end;

  if (Length(DataSet.FieldByName('Supervisor').AsString) = 0) then
  begin
    MessageDlg('Please enter the employee''s Supervisor.', mtError, [mbOK],0);
    edtSupervisor.SetFocus;
    Abort;
  end;

  if (Length(DataSet.FieldByName('Title').AsString) = 0) then
  begin
    MessageDlg('Please enter the employee''s Job Title.', mtError, [mbOK],0);
    edtTitle.SetFocus;
    Abort;
  end;

  if DataSet.FieldByName('Target_DT').IsNull then
  begin
    MessageDlg('Please the Target Date of the move.', mtError, [mbOK],0);
    edtTargetDate.SetFocus;
    Abort;
  end;
end;

procedure TfrmHelpDeskNew.datMoveNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('RequestedDT').AsDateTime := Now;
  DataSet.FieldByName('RequestType').AsString := 'New Hire';
  FSendEmail := True;
end;

procedure TfrmHelpDeskNew.edMobileNumEnter(Sender: TObject);
var
  frmPhoneListDEF: TfrmPhoneListDEF;
begin
  if datMove.State in [dsEdit, dsInsert]  then datMove.Post;

  frmPhoneListDEF := TfrmPhoneListDEF.Create(Self);
  try
    frmPhoneListDEF.UserID := FUserID;
    frmPhoneListDEF.EmployeeID := FEmployeeID;
    frmPhoneListDEF.MoveID := FMoveID;
    frmPhoneListDEF.ShowModal;
  finally
    frmPhoneListDEF.Release;

    datMove.Close;
    datMove.ParamByName('ID').AsInteger := FMoveID;
    datMove.Open;

    mITNotes.SetFocus;
  end;
end;

procedure TfrmHelpDeskNew.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datMove.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datMove.Post;
    end;
  end;
end;

procedure TfrmHelpDeskNew.FormShow(Sender: TObject);
begin
  btnTickets.Visible := IsHelpdesk(FUserID);

  qryEmployees.Close;
  qryEmployees.Open;

  qryRequestBy.Close;
  qryRequestBy.Open;

  qryTech.Close;
  qryTech.Open;

  qryFolderAccessMimic.Close;
  qryFolderAccessMimic.Open();

  qryPctTodayMimic.Close;
  qryPctTodayMimic.Open();

  datMove.Close;
  datMove.ParamByName('ID').AsInteger := FMoveID;
  datMove.Open;

  if DirectoryExists('\\PCT-FS1\HelpDesk-Attachments\NewHires\'+IntToStr(FMoveID)) then
  begin
    btnDocs.Caption := 'Supporting Docs ('+ IntToStr(GetDocCount('\\PCT-FS1\HelpDesk-Attachments\NewHires\'+IntToStr(FMoveID)))+')';
  end;

  dxComponentPrinter1Link2.ReportTitle.Text := 'New Hire/Move Form';

  if AllowHelpdesk(FUserID) then
  begin
     pnlITUse.Visible := True;
  end
  else
  begin
    pnlITUse.Visible := False;
    Self.Height := Self.Height - (cxPageControl1.Height + pnlAssets.Height);
  end;

  cxPageControl1.HideTabs := True;
  cxPageControl1.ActivePageIndex := 0;
  pnlWIPleasanton.Top := pnlWIBrentwood.Top;
  ToolBar1.SetFocus;
end;

function TfrmHelpDeskNew.GetDocCount(const aPath: String): integer;
var
  LList: TStringDynArray;
  LSearchOption: TSearchOption;
begin
  Result := 0;
  LSearchOption := TSearchOption.soAllDirectories;
  LList := TDirectory.GetFiles(aPath, '*.*', LSearchOption);
  Result := Length(LList)
end;

function TfrmHelpDeskNew.IsHelpdesk(const aUserID: String): Boolean;
begin
  Result := False;
  qryIsHelpdesk.Close;
  qryIsHelpdesk.ParamByName('UserID').AsString := aUserID;
  qryIsHelpdesk.Open;
  Result :=
    (qryIsHelpdesk.RecordCount = 1) and (qryIsHelpdesk.FieldByName('IsHelpdesk').AsInteger > 0);
  qryIsHelpdesk.Close;
end;

procedure TfrmHelpDeskNew.Refresh1Click(Sender: TObject);
begin
  qryAssets.Close;
  qryAssets.ParamByName('FullName').AsString := datMove.FieldByName('FullName').AsString;
  qryAssets.Open();
end;

procedure TfrmHelpDeskNew.SendSQLEmail(lstRecipients: String; slBody,
  slAttachments: TStringList; sSubject: String);
var
  frmShowEmailInfo: TfrmShowEmailInfo;
begin
  if ContainsText(dmGasBinder.sServer,'SQLPROD') then
  begin
    spSendSQLEmail.ParamByName('@USER').Value := gasBinder.UserID;
    spSendSQLEmail.ParamByName('@SUBJECT').Value := sSubject;
    spSendSQLEmail.ParamByName('@RECIPIENTS').Value := lstRecipients;
    spSendSQLEmail.ParamByName('@HTMLBODY').Value := slBody.Text;
    spSendSQLEmail.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
    spSendSQLEmail.ExecProc;
  end
  else
  begin
    frmShowEmailInfo := TfrmShowEmailInfo.Create(self);
    try
      frmShowEmailInfo.Recipients := lstRecipients;
      frmShowEmailInfo.Subject := sSubject;
      frmShowEmailInfo.Body := slBody;
      frmShowEmailInfo.Attachments := slAttachments;
      frmShowEmailInfo.ShowModal;
    finally
      frmShowEmailInfo.Release;
    end;
  end;
end;

end.



