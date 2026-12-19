unit ufrmMTOItems;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, dxUIAClasses,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxMaskEdit, cxDropDownEdit, cxDBEdit, cxTextEdit, Vcl.StdCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, System.Actions, Vcl.ActnList, PCTPrintPreview, PCTPrint,
  PCTResetGrid, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxMemo, cxCalendar, cxCheckBox,
  cxHyperLinkEdit, Vcl.Buttons, JvDialogs, System.UITypes, cxStyles,
  cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxButtonEdit, cxCurrencyEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, Vcl.Menus, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg,
  dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider, dxPSFillPatterns,
  dxPSEdgePatterns, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPSPrVwAdv, dxPSPrVwRibbon, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSCore, dxPScxCommon, dxPSContainerLnk,
  System.StrUtils, dxPScxDBEditorLnks, dxPSTextLnk, dxPSLbxLnk, FireDAC.UI.Intf,
  FireDAC.Stan.Def, FireDAC.Stan.Pool, FireDAC.Phys, FireDAC.VCLUI.Wait,
  cxGridExportLink, Winapi.ShellAPI, System.IOUtils;

type
  TListBox = class(Vcl.StdCtrls.TListBox)
  protected
    procedure WMDropFiles(var Message: TWMDropFiles); message WM_DROPFILES;
    procedure CreateWnd; override;
    procedure DestroyWnd; override;
  end;

