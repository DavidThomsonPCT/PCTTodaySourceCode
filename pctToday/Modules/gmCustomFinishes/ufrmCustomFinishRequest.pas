unit ufrmCustomFinishRequest;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Vcl.Menus, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Vcl.StdCtrls, cxButtons, System.ImageList,
  Vcl.ImgList, cxImageList, System.Actions, Vcl.ActnList, Vcl.ToolWin,
  Vcl.ActnMan, Vcl.ActnCtrls, Vcl.PlatformDefaultStyleActnCtrls, cxControls,
  cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, cxDBEdit,
  cxTextEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxCheckBox,
  cxMemo, cxCurrencyEdit, cxHyperLinkEdit, frxClass, frCoreClasses, frxDBSet,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxDBData, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, Vcl.ComCtrls, dxCore, cxDateUtils, System.UITypes,
  cxImage, frxExportBaseDialog, frxExportPDF, System.IOUtils, IdMessage,
  IdBaseComponent, IdComponent, IdTCPConnection, IdTCPClient, IdAttachmentFile,
  IdExplicitTLSClientServerBase, IdMessageClient, IdSMTPBase, IdSMTP, System.StrUtils;

type
  TfrmCustomFinishRequest = class(TForm)
    ActionManager1: TActionManager;
    ActionToolBar1: TActionToolBar;
    acSave: TAction;
    acCancel: TAction;
    acPictures: TAction;
    acPrint: TAction;
    cxImageList1: TcxImageList;
    btnSampleDoor: TcxButton;
    btnCancel: TcxButton;
    pnlDoorInfo: TJvCaptionPanel;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label7: TLabel;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtSalesInitial: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    Label6: TLabel;
    edtJobLocation: TcxDBTextEdit;
    edtCustomerExpectedDelivery: TcxDBDateEdit;
    Panel1: TPanel;
    pnlRequest: TJvCaptionPanel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label16: TLabel;
    Label17: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    cbSampleCategory: TcxDBComboBox;
    cbFinishMaterialType: TcxDBComboBox;
    cbWoodType: TcxDBLookupComboBox;
    edtCustomMaterialName: TcxDBTextEdit;
    Panel2: TPanel;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    Label29: TLabel;
    Label30: TLabel;
    cxDBCheckBox1: TcxDBCheckBox;
    cxDBCheckBox2: TcxDBCheckBox;
    cxDBCheckBox3: TcxDBCheckBox;
    cxDBCheckBox4: TcxDBCheckBox;
    cxDBCheckBox5: TcxDBCheckBox;
    cxDBCheckBox6: TcxDBCheckBox;
    cxDBCheckBox7: TcxDBCheckBox;
    cxDBCheckBox8: TcxDBCheckBox;
    qryWoods: TFDQuery;
    dsWoods: TDataSource;
    datApproval: TFDQuery;
    dsApproval: TDataSource;
    datCCMain: TFDQuery;
    dsCCMain: TDataSource;
    qryRoles: TFDQuery;
    dsRoles: TDataSource;
    cbPrimaryContact: TcxDBLookupComboBox;
    edColorDescription: TcxDBMemo;
    cbSheen: TcxDBComboBox;
    edtCustomer_Expected_Delivery: TcxDBDateEdit;
    qryDoorStyles: TFDQuery;
    dsDoorStyles: TDataSource;
    cbDoorStyles: TcxDBLookupComboBox;
    cbGlazeType: TcxDBComboBox;
    cbGlazeColor: TcxDBComboBox;
    pnlFormula: TJvCaptionPanel;
    pnlDoorOrder: TJvCaptionPanel;
    pnlCustomerApproval: TJvCaptionPanel;
    pnlFollowUps: TJvCaptionPanel;
    Label27: TLabel;
    edtFormulaLink: TcxDBHyperLinkEdit;
    Label28: TLabel;
    dbApproval: TcxDBDateEdit;
    Label31: TLabel;
    edtExpireDate: TcxDBDateEdit;
    Label32: TLabel;
    qry999Job: TFDQuery;
    ds999Job: TDataSource;
    Label33: TLabel;
    edtMfgStart: TcxDBDateEdit;
    Label34: TLabel;
    edtSampleCommittedDeliveryDate: TcxDBDateEdit;
    Label35: TLabel;
    btnOrderDoors: TcxButton;
    btnSalesSigned: TcxButton;
    frxDBStainLabel: TfrxDBDataset;
    frxStainLabel: TfrxReport;
    qryStainLabel: TFDQuery;
    dsFollowUps: TDataSource;
    datFollowUps: TFDQuery;
    grdFollowUp: TcxGrid;
    tvFollowUp: TcxGridDBTableView;
    tvFollowUpLoggedInDate: TcxGridDBColumn;
    tvFollowUpLoggedInBy: TcxGridDBColumn;
    tvFollowUpContact: TcxGridDBColumn;
    tvFollowUpFollowUpNotes: TcxGridDBColumn;
    tvFollowUpFollowUpDate: TcxGridDBColumn;
    lvFollowUp: TcxGridLevel;
    edt999Part: TcxDBTextEdit;
    updPCJobData: TFDCommand;
    edtPCTCCNum: TcxCurrencyEdit;
    qryDoorStyle: TFDQuery;
    dsDoorStyle: TDataSource;
    edtDoorQty: TcxDBCurrencyEdit;
    cbDoorConstruction: TcxDBLookupComboBox;
    cbOutsideEdge: TcxDBLookupComboBox;
    cbInsideEdge: TcxDBLookupComboBox;
    cbAppliedMolding: TcxDBLookupComboBox;
    cbPanelDetail: TcxDBLookupComboBox;
    qryConstructions: TFDQuery;
    dsConstructions: TDataSource;
    qryOutsideEdges: TFDQuery;
    dsOutsideEdges: TDataSource;
    qryInsideEdges: TFDQuery;
    dsInsideEdges: TDataSource;
    qryAppliedMoldings: TFDQuery;
    dsAppliedMoldings: TDataSource;
    qryPanelDetails: TFDQuery;
    dsPanelDetails: TDataSource;
    qryDoorProfile: TFDQuery;
    frxSampleDoorProfile: TfrxReport;
    frxDBSampleDoor: TfrxDBDataset;
    frxSampleDoorCustom: TfrxReport;
    frxPDFExport1: TfrxPDFExport;
    IdSMTP1: TIdSMTP;
    IdMessage1: TIdMessage;
    qryCopy: TFDQuery;
    lbPaintCommittedDeliveryDate: TLabel;
    edtPaintCommittedDeliveryDate: TcxDBDateEdit;
    cxButton1: TcxButton;
    qryLabels: TFDQuery;
    frxDBLabels: TfrxDBDataset;
    frxLabels: TfrxReport;
    edtRequestType: TcxDBTextEdit;
    edtDueDate: TcxDBDateEdit;
    acCancelFinish: TAction;
    gbMisc: TGroupBox;
    Label36: TLabel;
    dbSentApproval: TcxDBDateEdit;
    Label37: TLabel;
    cbSampleSentVia: TcxDBComboBox;
    Label38: TLabel;
    dbCustomerApproved: TcxDBDateEdit;
    gbEdgeBanding: TGroupBox;
    Label25: TLabel;
    Label26: TLabel;
    Label40: TLabel;
    edtEBColorNEW: TcxDBTextEdit;
    edtEBProductCodeNEW: TcxDBTextEdit;
    edtEBSupplierNEW: TcxDBTextEdit;
    gbPricing: TGroupBox;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    edtPricingSetup: TcxDBTextEdit;
    edtPricingDeposit: TcxDBTextEdit;
    edtPricingLF: TcxDBTextEdit;
    Label44: TLabel;
    edConstructionStyle: TcxDBComboBox;
    spSendSQLEmail: TFDStoredProc;
    acAdmin: TAction;
    edtdbPCTCCNum: TcxDBCurrencyEdit;
    qryIsAdmin: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure btnOrderDoorsClick(Sender: TObject);
    procedure tvFollowUpColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvFollowUpCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvFollowUpEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvFollowUpEditKeyDown(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; AEdit: TcxCustomEdit; var Key: Word;
      Shift: TShiftState);
    procedure datFollowUpsNewRecord(DataSet: TDataSet);
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure datCCMainAfterPost(DataSet: TDataSet);
    procedure btnSalesSignedClick(Sender: TObject);
    procedure acPrintExecute(Sender: TObject);
    procedure btnSampleDoorClick(Sender: TObject);
    procedure datCCMainNewRecord(DataSet: TDataSet);
    procedure datApprovalAfterPost(DataSet: TDataSet);
    procedure acPicturesExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cbDoorStylesPropertiesEditValueChanged(Sender: TObject);
    procedure datApprovalNewRecord(DataSet: TDataSet);
    procedure datApprovalBeforePost(DataSet: TDataSet);
    procedure cbFinishMaterialTypePropertiesChange(Sender: TObject);
    procedure cxButton1Click(Sender: TObject);
    procedure acCancelFinishExecute(Sender: TObject);
    procedure cbWoodTypePropertiesChange(Sender: TObject);
    procedure acAdminExecute(Sender: TObject);
  private
    FJobID: integer;
    FCustomColor: integer;
    FRequestType: String;
    FUserID: String;
    FFullHeight, FIsNew: boolean;
    FCCID: integer;
    FCAID: integer;
    FFinishCategory: string;
    procedure ConfigureSMTPForIPRelay;
    procedure CopyCC(const aCustomColor: integer);
    procedure SendEmail;
    function IsAdmin(Const aUserID: String): boolean;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property CustomColor: integer read FCustomColor write FCustomColor;
    property RequestType: String read FRequestType write FRequestType;
    property FullHeight: boolean read FFullHeight write FFullHeight;
    property CCID: integer read FCCID write FCCID;
    property CAID: integer read FCAID write FCAID;
    property UserID: String read FUserID write FUserID;
    property FinishCategory: string read FFinishCategory write FFinishCategory;
  end;

