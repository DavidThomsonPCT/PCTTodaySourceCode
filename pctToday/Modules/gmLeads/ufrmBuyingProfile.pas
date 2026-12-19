unit ufrmBuyingProfile;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, Menus, JvMenus, JvComponentBase, JvSystemPopup,
  ExtCtrls, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMemo,
  cxRichEdit, cxDBRichEdit, StdCtrls, JvgGroupBox, ImgList, ToolWin, dxPSGlbl,
  dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxGroupBox, dxPSContainerLnk, cxStyles, cxLookAndFeelPainters, cxGraphics,
  cxLookAndFeels, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils,
  dxPSPrVwStd, dxPScxPageControlProducer, dxPScxGridLnk,
  dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxExtDBEditorLnks, dxPScxEditorProducers, dxPScxExtEditorProducers,
  cxClasses, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmBuyingProfile = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    ToolButton4: TToolButton;
    btnPrint: TToolButton;
    btnPreview: TToolButton;
    btnConfigureReport: TToolButton;
    btnPageSetup: TToolButton;
    ToolButton9: TToolButton;
    dxComponentPrinter1: TdxComponentPrinter;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    gbReport: TcxGroupBox;
    gbCabinetDesign: TJvgGroupBox;
    memCabinetDesign: TcxDBRichEdit;
    gbCabinetMaterial: TJvgGroupBox;
    memCabinetMaterial: TcxDBRichEdit;
    gbCabinetUpgrades: TJvgGroupBox;
    memCabinetUpgrades: TcxDBRichEdit;
    gbCabinetFinish: TJvgGroupBox;
    memCabinetFinish: TcxDBRichEdit;
    gbServices: TJvgGroupBox;
    memServices: TcxDBRichEdit;
    gbPricingDisclosures: TJvgGroupBox;
    memPricing: TcxDBRichEdit;
    JvgGroupBox1: TJvgGroupBox;
    memDisclosures: TcxDBRichEdit;
    gbPrecautions: TJvgGroupBox;
    memPrecautions: TcxDBRichEdit;
    gbFavorsGiveaways: TJvgGroupBox;
    memFavorsGiveaways: TcxDBRichEdit;
    cxStyleRepository1: TcxStyleRepository;
    styEdit: TcxStyle;
    styNormal: TcxStyle;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnPostClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPreviewClick(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure btnConfigureReportClick(Sender: TObject);
    procedure btnPageSetupClick(Sender: TObject);
  private
    { Private declarations }
    bIsInserting: Boolean;
  public
    { Public declarations }
    iContractorID: Integer;
    bProfile     : Boolean;
  end;

var
  frmBuyingProfile: TfrmBuyingProfile;

implementation
uses udmLeads, ufrmLeadsDataEntry;
{$R *.dfm}


// create form
procedure TfrmBuyingProfile.FormCreate(Sender: TObject);
begin
  FormRev := '0.9';
  inherited;

end;

// show form
procedure TfrmBuyingProfile.FormShow(Sender: TObject);
begin
  inherited;

  bProfile := False;

  // load objects
  with dmLeads.qryBuyingProfile do begin
    Sql.Clear;
    Sql.Add('Select * from BuyingProfile where ExternalID=' + IntToStr(iContractorID));
    Open;
    if RecordCount = 0 then begin
      Insert;
      FieldByName('ExternalID').AsInteger := iContractorID;
      bIsInserting := True;
    end
    else begin
      Edit;
      bIsInserting := False;
    end;
  end;
  // set report title
  dxComponentPrinter1.CurrentLink.ReportTitle.Text := 'Buying Profile for ' + frmLeadsDataEntry.edCompanyName.Text;
end;

// close form
procedure TfrmBuyingProfile.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  // form close
  dmLeads.qryBuyingProfile.Cancel;
  dmLeads.qryBuyingProfile.Close;
end;

// cancel edits
procedure TfrmBuyingProfile.btnCancelClick(Sender: TObject);
begin
  inherited;
  dmLeads.qryBuyingProfile.Cancel;
  if bIsInserting then
    dmLeads.qryBuyingProfile.Insert
  else
    dmLeads.qryBuyingProfile.Edit  
end;


// post edits
procedure TfrmBuyingProfile.btnPostClick(Sender: TObject);
begin
  inherited;
  dmLeads.qryBuyingProfile.Post;
  dmLeads.qryBuyingProfile.Edit;

  //UPDATE
  if ((memCabinetDesign.Text <> '') OR (memCabinetMaterial.Text <> '') OR (memCabinetUpgrades.Text <> '') OR (memCabinetFinish.Text <> '') OR (memServices.Text <> '')
  OR (memPricing.Text <> '') OR (memDisclosures.Text <> '') OR (memFavorsGiveaways.Text <> '') OR (memPrecautions.Text <> '')) then begin
    dmLeads.ADOCommand1.CommandText := 'UPDATE Contractor SET BusinessProfile = ''True'' WHERE ID=' + IntToStr(iContractorID);
    dmLeads.ADOCommand1.Execute;
  end else begin
    dmLeads.ADOCommand1.CommandText := 'UPDATE Contractor SET BusinessProfile = ''False'' WHERE ID=' + IntToStr(iContractorID);
    dmLeads.ADOCommand1.Execute;
  end;
end;


// preview
procedure TfrmBuyingProfile.btnPreviewClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Preview(True, nil);
end;


// print
procedure TfrmBuyingProfile.btnPrintClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.Print(True,nil,nil);
end;


// design report
procedure TfrmBuyingProfile.btnConfigureReportClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.DesignReport(nil);
end;


// print page setup
procedure TfrmBuyingProfile.btnPageSetupClick(Sender: TObject);
begin
  inherited;
  dxComponentPrinter1.PageSetup(nil);
end;



end.