type
  TfrmMTOItems = class(TForm)
    Panel1: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnResetGrid: TPCTResetGrid;
    ToolButton5: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton3: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    ToolButton7: TToolButton;
    btnExporttoExcel: TToolButton;
    ToolButton2: TToolButton;
    btnEmail: TToolButton;
    ToolButton4: TToolButton;
    btnPrintBarCodes: TToolButton;
    ToolButton6: TToolButton;
    btnMTOPOPrint: TToolButton;
    ToolButton9: TToolButton;
    btnCopyMTO: TToolButton;
    ToolButton10: TToolButton;
    btnAdmin: TToolButton;
    ToolButton12: TToolButton;
    btnDeleteOrderItem: TToolButton;
    btnAssignPONumber: TButton;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    datMTO: TFDQuery;
    dsMTO: TDataSource;
    pnlMTOItemsInfo: TJvCaptionPanel;
    qryApprovalList: TFDQuery;
    dsApprovalList: TDataSource;
    qryApprovalListActive: TFDQuery;
    qryMTOApprovals: TFDQuery;
    JvOpenDialog1: TJvOpenDialog;
    datItems: TFDQuery;
    dsItems: TDataSource;
    datPreItems: TFDQuery;
    dsPreItems: TDataSource;
    grdMTO: TcxGrid;
    tvItems: TcxGridDBTableView;
    tvItemsDelete: TcxGridDBColumn;
    tvItemsOrder_LoggedInDate: TcxGridDBColumn;
    tvItemsOrder_LoggedInBy: TcxGridDBColumn;
    tvItemsID: TcxGridDBColumn;
    tvItemsMTO_ID: TcxGridDBColumn;
    tvItemsPartNum: TcxGridDBColumn;
    tvItemsQty: TcxGridDBColumn;
    tvItemsUOM: TcxGridDBColumn;
    tvItemsPartDescription: TcxGridDBColumn;
    tvItemsRoom_Cabinets: TcxGridDBColumn;
    tvItemsMaterial: TcxGridDBColumn;
    tvItemsManuf: TcxGridDBColumn;
    tvItemsLink: TcxGridDBColumn;
    tvItemsSpecPage: TcxGridDBColumn;
    tvItemsNotes: TcxGridDBColumn;
    tvItemsKnobsPulls: TcxGridDBColumn;
    tvItemsReadyToPreOrderDate: TcxGridDBColumn;
    tvItemsReadyToPreOrderBy: TcxGridDBColumn;
    tvItemsReadyToOrderDate: TcxGridDBColumn;
    tvItemsReadyToOrderBy: TcxGridDBColumn;
    tvItemsSpecial: TcxGridDBColumn;
    tvItemsDist: TcxGridDBColumn;
    tvItemsDepartment: TcxGridDBColumn;
    tvItemsDistStock: TcxGridDBColumn;
    tvItemsOrder_Date: TcxGridDBColumn;
    tvItemsExpected_Date: TcxGridDBColumn;
    tvItemsPONum: TcxGridDBColumn;
    tvItemsPOPrice: TcxGridDBColumn;
    tvItemsGLAccount: TcxGridDBColumn;
    tvItemsPONotes: TcxGridDBColumn;
    tvItemsAttentionNotes: TcxGridDBColumn;
    tvItemsAcct_Notes: TcxGridDBColumn;
    tvItemsInStock: TcxGridDBColumn;
    tvItemsReceived_Date: TcxGridDBColumn;
    tvItemsPreOrderedBy: TcxGridDBColumn;
    tvItemsPreOrderedQty: TcxGridDBColumn;
    tvItemsPreOrderedDate: TcxGridDBColumn;
    tvItemsEarliestAvailableDate: TcxGridDBColumn;
    tvItemsOrder_By: TcxGridDBColumn;
    tvItemsReceived_By: TcxGridDBColumn;
    tvItemsParts_CancelledDate: TcxGridDBColumn;
    tvItemsItemSourceID: TcxGridDBColumn;
    tvItemsVendorReceiptDate: TcxGridDBColumn;
    tvItemsVendorReceiptBy: TcxGridDBColumn;
    tvItemsConfirmReceiptDate: TcxGridDBColumn;
    tvItemsConfirmReceiptBy: TcxGridDBColumn;
    tvItemsLeadDays: TcxGridDBColumn;
    tvItemsArrivalDate: TcxGridDBColumn;
    tvItemsPOLeadTime: TcxGridDBColumn;
    tvItemsSalesTax: TcxGridDBColumn;
    tvItemsTaxable: TcxGridDBColumn;
    tvPreItems: TcxGridDBTableView;
    tvPreItemsDelete: TcxGridDBColumn;
    tvPreItemsOrder_LoggedInDate: TcxGridDBColumn;
    tvPreItemsOrder_LoggedInBy: TcxGridDBColumn;
    tvPreItemsID: TcxGridDBColumn;
    tvPreItemsMTO_ID: TcxGridDBColumn;
    tvPreItemsPartNum: TcxGridDBColumn;
    tvPreItemsPreOrderedQty: TcxGridDBColumn;
    tvPreItemsQty: TcxGridDBColumn;
    tvPreItemsUOM: TcxGridDBColumn;
    tvPreItemsPartDescription: TcxGridDBColumn;
    tvPreItemsRoom_Cabinets: TcxGridDBColumn;
    tvPreItemsMaterial: TcxGridDBColumn;
    tvPreItemsManuf: TcxGridDBColumn;
    tvPreItemsLink: TcxGridDBColumn;
    tvPreItemsSpecPage: TcxGridDBColumn;
    tvPreItemsNotes: TcxGridDBColumn;
    tvPreItemsKnobsPulls: TcxGridDBColumn;
    tvPreItemsReadyToPreOrderDate: TcxGridDBColumn;
    tvPreItemsReadyToPreOrderBy: TcxGridDBColumn;
    tvPreItemsReadyToOrderDate: TcxGridDBColumn;
    tvPreItemsReadyToOrderBy: TcxGridDBColumn;
    tvPreItemsSpecial: TcxGridDBColumn;
    tvPreItemsDist: TcxGridDBColumn;
    tvPreItemsDepartment: TcxGridDBColumn;
    tvPreItemsDistStock: TcxGridDBColumn;
    tvPreItemsOrder_Date: TcxGridDBColumn;
    tvPreItemsExpected_Date: TcxGridDBColumn;
    tvPreItemsPONum: TcxGridDBColumn;
    tvPreItemsPOPrice: TcxGridDBColumn;
    tvPreItemsGLAccount: TcxGridDBColumn;
    tvPreItemsPONotes: TcxGridDBColumn;
    tvPreItemsAttentionNotes: TcxGridDBColumn;
    tvPreItemsAcct_Notes: TcxGridDBColumn;
    tvPreItemsInStock: TcxGridDBColumn;
    tvPreItemsReceived_Date: TcxGridDBColumn;
    tvPreItemsPreOrderedBy: TcxGridDBColumn;
    tvPreItemsPreOrderedDate: TcxGridDBColumn;
    tvPreItemsEarliestAvailableDate: TcxGridDBColumn;
    tvPreItemsOrder_By: TcxGridDBColumn;
    tvPreItemsReceived_By: TcxGridDBColumn;
    tvPreItemsParts_CancelledDate: TcxGridDBColumn;
    tvPreItemsItemSourceID: TcxGridDBColumn;
    tvPreItemsVendorReceiptDate: TcxGridDBColumn;
    tvPreItemsVendorReceiptBy: TcxGridDBColumn;
    tvPreItemsConfirmReceiptDate: TcxGridDBColumn;
    tvPreItemsConfirmReceiptBy: TcxGridDBColumn;
    tvPreItemsLeadDays: TcxGridDBColumn;
    tvPreItemsArrivalDate: TcxGridDBColumn;
    tvPreItemsPOLeadTime: TcxGridDBColumn;
    tvPreItemsSalesTax: TcxGridDBColumn;
    tvPreItemsTaxable: TcxGridDBColumn;
    lvItems: TcxGridLevel;
    lvPreItems: TcxGridLevel;
    pmItemInfo: TPopupMenu;
    POGLAccountandFreight1: TMenuItem;
    N1: TMenuItem;
    Taxable1: TMenuItem;
    pmPreItemInfo: TPopupMenu;
    POGLAccountandFreight2: TMenuItem;
    N2: TMenuItem;
    MenuItem3: TMenuItem;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    dxComponentPrinter1Link2: TdxGridReportLink;
    dxComponentPrinter1Link3: TdxCompositionReportLink;
    datNewMTO: TFDQuery;
    qryMTOIDJobID: TFDQuery;
    qryOptionsPricing: TFDQuery;
    cmdAddVendor: TFDCommand;
    qryVendors: TFDQuery;
    dsVendors: TDataSource;
    updMTOMfgStart: TFDCommand;
    qryGLCodes: TFDQuery;
    dsGLCodes: TDataSource;
    updWorkOrder: TFDCommand;
    spUpdateMTODatesandStage: TFDStoredProc;
    updPCJobDataChecked: TFDCommand;
    updMTOLink: TFDCommand;
    updMTOGLAccount: TFDCommand;
    pnlHeader: TPanel;
    pnlMTOInfo: TJvCaptionPanel;
    Label17: TLabel;
    Label18: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label1: TLabel;
    Label11: TLabel;
    Label10: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label13: TLabel;
    Label7: TLabel;
    Label2: TLabel;
    Label14: TLabel;
    Label3: TLabel;
    Label5: TLabel;
    Label12: TLabel;
    Label9: TLabel;
    Label4: TLabel;
    Label15: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label16: TLabel;
    lblRelatedDocs: TLabel;
    Label19: TLabel;
    lbAttention: TLabel;
    lbWOComment: TLabel;
    lbPreOrderStatus: TLabel;
    edtMTO: TcxDBTextEdit;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtDepartment: TcxDBTextEdit;
    cbManager: TcxDBLookupComboBox;
    edtMfgStart: TcxDBDateEdit;
    mMTONotes: TcxDBMemo;
    cbNo: TcxDBCheckBox;
    cbKnobsPulls: TcxDBCheckBox;
    edWoNum: TcxDBTextEdit;
    edtLoggedInDate: TcxDBDateEdit;
    edtCompleteDate: TcxDBDateEdit;
    edtCheckedDate: TcxDBDateEdit;
    edtStartedDate: TcxDBDateEdit;
    edtOrderDate: TcxDBDateEdit;
    edtReceivedDate: TcxDBDateEdit;
    edtCommDel: TcxDBDateEdit;
    edtLoggedInBy: TcxDBTextEdit;
    edtCompleteBy: TcxDBTextEdit;
    edtCheckedBy: TcxDBTextEdit;
    edtStartedBy: TcxDBTextEdit;
    edtOrderBy: TcxDBTextEdit;
    edtReceivedBy: TcxDBTextEdit;
    lbFileList: TListBox;
    btnMTOadd: TBitBtn;
    btnMTOremove: TBitBtn;
    edtRelatedDocs: TcxDBHyperLinkEdit;
    edtCancelled: TcxDBDateEdit;
    btnSpecialMaterials: TButton;
    btnSpecialHardware: TButton;
    edtAttention: TcxDBTextEdit;
    edtWOComment: TcxDBTextEdit;
    cxDBCheckBox1: TcxDBCheckBox;
    SaveDialog1: TSaveDialog;
    spSendSQLEmail: TFDStoredProc;
    qryEmailRecipients: TFDQuery;
    insAssignPONumber: TFDCommand;
    btnImport: TToolButton;
    ToolButton11: TToolButton;
    qryPreOrderStatus: TFDQuery;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    qryMaterialClass: TFDQuery;
    dsMaterialClass: TDataSource;
    tvItemsMaterialClassID: TcxGridDBColumn;
    tvPreItemsMaterialClassID: TcxGridDBColumn;
    updEdgeBandingAllocated: TFDCommand;
    btnOrderMaterials: TButton;
    qryEmailBody: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure cbManagerEnter(Sender: TObject);
    procedure cbManagerExit(Sender: TObject);
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure edtCompleteDatePropertiesEditValueChanged(Sender: TObject);
    procedure edtCheckedDatePropertiesCloseUp(Sender: TObject);
    procedure edtCheckedDatePropertiesEditValueChanged(Sender: TObject);
    procedure edtStartedDatePropertiesCloseUp(Sender: TObject);
    procedure btnMTOaddClick(Sender: TObject);
    procedure btnMTOremoveClick(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure edtCancelledPropertiesEditValueChanged(Sender: TObject);
    procedure btnSpecialMaterialsClick(Sender: TObject);
    procedure btnSpecialHardwareClick(Sender: TObject);
    procedure datItemsNewRecord(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datPreItemsNewRecord(DataSet: TDataSet);
    procedure datItemsBeforePost(DataSet: TDataSet);
    procedure tvItemsCanFocusRecord(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; var AAllow: Boolean);
    procedure tvItemsColumnHeaderClick(Sender: TcxGridTableView;
      AColumn: TcxGridColumn);
    procedure tvItemsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure tvItemsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvItemsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure tvPreItemsKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure POGLAccountandFreight1Click(Sender: TObject);
    procedure Taxable1Click(Sender: TObject);
    procedure POGLAccountandFreight2Click(Sender: TObject);
    procedure MenuItem3Click(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure datMTOBeforePost(DataSet: TDataSet);
    procedure tvItemsDeletePropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure tvItemsPartNumPropertiesValidate(Sender: TObject;
      var DisplayValue: TcxEditValue; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvItemsLinkGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure datItemsAfterPost(DataSet: TDataSet);
    procedure tvItemsDistPropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure tvItemsOrder_DatePropertiesValidate(Sender: TObject;
      var DisplayValue: TcxEditValue; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvItemsInStockPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure tvItemsReadyToPreOrderDatePropertiesValidate(Sender: TObject;
      var DisplayValue: TcxEditValue; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvPreItemsDeletePropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure tvPreItemsPartNumPropertiesValidate(Sender: TObject;
      var DisplayValue: TcxEditValue; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvPreItemsReadyToPreOrderDatePropertiesValidate(Sender: TObject;
      var DisplayValue: TcxEditValue; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvPreItemsDistPropertiesNewLookupDisplayText(Sender: TObject;
      const AText: TCaption);
    procedure tvPreItemsOrder_DatePropertiesValidate(Sender: TObject;
      var DisplayValue: TcxEditValue; var ErrorText: TCaption;
      var Error: Boolean);
    procedure tvPreItemsInStockPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure btnExporttoExcelClick(Sender: TObject);
    procedure btnEmailClick(Sender: TObject);
    procedure btnPrintBarCodesClick(Sender: TObject);
    procedure btnMTOPOPrintClick(Sender: TObject);
    procedure btnCopyMTOClick(Sender: TObject);
    procedure btnDeleteOrderItemClick(Sender: TObject);
    procedure btnAssignPONumberClick(Sender: TObject);
    procedure edtCompleteDatePropertiesCloseUp(Sender: TObject);
    procedure btnImportClick(Sender: TObject);
    procedure datMTOAfterOpen(DataSet: TDataSet);
    procedure cbNoPropertiesChange(Sender: TObject);
    procedure btnOrderMaterialsClick(Sender: TObject);
  private
    FMTOID: Integer;
    FUserID: String;
    FApproveMTO, FAllowMTO: Boolean;
    FIsMTOAdmin, FIsMTODelete: Boolean;
    FAdminMode: Boolean;
    FWONum: string;
    FCaller: String;
    FJobID: Integer;
    procedure GetMTOData(const aMTOID: Integer);
    procedure GetMTOItems(const aMTOID: Integer);
    function GetMTOID(const aJobID: Integer): Integer;
    function GetOptionsPricing(const aPartNum: string;
      var OPID, Price, LeadTime: String): Boolean;
    procedure AddVendor(const aVendorName: String);
    procedure SendSQLEmail(lstRecipients: string;
      slBody, slAttachments: TStringList; sSubject: String);
    function GetPreOrderStatus(const aMTOID: Integer): String;
    procedure CopyToFolder(stTopFolder: String; Files: TListBox);
    { Private declarations }
  public
    { Public declarations }
    property MTOID: Integer read FMTOID write FMTOID;
    property WONum: string read FWONum write FWONum;
    property UserID: String read FUserID write FUserID;
    property Caller: String read FCaller write FCaller;
    property JobID: Integer read FJobID write FJobID;
  end;

var
  frmMTOItems: TfrmMTOItems;

implementation

{$R *.dfm}

uses udmMTO, ufrmMTOProduct, ufrmMTOOptions, ufrmMTOPOInfo, ufrmMTOItemTaxable,
  ufrmMTOPOPrint, ufrmMTOCopy, ufrmMTOLabels, ufrmMTOImport, uGridOperations,
  ugasBinder, ufrmMTOOrderMaterials;

procedure TfrmMTOItems.acCancelExecute(Sender: TObject);
begin
  datMTO.Cancel;
  datItems.Cancel;
  datPreItems.Cancel;
  lbFileList.Items.Clear;

  GetMTOData(FMTOID);
  GetMTOItems(FMTOID);
end;

procedure TfrmMTOItems.acSaveExecute(Sender: TObject);
var
  stTopFolder: string;
begin
  if datMTO.State in [dsEdit, dsInsert] then datMTO.Post;
  if datItems.State in [dsEdit, dsInsert] then datItems.Post;
  if datPreItems.State in [dsEdit, dsInsert] then datPreItems.Post;

  spUpdateMTODatesandStage.ExecProc;
  updWorkOrder.ParamByName('MTOID').AsInteger := FMTOID;
  updMTOMfgStart.ParamByName('MTOID').AsInteger := FMTOID;
  updPCJobDataChecked.ParamByName('MTOID').AsInteger := FMTOID;

  if lbFileList.Count > 0 then
  begin
    stTopFolder := '\\' + gasBinder.sAppServerName + '\Document Management Share2\MTO';
    stTopFolder := stTopFolder + '\' + IntToStr(FMTOID);
    if not DirectoryExists(stTopFolder) then CreateDir(stTopFolder);
    CopyToFolder(stTopFolder, lbFileList);
    lbFileList.Clear;

    updMTOLink.ParamByName('MTOID').AsInteger := FMTOID;
    updMTOLink.Execute();
  end;

  updMTOGLAccount.ParamByName('MTOID').AsInteger := FMTOID;
  updMTOGLAccount.Execute;

  btnEmail.Enabled := True;
  ToolBar1.SetFocus;

  GetMTOData(FMTOID);
  GetMTOItems(FMTOID);
end;

procedure TfrmMTOItems.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datMTO.Active and (datMTO.State in [dsEdit, dsInsert])) or
     (datItems.Active and (datItems.State in [dsEdit, dsInsert])) or
      (datPreItems.Active and (datPreItems.State in [dsEdit, dsInsert])) or
       (lbFileList.Count > 0);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmMTOItems.AddVendor(const aVendorName: String);
begin
  cmdAddVendor.ParamByName('VendorName').AsString := aVendorName;
  cmdAddVendor.Execute();
end;

procedure TfrmMTOItems.Taxable1Click(Sender: TObject);
var
  frmMTOItemTaxable: TfrmMTOItemTaxable;
  FPreOrder: Boolean;
begin
  inherited;

  if datMTO.State in [dsEdit, dsInsert] then
    datMTO.Post;
  if datItems.State in [dsEdit, dsInsert] then
    datItems.Post;
  if datPreItems.State in [dsEdit, dsInsert] then
    datPreItems.Post;

  if grdMTO.ActiveLevel = lvItems then
    FPreOrder := False
  else
    FPreOrder := True;

  frmMTOItemTaxable := TfrmMTOItemTaxable.Create(Self);
  try
    frmMTOItemTaxable.IsPreOrder := FPreOrder;
    frmMTOItemTaxable.MTOID := FMTOID;
    frmMTOItemTaxable.ShowModal;
  finally
    frmMTOItemTaxable.Release;
  end;

  GetMTOItems(FMTOID);
end;

procedure TfrmMTOItems.btnSpecialMaterialsClick(Sender: TObject);
var
  frmMTOProduct: TfrmMTOProduct;
begin
  if (btnPost.Enabled) or (btnCancel.Enabled) then
  begin
    MessageDlg('Please Save or Cancel Changes.', mtWarning, [mbOK], 0);
  end
  else
  begin
    Screen.Cursor := crSQLWait;
    frmMTOProduct := TfrmMTOProduct.Create(Self);
    try
      frmMTOProduct.MTOID := FMTOID;
      frmMTOProduct.UserID := FUserID;
      frmMTOProduct.ShowModal;
    finally
      frmMTOProduct.Release;
    end;
    GetMTOData(FMTOID);
    GetMTOItems(FMTOID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMTOItems.btnAdminClick(Sender: TObject);
begin
  FAdminMode := btnAdmin.Down;
  btnDeleteOrderItem.Enabled := btnAdmin.Down;
end;

procedure TfrmMTOItems.btnAssignPONumberClick(Sender: TObject);
begin
  if (btnPost.Enabled) or (btnCancel.Enabled) then
  begin
    MessageDlg('Please click Post or Cancel.', mtInformation, [mbOK], 0);
    Exit;
  end;

  if (MessageDlg('This will create and assign PO#''s for each Item.' + #13 + #10
    + 'Any existing PO# will not be overwritten.' + #13 + #10 +
    'Item should have a Distributor.' + #13 + #10 + #13 + #10 + 'Continue?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    Screen.Cursor := crSQLWait;
    insAssignPONumber.ParamByName('UserID').Value := FUserID;
    insAssignPONumber.ParamByName('MTOID').Value := FMTOID;
    insAssignPONumber.Execute;

    GetMTOData(FMTOID);
    GetMTOItems(FMTOID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMTOItems.btnCopyMTOClick(Sender: TObject);
var
  frmMTOCopy: TfrmMTOCopy;
begin
  inherited;

  if (btnPost.Enabled) or (btnCancel.Enabled) then
  begin
    MessageDlg('Please Save or Cancel Changes.', mtWarning, [mbOK], 0);
  end
  else
  begin
    Screen.Cursor := crHourGlass;
    frmMTOCopy := TfrmMTOCopy.Create(Self);
    try
      frmMTOCopy.MTOID := FMTOID;
      frmMTOCopy.UserID := FUserID;
      frmMTOCopy.ShowModal;
      FMTOID := frmMTOCopy.NewMTOID;
    finally
      frmMTOCopy.Release;
      GetMTOData(FMTOID);
      GetMTOItems(FMTOID);
      Screen.Cursor := crDefault;
    end;
  end;
end;

procedure TfrmMTOItems.btnDeleteOrderItemClick(Sender: TObject);
begin
  if (btnDeleteOrderItem.Down) and (edtCheckedDate.Text <> '') and
    not(FIsMTOAdmin) then
  begin
    MessageDlg('You cannot Delete Items. Order has been Checked.',
      mtConfirmation, [mbOK], 0);
    Exit;
  end;
  tvItemsDelete.Visible := ((FIsMTODelete) and (btnDeleteOrderItem.Down)) or
    (FIsMTOAdmin);
  tvPreItemsDelete.Visible := ((FIsMTODelete) and (btnDeleteOrderItem.Down)) or
    (FIsMTOAdmin);
end;

procedure TfrmMTOItems.btnEmailClick(Sender: TObject);
var
  slBody, slAttachments: TStringList;
  sRecipients, sSubject, sMTODetails: String;
begin
  if cbManager.Text = '' then
  begin
    MessageDlg('Please choose the approving manager.', mtInformation,
      [mbOK], 0);
    Exit;
  end;

  sRecipients := '';
  slBody := TStringList.Create;
  slAttachments := TStringList.Create;
  sSubject := 'Approval Needed for MTO # ' + IntToStr(FMTOID);

  // Find email address of Approving Manager
  if cbManager.Text = 'Brandie Smith' then
  begin
    sRecipients := 'PurchasingApproval@PrecisionCabinets.com';
  end
  else
  begin
    qryEmailRecipients.Close;
    qryEmailRecipients.ParamByName('FullName').AsString := cbManager.Text;
    qryEmailRecipients.Open();
    while not qryEmailRecipients.eof do
    begin
      sRecipients := sRecipients + qryEmailRecipients.FieldByName('email')
        .AsString + ';';
      qryEmailRecipients.Next;
    end;
    qryEmailRecipients.Close;
  end;

  sMTODetails := '';
  qryEmailBody.Close;
  qryEmailBody.ParamByName('MTOID').AsInteger := FMTOID;
  qryEmailBody.Open();
  while not qryEmailBody.eof do
  begin
    sMTODetails := sMTODetails + qryEmailBody.FieldByName('PartDescription').AsString + '<br>';
    qryEmailBody.Next;
  end;

  with slBody do
  begin
    Add('Automated System Message:' + '<br>');
    Add('<br>');
    Add('<br>');
    Add('MTO # ' + IntToStr(FMTOID) + ' has been submitted for approval.'+ '<br>');
    if Length(sMTODetails) > 0 then
        Add('MTO Items '+'<br>'+sMTODetails+'<br>');
    Add('<br>');
  end;

  SendSQLEmail(sRecipients, slBody, slAttachments, sSubject);

  MessageDlg(cbManager.Text + ' has been notified.', mtConfirmation, [mbOK], 0);

  btnEmail.Enabled := False;
  FreeAndNil(slBody);
  FreeAndNil(slAttachments);

  Screen.Cursor := crDefault;
end;

procedure TfrmMTOItems.btnExporttoExcelClick(Sender: TObject);
var
  i: Integer;
begin
  inherited;
  with SaveDialog1 do
  begin
    Filter := 'Excel Files (*.xls)|*.XLS';
    if Execute then
    begin
      for i := 0 to tvItems.ColumnCount - 1 do
      begin
        if tvItems.Columns[i].Visible then
          tvItems.Columns[i].Tag := 1
        else
          tvItems.Columns[i].Tag := 0;

        tvItems.Columns[i].Visible := False;
        if (tvItems.Columns[i].Name = 'tvItemsPartDescription') or
          (tvItems.Columns[i].Name = 'tvItemsMaterial') or
          (tvItems.Columns[i].Name = 'tvItemsManuf') or
          (tvItems.Columns[i].Name = 'tvItemsInStock') or
          (tvItems.Columns[i].Name = 'tvItemsPreOrderedBy') or
          (tvItems.Columns[i].Name = 'tvItemsPreOrderedQty') or
          (tvItems.Columns[i].Name = 'tvItemsUOM') or
          (tvItems.Columns[i].Name = 'tvItemsPreOrderedDate') or
          (tvItems.Columns[i].Name = 'tvItemsEarliestAvailableDate') then
          tvItems.Columns[i].Visible := True;
      end;

      ExportGridToExcel(SaveDialog1.FileName, grdMTO, False, True,
        False, 'xls');

      for i := 0 to tvItems.ColumnCount - 1 do
      begin
        if tvItems.Columns[i].Tag = 1 then
          tvItems.Columns[i].Visible := True
        else
          tvItems.Columns[i].Visible := False;
      end;
    end;
  end;
end;

procedure TfrmMTOItems.btnImportClick(Sender: TObject);
var
  frmMTOImport: TfrmMTOImport;
begin
  inherited;
  Screen.Cursor := crHourGlass;
  frmMTOImport := TfrmMTOImport.Create(Self);
  try
    frmMTOImport.MTOID := FMTOID;
    frmMTOImport.ShowModal;
  finally
    frmMTOImport.Release;
    GetMTOItems(FMTOID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMTOItems.btnMTOaddClick(Sender: TObject);
var
  i: Integer;
begin
  if JvOpenDialog1.Execute then
  begin
    for i := 0 to JvOpenDialog1.Files.Count - 1 do
    begin
      if TComponent(Sender).Name = 'btnMTOadd' then
        lbFileList.AddItem(JvOpenDialog1.Files[i], nil)
    end; // for
    JvOpenDialog1.Files.Clear;
  end;
end;

procedure TfrmMTOItems.btnMTOPOPrintClick(Sender: TObject);
var
  frmMTOPOPrint: TfrmMTOPOPrint;
begin
  frmMTOPOPrint := TfrmMTOPOPrint.Create(Self);
  try
    frmMTOPOPrint.MTOID := FMTOID;
    frmMTOPOPrint.ShowModal;
  finally
    frmMTOPOPrint.Release;
  end;
end;

procedure TfrmMTOItems.btnMTOremoveClick(Sender: TObject);
begin
  if TComponent(Sender).Name = 'btnMTOremove' then
    lbFileList.DeleteSelected
end;

procedure TfrmMTOItems.btnOrderMaterialsClick(Sender: TObject);
var
  frmMTOOrderMaterials: TfrmMTOOrderMaterials;
begin
  if (btnPost.Enabled) or (btnCancel.Enabled) then
  begin
    MessageDlg('Please Save or Cancel Changes.', mtWarning, [mbOK], 0);
  end
  else
  begin
    Screen.Cursor := crSQLWait;
    frmMTOOrderMaterials := TfrmMTOOrderMaterials.Create(Self);
    try
      frmMTOOrderMaterials.MTOID := FMTOID;
      frmMTOOrderMaterials.UserID := FUserID;
      frmMTOOrderMaterials.ShowModal;
    finally
      frmMTOOrderMaterials.Release;
    end;
    GetMTOData(FMTOID);
    GetMTOItems(FMTOID);
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMTOItems.btnPrintBarCodesClick(Sender: TObject);
var
  frmMTOLabels: TfrmMTOLabels;
begin
  Screen.Cursor := crHourGlass;
  frmMTOLabels := TfrmMTOLabels.Create(Self);
  try
    frmMTOLabels.MTOID := FMTOID;
    frmMTOLabels.ShowModal;
  finally
    frmMTOLabels.Release;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMTOItems.btnSpecialHardwareClick(Sender: TObject);
var
  frmMTOOptions: TfrmMTOOptions;
begin
  if (btnPost.Enabled) or (btnCancel.Enabled) then
  begin
    MessageDlg('Please Save or Cancel Changes.', mtWarning, [mbOK], 0);
  end
  else
  begin
    Screen.Cursor := crSQLWait;
    frmMTOOptions := TfrmMTOOptions.Create(Self);
    try
      frmMTOOptions.MTOID := FMTOID;
      frmMTOOptions.ShowModal;
    finally
      frmMTOOptions.Release;
      GetMTOData(FMTOID);
    end;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmMTOItems.cbManagerEnter(Sender: TObject);
begin
  dsApprovalList.DataSet := qryApprovalListActive;
end;

procedure TfrmMTOItems.cbManagerExit(Sender: TObject);
begin
  dsApprovalList.DataSet := qryApprovalList;
end;

procedure TfrmMTOItems.cbNoPropertiesChange(Sender: TObject);
begin
  if cbNo.Checked then
  begin
    edtCheckedDate.Text := '1/1/1900';
    edtCheckedBy.Text := 'SYSTEM';
    edtCompleteDate.Text := '1/1/1900';
    edtCompleteBy.Text := 'SYSTEM';
  end;
end;

procedure TfrmMTOItems.CopyToFolder(stTopFolder: String; Files: TListBox);
var
  items: String;
begin
  for items in Files.items do
  begin
    TFile.Copy(items, stTopFolder + '\' + ExtractFilename(items));
  end;
end;

procedure TfrmMTOItems.datItemsAfterPost(DataSet: TDataSet);
begin
  GetMTOData(FMTOID);
  if DataSet.FieldByName('KnobsPulls').AsBoolean then
  begin
    datMTO.Edit;
    datMTO.FieldByName('KPOrder').AsBoolean := True;
    datMTO.Post;
  end;
  if DataSet.FieldByName('Order_Date').IsNull then
  begin
    datMTO.Edit;
    datMTO.FieldByName('MTO_Ordered_Date').Clear;
    datMTO.Post;
  end;
end;

procedure TfrmMTOItems.datItemsBeforePost(DataSet: TDataSet);
begin
  if not(DataSet.FieldByName('ReadyToOrderDate').IsNull) then
    DataSet.FieldByName('ReadyToOrderBy').AsString := FUserID
  else
    DataSet.FieldByName('ReadyToOrderBy').Clear;

  if not(DataSet.FieldByName('PreOrderedDate').IsNull) then
    DataSet.FieldByName('PreOrderedBy').AsString := FUserID
  else
    DataSet.FieldByName('PreOrderedBy').Clear;

  if DataSet.FieldByName('Taxable').AsBoolean then
  begin
    if (DataSet.FieldByName('SalesTax').AsCurrency = 0) then
      DataSet.FieldByName('SalesTax').AsCurrency := DataSet.FieldByName('Qty')
        .AsInteger * (DataSet.FieldByName('POPrice').AsCurrency * 0.0875);
  end;
end;

procedure TfrmMTOItems.datItemsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Order_LoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('Order_LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('MTO_ID').AsInteger := FMTOID;
  DataSet.FieldByName('Taxable').AsBoolean := True;
end;

procedure TfrmMTOItems.datMTOAfterOpen(DataSet: TDataSet);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('JobID').AsInteger := DataSet.FieldByName('JobID')
    .AsInteger;
  qryJobInfo.Open();
end;

procedure TfrmMTOItems.datMTOBeforePost(DataSet: TDataSet);
begin
  if DataSet.FieldByName('woNum').AsString <> '' then
    DataSet.FieldByName('WOComment').AsString :=
      DataSet.FieldByName('woNum').AsString;
end;

procedure TfrmMTOItems.datPreItemsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Order_LoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('Order_LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('MTO_ID').AsInteger := FMTOID;
  DataSet.FieldByName('ItemSourceID').AsString := 'Y';
end;

procedure TfrmMTOItems.edtCancelledPropertiesEditValueChanged(Sender: TObject);
begin
  if datMTO.State in [dsEdit, dsInsert] then
  begin
    if Length(edtCancelled.Text) = 0 then
      datMTO.FieldByName('MTO_Cancelled_By').Clear
    else
      datMTO.FieldByName('MTO_Cancelled_By').AsString := FUserID;
  end;
end;

procedure TfrmMTOItems.edtCheckedDatePropertiesCloseUp(Sender: TObject);
begin
  if (Length(VarToStr(edtCheckedDate.EditingValue)) > 0) and
      (StrToDate(VarToStr(edtCheckedDate.EditingValue)) < Date) then
  begin
    MessageDlg('Please enter todays date.', mtWarning, [mbOK], 0);
    edtCheckedDate.Clear;
    edtCheckedBy.Clear;
    edtCheckedDate.SetFocus;
  end
  else if edtCheckedBy.Text = '' then
    edtCheckedBy.Text := FUserID;
end;

procedure TfrmMTOItems.edtCheckedDatePropertiesEditValueChanged
  (Sender: TObject);
begin
  if edtCheckedDate.Text <> '' then edtStartedDate.Enabled := FAllowMTO;
end;

procedure TfrmMTOItems.edtCompleteDatePropertiesCloseUp(Sender: TObject);
begin
  if (Length(VarToStr(edtCompleteDate.EditingValue)) > 0) and
      (StrToDate(VarToStr(edtCompleteDate.EditingValue)) < Date) then
  begin
    MessageDlg('Please enter todays date.', mtWarning, [mbOK], 0);
    edtCompleteDate.Clear;
    edtCompleteBy.Clear;
    edtCompleteDate.SetFocus;
  end
  else
    if edtCompleteBy.Text = '' then edtCompleteBy.Text := FUserID;
end;

procedure TfrmMTOItems.edtCompleteDatePropertiesEditValueChanged
  (Sender: TObject);
begin
  if ((edtCompleteDate.Text <> '') and (edtCheckedDate.Text = '')) then
    edtCheckedDate.Enabled := FApproveMTO;
end;

procedure TfrmMTOItems.edtStartedDatePropertiesCloseUp(Sender: TObject);
begin
  if (Length(VarToStr(edtStartedDate.EditingValue)) > 0) and
      (StrToDate(VarToStr(edtStartedDate.EditingValue)) < Date) then
  begin
    MessageDlg('Please enter todays date.', mtWarning, [mbOK], 0);
    edtStartedDate.Clear;
    edtStartedBy.Clear;
    edtStartedDate.SetFocus;
  end
  else
    if edtStartedBy.Text = '' then edtStartedBy.Text := FUserID;
end;

procedure TfrmMTOItems.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if (datMTO.State in [dsEdit, dsInsert]) or
      (datItems.State in [dsEdit, dsInsert]) or
       (datPreItems.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes)
    then
    begin
      acSaveExecute(Self);
    end
    else
    begin
      datItems.Cancel;
      datPreItems.Cancel;
      datMTO.Cancel;
    end;
  end;
  updEdgeBandingAllocated.ParamByName('MTOID').AsInteger := FMTOID;
  updEdgeBandingAllocated.Execute();
end;

procedure TfrmMTOItems.FormShow(Sender: TObject);
var
  sJobNumFull: String;
begin
  qryApprovalList.Close;
  qryApprovalList.Open();

  qryApprovalListActive.Close;
  qryApprovalListActive.Open();

  qryVendors.Close;
  qryVendors.Open();

  qryGLCodes.Close;
  qryGLCodes.Open();

  qryMaterialClass.Close;
  qryMaterialClass.Open();

  FApproveMTO := False;
  FAllowMTO := False;
  qryMTOApprovals.Close;
  qryMTOApprovals.ParamByName('UserID').AsString := FUserID;
  qryMTOApprovals.Open();

  if qryMTOApprovals.RecordCount = 1 then
  begin
    FApproveMTO := qryMTOApprovals.FieldByName('ApproveMTO').AsBoolean;
    FAllowMTO := qryMTOApprovals.FieldByName('AllowMTO').AsBoolean;
    FIsMTOAdmin := qryMTOApprovals.FieldByName('AllowMTOAdmin').AsBoolean;
    FIsMTODelete := qryMTOApprovals.FieldByName('AllowMTODelete').AsBoolean;
  end;

  if FIsMTOAdmin then
  begin
    tvItems.PopupMenu := pmItemInfo;
    tvPreItems.PopupMenu := pmPreItemInfo;
  end;

  btnAdmin.Enabled := FIsMTOAdmin;
  tvItemsDelete.VisibleForCustomization := False;
  tvPreItemsDelete.VisibleForCustomization := False;

  edtAttention.Visible := False;
  lbAttention.Visible := False;

  edtWOComment.Visible := False;
  lbWOComment.Visible := False;

  tvItemsDelete.Visible := False;
  tvPreItemsDelete.Visible := False;

  tvItemsInStock.Visible := FIsMTOAdmin;
  tvItemsPOPrice.Visible := FIsMTOAdmin;
  tvItemsPOLeadTime.Visible := FIsMTOAdmin;
  tvItemsPONotes.Visible := FIsMTOAdmin;
  tvItemsAttentionNotes.Visible := FIsMTOAdmin;

  btnPrintBarCodes.Visible := FIsMTOAdmin;
  ToolButton6.Visible := FIsMTOAdmin;
  btnMTOPOPrint.Visible := FIsMTOAdmin;
  ToolButton9.Visible := FIsMTOAdmin;

{$REGION 'Sales Engineering/Work Order/ScoreCard/IT'}
  if (ContainsText(FCaller, 'SalesEng')) or
      (ContainsText(FCaller, 'WorkOrder')) or
       (ContainsText(FCaller, 'ScoreCard')) or
        (ContainsText(FCaller, 'IT')) then
  begin
    if FMTOID = 0 then
    begin
      // Create New MTO Record
      FMTOID := GetMTOID(FJobID);
      if FMTOID = 0 then
      begin
        datNewMTO.Close;
        datNewMTO.ParamByName('JobID').AsInteger := FJobID;
        datNewMTO.ParamByName('UserID').AsString := FUserID;
        datNewMTO.ParamByName('WONUM').AsString := FWONum;
        datNewMTO.Open;

        FMTOID := datNewMTO.FieldByName('MTOID').AsInteger;
        datNewMTO.Close;
      end;
    end;
  end
{$ENDREGION}
  else
{$REGION 'Stand Alone'}
  // STAND ALONE LAUNCH
  begin
    // FMTOID := GetMTOID(FJobID);
    if FMTOID <> 0 then
    begin
      edtCompleteDate.Enabled := True;
    end;
  end;
{$ENDREGION}
  GetMTOData(FMTOID);
  GetMTOItems(FMTOID);

  if edtCheckedDate.Text <> '' then edtCheckedDate.Enabled := False;
  if edtCompleteDate.Text <> '' then edtCompleteDate.Enabled := False;
  if edtStartedDate.Text <> '' then edtStartedDate.Enabled := False;
  if edtCancelled.Text <> '' then edtCancelled.Enabled := False;

  if edtLoggedInDate.Text = '' then edtCompleteDate.Enabled := False;
  if edtLoggedInDate.Text = '' then edtCheckedDate.Enabled := False;
  if edtLoggedInDate.Text = '' then edtStartedDate.Enabled := False;

  if edtCompleteDate.Text = '' then edtCheckedDate.Enabled := False;
  if edtCompleteDate.Text = '' then edtStartedDate.Enabled := False;

  if edtCheckedDate.Text = '' then edtStartedDate.Enabled := False;

  btnDeleteOrderItem.Enabled := FIsMTODelete and (edtCheckedDate.Text = '');

  if edtPart.Text <> '' then
    sJobNumFull := edtJobNum.Text + '-' + edtPart.Text
  else
    sJobNumFull := edtJobNum.Text;

  dxComponentPrinter1Link1.ReportTitle.Text := 'Materials to Order for Job #' +
    sJobNumFull;

  lbPreOrderStatus.Caption := GetPreOrderStatus(FMTOID);

  SaveGridToRegistry(tvItems);
  SaveGridToRegistry(tvPreItems);
end;

procedure TfrmMTOItems.GetMTOData(const aMTOID: Integer);
begin
  datMTO.Close;
  datMTO.ParamByName('MTOID').AsInteger := aMTOID;
  datMTO.Open();
  if datMTO.RecordCount = 1 then
  begin
    if (Length(FWONum) > 0) and
      (Length(datMTO.FieldByName('WONum').AsString) = 0) then
    begin
      datMTO.Edit;
      datMTO.FieldByName('WONum').AsString := FWONum;
    end;

  end;
end;

function TfrmMTOItems.GetMTOID(const aJobID: Integer): Integer;
begin
  Result := 0;
  qryMTOIDJobID.Close;
  qryMTOIDJobID.ParamByName('JobID').AsInteger := aJobID;
  qryMTOIDJobID.Open();
  if qryMTOIDJobID.RecordCount > 0 then
  begin
    Result := qryMTOIDJobID.FieldByName('ID').AsInteger;
  end;
  qryMTOIDJobID.Close;
end;

procedure TfrmMTOItems.GetMTOItems(const aMTOID: Integer);
begin
  datItems.Close;
  datItems.SQL.Clear;
  datItems.SQL.Add('SELECT * ' + 'FROM MTO_Orders ' + 'WHERE MTO_ID = ' +
    QuotedStr(IntToStr(aMTOID)) + '  AND Parts_CancelledDate IS NULL ' +
    '  AND ISNULL(ItemSourceID,''N'') <> ''Y''');
  datItems.Open();

  datPreItems.Close;
  datPreItems.SQL.Clear;
  datPreItems.SQL.Add('SELECT * ' + 'FROM MTO_Orders ' + 'WHERE MTO_ID = ' +
    QuotedStr(IntToStr(aMTOID)) + '  AND Parts_CancelledDate IS NULL ' +
    '  AND ItemSourceID = ''Y'' ');
  datPreItems.Open();
end;

function TfrmMTOItems.GetOptionsPricing(const aPartNum: string;
  var OPID, Price, LeadTime: String): Boolean;
begin
  Result := False;
  qryOptionsPricing.Close;
  qryOptionsPricing.ParamByName('PartNum').AsString := aPartNum;
  qryOptionsPricing.Open;
  if qryOptionsPricing.RecordCount = 1 then
  begin
    Result := True;
    OPID := qryOptionsPricing.FieldByName('OPID').AsString;
    Price := qryOptionsPricing.FieldByName('Dist_Cost').AsString;
    LeadTime := qryOptionsPricing.FieldByName('Dist_LeadTime').AsString;
  end;
  qryOptionsPricing.Close;
end;

function TfrmMTOItems.GetPreOrderStatus(const aMTOID: Integer): String;
begin
  Result := '';
  qryPreOrderStatus.Close;
  qryPreOrderStatus.ParamByName('MTOID').AsInteger := aMTOID;
  qryPreOrderStatus.Open;
  if qryPreOrderStatus.RecordCount = 1 then
    Result := qryPreOrderStatus.FieldByName('PreOrderStatus').AsString;
  qryPreOrderStatus.Close;
end;

procedure TfrmMTOItems.MenuItem3Click(Sender: TObject);
var
  frmMTOItemTaxable: TfrmMTOItemTaxable;
  FPreOrder: Boolean;
begin
  inherited;

  if datMTO.State in [dsEdit, dsInsert] then
    datMTO.Post;
  if datItems.State in [dsEdit, dsInsert] then
    datItems.Post;
  if datPreItems.State in [dsEdit, dsInsert] then
    datPreItems.Post;

  if grdMTO.ActiveLevel = lvItems then
    FPreOrder := False
  else
    FPreOrder := True;

  frmMTOItemTaxable := TfrmMTOItemTaxable.Create(Self);
  try
    frmMTOItemTaxable.IsPreOrder := FPreOrder;
    frmMTOItemTaxable.MTOID := FMTOID;
    frmMTOItemTaxable.ShowModal;
  finally
    frmMTOItemTaxable.Release;
  end;

  GetMTOItems(FMTOID);
end;

procedure TfrmMTOItems.POGLAccountandFreight1Click(Sender: TObject);
var
  PONumber, GLAccount: String;
  frmMTOPOInfo: TfrmMTOPOInfo;
begin
  inherited;
  PONumber := VarToStr(tvItems.DataController.GetValue
    (tvItems.Controller.SelectedRecords[0].RecordIndex, tvItemsPONum.Index));
  GLAccount := VarToStr(tvItems.DataController.GetValue
    (tvItems.Controller.SelectedRecords[0].RecordIndex,
    tvItemsGLAccount.Index));

  if Length(PONumber) = 0 then
  begin
    MessageDlg('Please enter a PO Number.', mtWarning, [mbOK], 0);
  end
  else
  begin
    if datMTO.State in [dsEdit, dsInsert] then
      datMTO.Post;
    if datItems.State in [dsEdit, dsInsert] then
      datItems.Post;
    if datPreItems.State in [dsEdit, dsInsert] then
      datPreItems.Post;

    frmMTOPOInfo := TfrmMTOPOInfo.Create(Self);
    try
      frmMTOPOInfo.PONum := PONumber;
      frmMTOPOInfo.GLAccount := GLAccount;
      frmMTOPOInfo.ShowModal;
    finally
      if datItems.State in [dsEdit, dsInsert] then
      begin
        datItems.FieldByName('GLAccount').AsString := frmMTOPOInfo.GLAccount;
      end
      else
      begin
        datItems.Edit;
        datItems.FieldByName('GLAccount').AsString := frmMTOPOInfo.GLAccount;
      end;
      frmMTOPOInfo.Release;
    end;
  end;
end;

procedure TfrmMTOItems.POGLAccountandFreight2Click(Sender: TObject);
var
  PONumber, GLAccount: String;
  frmMTOPOInfo: TfrmMTOPOInfo;
begin
  inherited;
  PONumber := VarToStr(tvPreItems.DataController.GetValue
    (tvPreItems.Controller.SelectedRecords[0].RecordIndex,
    tvPreItemsPONum.Index));
  GLAccount := VarToStr(tvPreItems.DataController.GetValue
    (tvPreItems.Controller.SelectedRecords[0].RecordIndex,
    tvPreItemsGLAccount.Index));

  if Length(PONumber) = 0 then
  begin
    MessageDlg('Please enter a PO Number.', mtWarning, [mbOK], 0);
  end
  else
  begin
    if datMTO.State in [dsEdit, dsInsert] then
      datMTO.Post;
    if datItems.State in [dsEdit, dsInsert] then
      datItems.Post;
    if datPreItems.State in [dsEdit, dsInsert] then
      datPreItems.Post;

    frmMTOPOInfo := TfrmMTOPOInfo.Create(Self);
    try
      frmMTOPOInfo.PONum := PONumber;
      frmMTOPOInfo.GLAccount := GLAccount;
      frmMTOPOInfo.ShowModal;
    finally
      if datPreItems.State in [dsEdit, dsInsert] then
      begin
        datPreItems.FieldByName('GLAccount').AsString := frmMTOPOInfo.GLAccount;
      end
      else
      begin
        datPreItems.Edit;
        datPreItems.FieldByName('GLAccount').AsString := frmMTOPOInfo.GLAccount;
      end;
      frmMTOPOInfo.Free;
    end;
  end;
end;

procedure TfrmMTOItems.SendSQLEmail(lstRecipients: string;
  slBody, slAttachments: TStringList; sSubject: String);
begin
  spSendSQLEmail.UnPrepare;
  spSendSQLEmail.ParamByName('@USER').Value := FUserID;
  spSendSQLEmail.ParamByName('@SUBJECT').Value := sSubject;
  spSendSQLEmail.ParamByName('@RECIPIENTS').Value := lstRecipients;
  spSendSQLEmail.ParamByName('@HTMLBODY').Value := slBody.Text;
  spSendSQLEmail.ParamByName('@ATTACHMENT').Value := slAttachments.Text;
  spSendSQLEmail.Prepare;
  spSendSQLEmail.ExecProc;
end;

procedure TfrmMTOItems.tvItemsCanFocusRecord(Sender: TcxCustomGridTableView;
  ARecord: TcxCustomGridRecord; var AAllow: Boolean);
begin
  if (TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert) and
    (ARecord.RecordIndex <> -1) then
    AAllow := False;
end;

procedure TfrmMTOItems.tvItemsColumnHeaderClick(Sender: TcxGridTableView;
  AColumn: TcxGridColumn);
begin
  if TcxGridDBTableView(Sender).DataController.DataSet.State = dsInsert then
    Abort;
end;

procedure TfrmMTOItems.tvItemsCustomDrawColumnHeader(Sender: TcxGridTableView;
  ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
  var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmMTOItems.tvItemsDeletePropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  iRecordID: Integer;
  sID: String;
begin
  inherited;
  if btnDeleteOrderItem.Down then
  begin
    if (MessageDlg('Are you sure you want to Delete this MTO Item?',
      mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      iRecordID := tvItems.Controller.SelectedRecords[0].RecordIndex;
      sID := VarToStr(tvItems.DataController.GetValue(iRecordID,
        tvItemsID.Index));
      if datItems.Locate('ID', sID, []) then
      begin
        datItems.Delete;
      end;
    end;
  end
  else
  begin
    MessageDlg('You are not authorized to Delete Items.', mtConfirmation,
      [mbOK], 0);
  end;
end;

procedure TfrmMTOItems.tvItemsDistPropertiesNewLookupDisplayText
  (Sender: TObject; const AText: TCaption);
begin
  if Length(Trim(AText)) > 0 then
    AddVendor(AText);
end;

procedure TfrmMTOItems.tvItemsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
var
  AnotherColumn: TcxGridColumn;
  View: TcxGridDBTableView;
begin
  AAllow := False;

  if (edtReceivedDate.Text <> '') and not(FAdminMode) then
  begin
    if AItem = tvItemsLink then
      AAllow := True;
    tvItemsLink.Properties.ReadOnly := True;
    Exit;
  end;

  View := grdMTO.FocusedView as TcxGridDBTableView;
  AnotherColumn := View.GetColumnByFieldName('Order_Date');
  if (edtCheckedDate.Text = '') then
  begin
    if (VarToStr(AnotherColumn.EditValue) <> '') and
      (AItem = tvItemsParts_CancelledDate) then
      AAllow := False
    else
      AAllow := True;
  end
  else
  begin
    if (VarToStr(AnotherColumn.EditValue) = '') and
      (AItem = tvItemsParts_CancelledDate) then
      AAllow := False
    else
    begin
      if (AItem = tvItemsParts_CancelledDate) or (AItem = tvItemsSpecial) or
        (AItem = tvItemsDist) or (AItem = tvItemsDepartment) or
        (AItem = tvItemsDistStock) or (AItem = tvItemsOrder_Date) or
        (AItem = tvItemsExpected_Date) or (AItem = tvItemsPONum) or
        (AItem = tvItemsPOPrice) or (AItem = tvItemsGLAccount) or
        (AItem = tvItemsPONotes) or (AItem = tvItemsAttentionNotes) or
        (AItem = tvItemsAcct_Notes) or (AItem = tvItemsReceived_Date) or
        (AItem = tvItemsPreOrderedBy) or (AItem = tvItemsPreOrderedDate) or
        (AItem = tvItemsEarliestAvailableDate) or (AItem = tvItemsOrder_By) or
        (AItem = tvItemsReceived_By) or (AItem = tvItemsPOLeadTime) or
        (AItem = tvItemsInStock) or (AItem = tvItemsLink) then
        AAllow := True;
    end;
  end;

  if FAdminMode then
    AAllow := True;

end;

procedure TfrmMTOItems.tvItemsInStockPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  if not(datItems.State in [dsEdit, dsInsert]) then
    datItems.Edit;
  datItems.FieldByName('Order_Date').AsDateTime := Date;
  datItems.FieldByName('Expected_Date').AsDateTime := Date;
  datItems.FieldByName('Received_Date').AsDateTime := Date;
  datItems.FieldByName('Order_By').AsString := FUserID;
  datItems.FieldByName('Received_By').AsString := FUserID;
  datItems.FieldByName('PONum').AsString := 'in-stock';
end;

procedure TfrmMTOItems.tvItemsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvItems.Controller.FocusedRowIndex = -1 then
    if (Key = VK_DOWN) or (Key = VK_UP) then
      Abort;
end;

procedure TfrmMTOItems.tvItemsLinkGetDisplayText(Sender: TcxCustomGridTableItem;
  ARecord: TcxCustomGridRecord; var AText: string);
begin
  if ContainsText(AText, '.com') then
    AText := Copy(AText, 0, Pos('.com', AText) + 3);
end;

procedure TfrmMTOItems.tvItemsOrder_DatePropertiesValidate(Sender: TObject;
  var DisplayValue: TcxEditValue; var ErrorText: TCaption; var Error: Boolean);
begin
  if VarToStr(DisplayValue) = '' then
  begin
    tvItems.DataController.DataSet.FieldByName('Order_By').Clear;
    tvItems.DataController.DataSet.FieldByName('Order_Date').Clear;
  end
  else
  begin
    tvItems.DataController.DataSet.FieldByName('Order_By').AsString := FUserID;
    tvItems.DataController.DataSet.FieldByName('Order_Date').AsString :=
      DisplayValue;
  end;
end;

procedure TfrmMTOItems.tvItemsPartNumPropertiesValidate(Sender: TObject;
  var DisplayValue: TcxEditValue; var ErrorText: TCaption; var Error: Boolean);
var
  PartNum, OPID, Price, LeadTime: String;
begin
  PartNum := DisplayValue;
  if GetOptionsPricing(PartNum, OPID, Price, LeadTime) then
  begin
    if Length(Trim(VarToStr(tvItems.DataController.DataSet.FieldValues
      ['POPrice']))) = 0 then
      tvItems.DataController.DataSet.FieldValues['POPrice'] :=
        StrToFloatDef(Price, 0);
    if Length(Trim(VarToStr(tvItems.DataController.DataSet.FieldValues
      ['POLeadTime']))) = 0 then
      tvItems.DataController.DataSet.FieldValues['POLeadTime'] := LeadTime;
    if Length(Trim(VarToStr(tvItems.DataController.DataSet.FieldValues
      ['PartNum']))) = 0 then
      tvItems.DataController.DataSet.FieldValues['PartNum'] := PartNum;
  end;
end;

procedure TfrmMTOItems.tvItemsReadyToPreOrderDatePropertiesValidate
  (Sender: TObject; var DisplayValue: TcxEditValue; var ErrorText: TCaption;
  var Error: Boolean);
begin
  if VarToStr(DisplayValue) = '' then
    tvItems.DataController.DataSet.FieldByName('ReadyToPreOrderBy').Clear
  else
    tvItems.DataController.DataSet.FieldByName('ReadyToPreOrderBy').AsString
      := FUserID;
end;

procedure TfrmMTOItems.tvPreItemsDeletePropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  iRecordID: Integer;
  sID: String;
begin
  if (MessageDlg('Are you sure you want to Delete this MTO Item?',
    mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    iRecordID := tvPreItems.Controller.SelectedRecords[0].RecordIndex;
    sID := VarToStr(tvPreItems.DataController.GetValue(iRecordID,
      tvPreItemsID.Index));
    if datPreItems.Locate('ID', sID, []) then
    begin
      datPreItems.Delete;
    end;
  end;
end;

procedure TfrmMTOItems.tvPreItemsDistPropertiesNewLookupDisplayText
  (Sender: TObject; const AText: TCaption);
begin
  if Length(Trim(AText)) > 0 then
    AddVendor(AText);
end;

procedure TfrmMTOItems.tvPreItemsInStockPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
begin
  datPreItems.Edit;
  datPreItems.FieldByName('Order_Date').AsDateTime := Date;
  datPreItems.FieldByName('Expected_Date').AsDateTime := Date;
  datPreItems.FieldByName('Received_Date').AsDateTime := Date;
  datPreItems.FieldByName('Order_By').AsString := FUserID;
  datPreItems.FieldByName('Received_By').AsString := FUserID;
  datPreItems.FieldByName('PONum').AsString := 'in-stock';
  datPreItems.Post;
end;

procedure TfrmMTOItems.tvPreItemsKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if tvPreItems.Controller.FocusedRowIndex = -1 then
    if (Key = VK_DOWN) or (Key = VK_UP) then
      Abort;
end;

procedure TfrmMTOItems.tvPreItemsOrder_DatePropertiesValidate(Sender: TObject;
  var DisplayValue: TcxEditValue; var ErrorText: TCaption; var Error: Boolean);
begin
  if VarToStr(DisplayValue) = '' then
  begin
    tvPreItems.DataController.DataSet.FieldByName('Order_By').Clear;
    tvPreItems.DataController.DataSet.FieldByName('Order_Date').Clear;
  end
  else
  begin
    tvPreItems.DataController.DataSet.FieldByName('Order_By').AsString
      := FUserID;
    tvPreItems.DataController.DataSet.FieldByName('Order_Date').AsString :=
      DisplayValue;
  end;
end;

procedure TfrmMTOItems.tvPreItemsPartNumPropertiesValidate(Sender: TObject;
  var DisplayValue: TcxEditValue; var ErrorText: TCaption; var Error: Boolean);
var
  PartNum, OPID, Price, LeadTime: String;
begin
  inherited;
  PartNum := DisplayValue;
  if GetOptionsPricing(PartNum, OPID, Price, LeadTime) then
  begin
    if Length(Trim(VarToStr(tvPreItems.DataController.DataSet.FieldValues
      ['POPrice']))) = 0 then
      tvPreItems.DataController.DataSet.FieldValues['POPrice'] :=
        StrToFloatDef(Price, 0);
    if Length(Trim(VarToStr(tvPreItems.DataController.DataSet.FieldValues
      ['POLeadTime']))) = 0 then
      tvPreItems.DataController.DataSet.FieldValues['POLeadTime'] := LeadTime;
    if Length(Trim(VarToStr(tvPreItems.DataController.DataSet.FieldValues
      ['PartNum']))) = 0 then
      tvPreItems.DataController.DataSet.FieldValues['PartNum'] := PartNum;
  end;
end;

procedure TfrmMTOItems.tvPreItemsReadyToPreOrderDatePropertiesValidate
  (Sender: TObject; var DisplayValue: TcxEditValue; var ErrorText: TCaption;
  var Error: Boolean);
begin
  if VarToStr(DisplayValue) = '' then
  begin
    tvPreItems.DataController.DataSet.FieldByName('ReadyToPreOrderBy').Clear;
    tvPreItems.DataController.DataSet.FieldByName('ReadyToPreOrderDate').Clear;

  end
  else
  begin
    tvPreItems.DataController.DataSet.FieldByName('ReadyToPreOrderBy').AsString
      := FUserID;
    tvPreItems.DataController.DataSet.FieldByName('ReadyToPreOrderDate')
      .AsString := DisplayValue;
  end;
end;

procedure TListBox.CreateWnd;
begin
  inherited;
  DragAcceptFiles(Handle, True);
end;

procedure TListBox.DestroyWnd;
begin
  DragAcceptFiles(Handle, False);
  inherited;
end;

procedure TListBox.WMDropFiles(var Message: TWMDropFiles);
var
  filecount, i: Integer;
  fn: array [0 .. MAX_PATH - 1] of char;
begin
  filecount := DragQueryFile(Message.Drop, $FFFFFFFF, fn, MAX_PATH);

  if DragQueryFile(Message.Drop, 0, fn, MAX_PATH) = 0 then
    Exit;

  for i := 0 to filecount - 1 do
  begin
    DragQueryFile(Message.Drop, i, fn, MAX_PATH);
    if items.IndexOf(fn) = -1 then
      items.Add(fn);
  end;
end;

end.