var
  frmCustomFinishRequest: TfrmCustomFinishRequest;

const
  Host = 'precisioncabinets-com.mail.protection.outlook.com';
  Port = '25';
  DoorEmail = 'DoorSampleRequests@PrecisionCabinets.com';
//  DoorEmail = 'DavidThomson@PrecisionCabinets.com';

implementation

{$R *.dfm}

uses udmCustomFinishes, ufrmSampleDoorDEF, ufrmCustomFinishesImages, ufrmSampleDoorNewDEF;

procedure TfrmCustomFinishRequest.acAdminExecute(Sender: TObject);
begin
  edtPCTCCNum.Visible := False;
  edtdbPCTCCNum.Visible := True;
end;

procedure TfrmCustomFinishRequest.acCancelExecute(Sender: TObject);
begin
  datCCMain.Cancel;
  datApproval.Cancel;
  datFollowUps.Cancel;
end;

procedure TfrmCustomFinishRequest.acCancelFinishExecute(Sender: TObject);
begin
  if (MessageDlg('Are you sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    datCCMain.Edit;
    datCCMain.FieldByName('Cancelled_Finish').AsDateTime := Now ;
    datCCMain.Post;

    datApproval.Edit;
    datApproval.FieldByName('Cancelled_Approval').AsDateTime := Now;
    datApproval.Post;

    MessageDlg('Custom Finish Cancelled.', mtInformation, [mbOK], 0);
    Close;
  end;
end;

procedure TfrmCustomFinishRequest.acPicturesExecute(Sender: TObject);
var
  frmCustomFinishesImages: TfrmCustomFinishesImages;
begin
  frmCustomFinishesImages := TfrmCustomFinishesImages.Create(Self);
  try
    frmCustomFinishesImages.CAID := FCAID;
    frmCustomFinishesImages.JobNum := StrToIntDef(edtJobNum.Text,0);
    frmCustomFinishesImages.UserID := FUserID;
    frmCustomFinishesImages.ShowModal;
  finally
    frmCustomFinishesImages.Release;
  end;
end;

procedure TfrmCustomFinishRequest.acPrintExecute(Sender: TObject);
begin
  dmCustomFinishes.qryCustomFinishes.Close;
  dmCustomFinishes.qryCustomFinishes.Parameters.ParamByName('CCID').Value := FCCID;
  dmCustomFinishes.qryCustomFinishes.Parameters.ParamByName('JobID').Value := FJobID;
  dmCustomFinishes.qryCustomFinishes.Parameters.ParamByName('CAID').Value := FCAID;
  dmCustomFinishes.qryCustomFinishes.Open();

  if dmCustomFinishes.frxCustomFinishes.PrepareReport then dmCustomFinishes.frxCustomFinishes.ShowPreparedReport
end;

procedure TfrmCustomFinishRequest.acSaveExecute(Sender: TObject);
begin
  if datCCMain.State in dsEditModes then datCCMain.Post;
  if datApproval.State in dsEditModes then datApproval.Post;
  if datFollowUps.State in dsEditModes then datFollowUps.Post;
  if FIsNew then SendEmail;
end;

procedure TfrmCustomFinishRequest.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datCCMain.Active and (datCCMain.State in dsEditModes)) or
     (datApproval.Active and (datApproval.State in dsEditModes)) or
      (datFollowUps.Active and (datFollowUps.State in dsEditModes));

  acCancel.Enabled := acSave.Enabled;
  acCancelFinish.Enabled := not(acSave.Enabled);
end;

procedure TfrmCustomFinishRequest.btnOrderDoorsClick(Sender: TObject);
var
  frmSampleDoorNewDEF : TfrmSampleDoorNewDEF;
  FSampleJobID: integer;
  TempDir, TempFile: string;
  PDFExport: TfrxPDFExport;
begin
  if edtDoorQty.Value = 0 then
  begin
    MessageDlg('Please enter # of Doors Needed.', mtWarning, [mbOK], 0);
    exit;
  end;

  if datCCMain.State in dsEditModes then datCCMain.Post;
  if datApproval.State in dsEditModes then datApproval.Post;
  if datFollowUps.State in dsEditModes then datFollowUps.Post;

  if Length(edt999Part.Text) = 0 then
  begin
    frmSampleDoorNewDEF := TfrmSampleDoorNewDEF.Create(self);
    try
      frmSampleDoorNewDEF.JobID := FJobID;
      frmSampleDoorNewDEF.UserID := FUserID;
      frmSampleDoorNewDEF.DoorCount := ROUND(edtDoorQty.Value);
      frmSampleDoorNewDEF.CCID := FCCID;
      if not(datCCMain.FieldByName('DueDate').IsNull) then frmSampleDoorNewDEF.DueDate := edtDueDate.Date;
      frmSampleDoorNewDEF.ShowModal;
    finally
      FSampleJobID := frmSampleDoorNewDEF.NewSampleJobID;
      frmSampleDoorNewDEF.Release;
      Screen.Cursor := crDefault;
    end;

    if FSampleJobID <> 0 then
    begin
      qryDoorProfile.Close;

      if not(datCCMain.State in dsEditModes) then datCCMain.Edit;
      datCCMain.FieldByName('SampleJobID').AsInteger := FSampleJobID;
      datCCMain.Post;

      qry999Job.Close;
      qry999Job.ParamByName('JobID').AsInteger := FSampleJobID;
      qry999Job.Open();
    end;

    qryDoorProfile.Close;
    qryDoorProfile.ParamByName('CAID').AsInteger := FCAID;
    qryDoorProfile.ParamByName('CCID').AsInteger := FCCID;
    qryDoorProfile.Open();

    if FSampleJobID <> 0 then
    begin
      TempDir := TPath.GetTempPath;
      TempFile := TempDir+IntToStr(FCAID)+'.pdf';

      {$region 'Testing'}
    //  if cbDoorConstruction.Enabled then
    //  begin
    //    if frxSampleDoorCustom.PrepareReport then frxSampleDoorCustom.ShowPreparedReport
    //  end
    //  else
    //  begin
    //    if frxSampleDoorProfile.PrepareReport then frxSampleDoorProfile.ShowPreparedReport;
    //  end;
      {$endregion}

      PDFExport := TfrxPDFExport.Create(nil);
      try
        if cbDoorConstruction.Enabled then
        begin
          frxSampleDoorCustom.PrepareReport;
          PDFExport.FileName := TempFile;
          PDFExport.ShowDialog := False; // skip export dialog
          PDFExport.OpenAfterExport := False; // open after saving
          frxSampleDoorCustom.Export(PDFExport);
        end
        else
        begin
          frxSampleDoorProfile.PrepareReport;
          PDFExport.FileName := TempFile;
          PDFExport.ShowDialog := False; // skip export dialog
          PDFExport.OpenAfterExport := False; // open after saving
          frxSampleDoorProfile.Export(PDFExport);
        end;
      finally
        PDFExport.Free;
      end;
    //
      ConfigureSMTPForIPRelay;
      IdMessage1.Clear;

      IdMessage1.From.Address := Trim(DoorEmail);
      IdMessage1.From.Name    := '';

      IdMessage1.Recipients.Clear;
      IdMessage1.Recipients.EmailAddresses := Trim(DoorEmail);

      IdMessage1.Subject := 'Door Sample:' + qryDoorProfile.FieldByName('SampleJobNum').AsString;

      IdMessage1.ContentType := 'multipart/mixed';
      if FileExists(TempFile) then
          TIdAttachmentFile.Create(IdMessage1.MessageParts, TempFile)
        else
          raise Exception.Create('Attachment file not found.');
      try
        IdSMTP1.Connect;
        try
          IdSMTP1.Send(IdMessage1);
          ShowMessage('Email sent.');
        finally
          IdSMTP1.Disconnect;
        end;
      except
        on E: Exception do
          ShowMessage('Error sending email: ' + E.Message);
      end;
    end;
  end;
end;

procedure TfrmCustomFinishRequest.btnSalesSignedClick(Sender: TObject);
begin
  qryStainLabel.Close;
  qryStainLabel.ParambyName('CCID').AsInteger := FCCID;
  qryStainLabel.Open;
  if frxStainLabel.PrepareReport then frxStainLabel.ShowPreparedReport;
  qryStainLabel.Close;
end;

procedure TfrmCustomFinishRequest.btnSampleDoorClick(Sender: TObject);
begin
  qryDoorProfile.Close;
  qryDoorProfile.ParamByName('CAID').AsInteger := FCAID;
  qryDoorProfile.ParamByName('CCID').AsInteger := FCCID;
  qryDoorProfile.Open();

  if cbDoorConstruction.Enabled then
  begin
    if frxSampleDoorCustom.PrepareReport then frxSampleDoorCustom.ShowPreparedReport
  end
  else
  begin
    if frxSampleDoorProfile.PrepareReport then frxSampleDoorProfile.ShowPreparedReport;
  end;

//  dmCustomFinishes.qryCustomFinishes.Close;
//  dmCustomFinishes.qryCustomFinishes.Parameters.ParamByName('CCID').Value := FCCID;
//  dmCustomFinishes.qryCustomFinishes.Parameters.ParamByName('JobID').Value := FJobID;
//  dmCustomFinishes.qryCustomFinishes.Parameters.ParamByName('CAID').Value := FCAID;
//  dmCustomFinishes.qryCustomFinishes.Open();
//
//  dmCustomFinishes.frxDoorSamples.Variables['SampleJobNum'] := '0';
//  if dmCustomFinishes.frxDoorSamples.PrepareReport then dmCustomFinishes.frxDoorSamples.ShowPreparedReport
end;

procedure TfrmCustomFinishRequest.cbDoorStylesPropertiesEditValueChanged(
  Sender: TObject);
var
  iOPID: integer;
begin
  iOPID := StrToIntDef(VarToStr(TcxDBLookupComboBox(Sender).EditValue),0);

  cbDoorConstruction.Enabled := iOPID = 711;
  cbOutsideEdge.Enabled := iOPID = 711;
  cbInsideEdge.Enabled := iOPID = 711;
  cbAppliedMolding.Enabled := iOPID = 711;
  cbPanelDetail.Enabled := iOPID = 711;

  qryDoorStyle.Close;
  qryDoorStyle.ParamByName('OPID').AsInteger := iOPID;
  qryDoorStyle.Open();
end;

procedure TfrmCustomFinishRequest.cbFinishMaterialTypePropertiesChange(
  Sender: TObject);
begin
  btnOrderDoors.Enabled := cbFinishMaterialType.ItemIndex <> 0;
  edtPaintCommittedDeliveryDate.Visible := cbFinishMaterialType.ItemIndex = 0;
  lbPaintCommittedDeliveryDate.Visible := cbFinishMaterialType.ItemIndex = 0;
end;

procedure TfrmCustomFinishRequest.cbWoodTypePropertiesChange(Sender: TObject);
begin
  edtCustomMaterialName.Enabled := ContainsText(cbWoodType.Text,'Custom');
end;

procedure TfrmCustomFinishRequest.ConfigureSMTPForIPRelay;
begin
  IdSMTP1.Host := Host;
  IdSMTP1.Port := StrToIntDef(Trim(Port), 25);

  IdSMTP1.Username := '';
  IdSMTP1.Password := '';
  IdSMTP1.AuthType := satNone;
end;

procedure TfrmCustomFinishRequest.CopyCC(const aCustomColor: integer);
begin
  qryCopy.Close;
  qryCopy.ParamByName('CustomColorNumber').AsInteger := aCustomColor;
  qryCopy.Open();
  if qryCopy.RecordCount = 1 then
  begin
    datCCMain.Edit;
    datCCMain.FieldbyName('Color_Description').AsString := qryCopy.FieldbyName('Color_Description').AsString;
    datCCMain.FieldbyName('Sheen').AsString := qryCopy.FieldbyName('Sheen').AsString;
    datCCMain.FieldbyName('FinishCategory').AsString := qryCopy.FieldbyName('FinishCategory').AsString;
    datCCMain.FieldbyName('WoodTypeID').AsInteger := qryCopy.FieldbyName('WoodTypeID').AsInteger;
    datCCMain.FieldbyName('CustomMaterialName').AsString := qryCopy.FieldbyName('CustomMaterialName').AsString;
    datCCMain.FieldbyName('GlazeType').AsString := qryCopy.FieldbyName('GlazeType').AsString;
    datCCMain.FieldbyName('GlazeColor').AsString := qryCopy.FieldbyName('GlazeColor').AsString;
    datCCMain.FieldbyName('Distress_WH').AsBoolean := qryCopy.FieldbyName('Distress_WH').AsBoolean;
    datCCMain.FieldbyName('Distress_KO').AsBoolean := qryCopy.FieldbyName('Distress_KO').AsBoolean;
    datCCMain.FieldbyName('Distress_Rub').AsBoolean := qryCopy.FieldbyName('Distress_Rub').AsBoolean;
    datCCMain.FieldbyName('Distress_WireBrushed').AsBoolean := qryCopy.FieldbyName('Distress_WireBrushed').AsBoolean;
    datCCMain.FieldbyName('Distress_Gouge').AsBoolean := qryCopy.FieldbyName('Distress_Gouge').AsBoolean;
    datCCMain.FieldbyName('Distress_Cracks').AsBoolean := qryCopy.FieldbyName('Distress_Cracks').AsBoolean;
    datCCMain.FieldbyName('Distress_Dent').AsBoolean := qryCopy.FieldbyName('Distress_Dent').AsBoolean;
    datCCMain.FieldbyName('Distress_Honed').AsBoolean := qryCopy.FieldbyName('Distress_Honed').AsBoolean;

    datApproval.Edit;
    datApproval.FieldbyName('Price_Group').AsString := qryCopy.FieldbyName('Price_Group').AsString;
    datApproval.FieldbyName('PrimaryContact').AsString := qryCopy.FieldbyName('PrimaryContact').AsString;
    datApproval.FieldbyName('DoorStyleOPID').AsInteger := qryCopy.FieldbyName('DoorStyleOPID').AsInteger;
    datApproval.FieldbyName('DoorConstructionID').AsInteger := qryCopy.FieldbyName('DoorConstructionID').AsInteger;
    datApproval.FieldbyName('OutsideEdgeID').AsInteger := qryCopy.FieldbyName('OutsideEdgeID').AsInteger;
    datApproval.FieldbyName('InsideEdgeID').AsInteger := qryCopy.FieldbyName('InsideEdgeID').AsInteger;
    datApproval.FieldbyName('AppliedMoldingID').AsInteger := qryCopy.FieldbyName('AppliedMoldingID').AsInteger;
    datApproval.FieldbyName('PanelDetailID').AsInteger := qryCopy.FieldbyName('PanelDetailID').AsInteger;
  end;
end;

procedure TfrmCustomFinishRequest.cxButton1Click(Sender: TObject);
begin
  qryLabels.Close;
  qryLabels.ParamByName('CAID').AsInteger := FCAID;
  qryLabels.ParamByName('CCID').AsInteger := FCCID;
  qryLabels.Open();
  if frxLabels.PrepareReport then frxLabels.ShowPreparedReport;
  qryLabels.Close;
end;

procedure TfrmCustomFinishRequest.datApprovalAfterPost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('Cust_Sample_Sent').IsNull) then
  begin
    updPCJobData.ParamByName('JobID').AsInteger := FJobID;
    updPCJobData.ParamByName('SentDate').AsDateTime := DataSet.FieldByName('Cust_Sample_Sent').AsDateTime;
    updPCJobData.Execute();
  end;
