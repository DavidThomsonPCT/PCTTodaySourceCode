unit ufrmOrphanContacts;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, PCTExpandAll, PCTCollapseAll, PCTPageSetup,
  PCTPrintPreview, PCTPrint, PCTResetGrid, PCTRefreshButton, ComCtrls, ToolWin,
  ExtCtrls, Menus, JvMenus, JvComponentBase, JvSystemPopup, JvExControls,
  JvGradient, cxStyles, dxSkinsCore, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxTextEdit, cxDBLookupComboBox, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, dxPSPDFExportCore,
  dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd, dxPScxPageControlProducer,
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxDBEditorLnks, dxPSTextLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers;

type
  TfrmOrphanContacts = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTRefreshButton1: TPCTRefreshButton;
    PCTResetGrid1: TPCTResetGrid;
    ToolButton2: TToolButton;
    PCTPrint1: TPCTPrint;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    ToolButton3: TToolButton;
    PCTCollapseAll1: TPCTCollapseAll;
    PCTExpandAll1: TPCTExpandAll;
    ToolButton4: TToolButton;
    cxGrid1: TcxGrid;
    gvOrphanContacts: TcxGridDBTableView;
    gvOrphanContactsContact_type: TcxGridDBColumn;
    gvOrphanContactsLead_Number: TcxGridDBColumn;
    gvOrphanContactsJob_Number: TcxGridDBColumn;
    gvOrphanContactsCompany_name: TcxGridDBColumn;
    gvOrphanContactsAcctStatus: TcxGridDBColumn;
    gvOrphanContactsStatusDetail: TcxGridDBColumn;
    gvOrphanContactsSales_Person: TcxGridDBColumn;
    gvOrphanContactsTitle: TcxGridDBColumn;
    gvOrphanContactsStreet_Number: TcxGridDBColumn;
    gvOrphanContactsStreet_Name: TcxGridDBColumn;
    gvOrphanContactsAddress2: TcxGridDBColumn;
    gvOrphanContactsCity: TcxGridDBColumn;
    gvOrphanContactsState: TcxGridDBColumn;
    gvOrphanContactsZip: TcxGridDBColumn;
    gvOrphanContactsPhone: TcxGridDBColumn;
    gvOrphanContactsPhone_ext: TcxGridDBColumn;
    gvOrphanContactsCell: TcxGridDBColumn;
    gvOrphanContactsFax: TcxGridDBColumn;
    gvOrphanContactsEmail: TcxGridDBColumn;
    gvOrphanContactsLogin_Date: TcxGridDBColumn;
    gvOrphanContactsLogin_By: TcxGridDBColumn;
    gvOrphanContactsLast_Update_On: TcxGridDBColumn;
    gvOrphanContactsLast_Update_By: TcxGridDBColumn;
    gvOrphanContactsID: TcxGridDBColumn;
    Level1: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link2: TdxGridReportLink;
    gvOrphanContactsFirst_Name: TcxGridDBColumn;
    gvOrphanContactsLast_Name: TcxGridDBColumn;
    gvOrphanContactsLinkID: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvOrphanContactsDblClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmOrphanContacts: TfrmOrphanContacts;

implementation
uses udmContactMgr, uGridOperations, ufrmContactDEF, udmContacts;

{$R *.dfm}

procedure TfrmOrphanContacts.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;

end;

procedure TfrmOrphanContacts.FormShow(Sender: TObject);
begin
  inherited;

    //open lookup table
  dmContactMgr.qryStatusDetail.Close;
  dmContactMgr.qryStatusDetail.sql.Clear;
  dmContactMgr.qryStatusDetail.sql.add('SELECT * FROM ContractorStatusDetail');
  dmContactMgr.qryStatusDetail.Open;


  with dmContactMgr.qryOrphans do begin
    Close;
    Sql.Clear;
    sql.Add('Select * from ContactsView where company_name not in (select name from contractor)');// AND (leads_contacts.Contact_Type = ''Contractor'')');
    Open;
  end;

  with frmOrphanContacts do begin
    with gvOrphanContacts.DataController.Filter do begin
      Clear;
      gvOrphanContacts.DataController.Filter.AddItem(Root,gvOrphanContactsContact_type, foEqual, 'Contractor', 'Contractor');
      Active := True;
    end;
  end;
end;

procedure TfrmOrphanContacts.gvOrphanContactsDblClick(Sender: TObject);
var iRecordID : Integer;
    sCompanyName, sContactID, sCaller, sLinkID : String;
begin
  inherited;

  if gvOrphanContactsCompany_name.DataBinding.Field.Value = NULL then exit;

  try
    if frmContactDEF = nil then
      Application.CreateForm(TfrmContactDEF, frmContactDEF);

    with frmContactDEF do begin
    iRecordID       := gvOrphanContacts.Controller.SelectedRecords[0].RecordIndex;
    sContractor    := VarNullToString(gvOrphanContacts.DataController.GetValue(iRecordID, gvOrphanContactsCompany_name.Index));
    sContactID      := gvOrphanContacts.DataController.GetValue(iRecordID, gvOrphanContactsID.Index);
    sLinkID         := VarNullToString(gvOrphanContacts.DataController.GetValue(iRecordID, gvOrphanContactsLinkID.Index));
    sCaller         := 'CONTACTMGR';
    frmContactDEF.ShowModal;
  end;
  finally
    PCTRefreshButton1.Click;
    FreeAndNil(frmContactDEF);
  end;
end;

function TfrmOrphanContacts.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.