end;

procedure TfrmCustomFinishRequest.datApprovalBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('CC_ID').AsInteger := FCCID;
  DataSet.FieldByName('PrimaryContact').AsString := cbPrimaryContact.Text;
  DataSet.FieldByName('DoorStyle').AsString := cbDoorStyles.Text;
end;

procedure TfrmCustomFinishRequest.datApprovalNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('CC_ID').AsInteger := FCCID;
  DataSet.FieldByName('SampleType').AsString := FRequestType;

  DataSet.FieldByName('Submitted_Date').AsDateTime := Now;
  DataSet.FieldByName('Submitted_By').AsString := FUserID;
end;

procedure TfrmCustomFinishRequest.datCCMainAfterPost(DataSet: TDataSet);
begin
  FCCID := DataSet.FieldByName('CC_ID').AsInteger;
end;

procedure TfrmCustomFinishRequest.datCCMainNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('PCT_CC_Num').AsInteger := FCustomColor;
end;

procedure TfrmCustomFinishRequest.datFollowUpsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('PCTCCNum').AsInteger := FCustomColor;
  DataSet.FieldByName('CCID').AsInteger := FCCID;
  DataSet.FieldByName('LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('LoggedInDate').AsDateTime := Now;
end;

procedure TfrmCustomFinishRequest.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datApproval.State in dsEditModes) or (datCCMain.State in dsEditModes) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if (datApproval.State in dsEditModes) then datApproval.Post;
      if (datCCMain.State in dsEditModes) then datCCMain.Post;
    end
    else
    begin
      datApproval.Cancel;
      datCCMain.Cancel;
    end;
  end;
end;

procedure TfrmCustomFinishRequest.FormShow(Sender: TObject);
begin
  if FFullHeight then
    Self.Height := 900;

  if not(FFullHeight) then
    Self.Height := Self.Height - (pnlFormula.Height + pnlDoorOrder.Height + pnlCustomerApproval.Height + pnlFollowUps.Height)+2;

  edtPCTCCNum.Visible := True;
  edtdbPCTCCNum.Visible := False;

  pnlFormula.Visible := FFullHeight;
  pnlDoorOrder.Visible := FFullHeight;
  pnlCustomerApproval.Visible := FFullHeight;
  pnlFollowUps.Visible := FFullHeight;

  Self.Left := (Self.Monitor.Width - Self.Width) div 2;
  Self.Top := (Self.Monitor.Height - Self.Height) div 2;

  edtRequestType.Text := FRequestType;
  edtPCTCCNum.Value := FCustomColor;

  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := FJobID;
  qryJobInfo.Open();

  qryWoods.Close;
  qryWoods.Open();

  qryRoles.Close;
  qryRoles.ParamByName('JobID').AsInteger := FJobID;
  qryRoles.Open();

  qryDoorStyles.Close;
  qryDoorStyles.Open();
  qryDoorStyle.Close;
  qryDoorStyle.Open();

  qryConstructions.Close;
  qryConstructions.Open();
  qryOutsideEdges.Close;
  qryOutsideEdges.Open();
  qryInsideEdges.Close;
  qryInsideEdges.Open();
  qryAppliedMoldings.Close;
  qryAppliedMoldings.Open();
  qryPanelDetails.Close;
  qryPanelDetails.Open();

  datFollowUps.Close;
  datFollowUps.ParamByName('JobID').AsInteger := FJobID;
  datFollowUps.ParamByName('PCTCCNum').AsInteger := FCustomColor;
  datFollowUps.Open();

  datCCMain.Close;
  datCCMain.ParamByName('CCID').AsInteger := FCCID;
  datCCMain.Open();

  qry999Job.Close;
  qry999Job.ParamByName('JobID').AsInteger := datCCMain.FieldByName('SampleJobID').AsInteger;
  qry999Job.Open();

//  btnOrderDoors.Enabled := qry999Job.RecordCount = 0;

  datApproval.Close;
  datApproval.ParamByName('CAID').AsInteger := FCAID;
  datApproval.ParamByName('CCID').AsInteger := FCCID;
  datApproval.Open();

  FIsNew := datCCMain.RecordCount = 0;

  if datCCMain.RecordCount = 0 then CopyCC(FCustomColor);
  acAdmin.Enabled := IsAdmin(FUserID);
end;

function TfrmCustomFinishRequest.IsAdmin(const aUserID: String): boolean;
begin
  Result := false;
  qryIsAdmin.Close;
  qryIsAdmin.ParamByName('UserID').AsString := aUSerID;
  qryIsAdmin.Open();
  if qryIsAdmin.RecordCount = 1 then
    Result := qryIsAdmin.FieldByName('AllowCustomFinish').AsBoolean;
  qryIsAdmin.Close;
end;

procedure TfrmCustomFinishRequest.SendEmail;
var
  slBody, slAttachments : TStringList;
  sRecipients, sSubject, sJobNumPart, sDueDate: String;
begin
  Screen.Cursor := crSQLWait;

  sRecipients  := '';
  slBody        := TSTringList.Create;
  slAttachments := TSTringList.Create;
  sSubject      := 'New Custom Finish Request # '+ edtPCTCCNum.Text;

  sRecipients := 'CustomFinishRequests@PrecisionCabinets.com';
//  sRecipients := 'DavidThomson@PrecisionCabinets.com';

  if Length(edtPart.Text) = 0 then
    sJobNumPart := edtJobNum.Text
  else
    sJobNumPart := edtJobNum.Text+'-'+edtPart.Text;

  if Length(edtDueDate.Text) = 0 then
    sDueDate := ''
  else
    sDueDate := FormatDateTime('mm/dd/yyyy',edtDueDate.Date);
  // body
  with slBody do
  begin
    Add('<br>');
    Add('Submitted Date: ' + FormatDateTime('mm/dd/yyyy', Date)+'<br>');
    Add('Submitted By: ' + FUserID);
    Add('Job #: ' + sJobNumPart+'<br>');
    Add('Color Description: ' + datCCMain.FieldByName('Color_Description').AsString +'<br>');
    Add('Due Date: ' + sDueDate +'<br>');
    Add('<br>');
  end;  // with Body

  try
//    spSendSQLEmail.UnPrepare;
    spSendSQLEmail.ParamByName('@USER').Value := FUserID;
    spSendSQLEmail.ParamByName('@SUBJECT').Value := sSubject;
    spSendSQLEmail.ParamByName('@RECIPIENTS').Value := sRecipients;
    spSendSQLEmail.ParamByName('@HTMLBODY').Value := slBody.Text;
    spSendSQLEmail.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
//    spSendSQLEmail.Prepare;
    spSendSQLEmail.ExecProc;

  finally
    FreeAndNil(slBody);
    FreeAndNil(slAttachments);
  end;

  Screen.cursor := crDefault;
end;

procedure TfrmCustomFinishRequest.tvFollowUpColumnHeaderClick(
  Sender: TcxGridTableView; AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then Abort;
end;

procedure TfrmCustomFinishRequest.tvFollowUpCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmCustomFinishRequest.tvFollowUpEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := True;
  if (AItem = tvFollowUpLoggedInDate) or (AItem = tvFollowUpLoggedInBy) then AAllow := False;
end;

procedure TfrmCustomFinishRequest.tvFollowUpEditKeyDown(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  AEdit: TcxCustomEdit; var Key: Word; Shift: TShiftState);
begin
  if (key = VK_DOWN) or (key = VK_UP) then Abort;
end;

end.
