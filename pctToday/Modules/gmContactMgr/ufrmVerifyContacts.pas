unit ufrmVerifyContacts;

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
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxCheckBox, cxCalendar, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers;

type
  TfrmVerifyContacts = class(TPCTSecureForm)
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
    gvVerifyContacts: TcxGridDBTableView;
    gvVerifyContactsContact_type: TcxGridDBColumn;
    gvVerifyContactsLead_Number: TcxGridDBColumn;
    gvVerifyContactsJob_Number: TcxGridDBColumn;
    gvVerifyContactsCompany_name: TcxGridDBColumn;
    gvVerifyContactsAcctStatus: TcxGridDBColumn;
    gvVerifyContactsStatusDetail: TcxGridDBColumn;
    gvVerifyContactsSales_Person: TcxGridDBColumn;
    gvVerifyContactsTitle: TcxGridDBColumn;
    gvVerifyContactsStreet_Number: TcxGridDBColumn;
    gvVerifyContactsStreet_Name: TcxGridDBColumn;
    gvVerifyContactsAddress2: TcxGridDBColumn;
    gvVerifyContactsCity: TcxGridDBColumn;
    gvVerifyContactsState: TcxGridDBColumn;
    gvVerifyContactsZip: TcxGridDBColumn;
    gvVerifyContactsPhone: TcxGridDBColumn;
    gvVerifyContactsPhone_ext: TcxGridDBColumn;
    gvVerifyContactsCell: TcxGridDBColumn;
    gvVerifyContactsFax: TcxGridDBColumn;
    gvVerifyContactsEmail: TcxGridDBColumn;
    gvVerifyContactsLogin_Date: TcxGridDBColumn;
    gvVerifyContactsLogin_By: TcxGridDBColumn;
    gvVerifyContactsLast_Update_On: TcxGridDBColumn;
    gvVerifyContactsLast_Update_By: TcxGridDBColumn;
    gvVerifyContactsID: TcxGridDBColumn;
    Level1: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link2: TdxGridReportLink;
    gvVerifyContactsVerified_Date: TcxGridDBColumn;
    gvVerifyContactsVerified_By: TcxGridDBColumn;
    gvVerifyContactsFirst_Name: TcxGridDBColumn;
    gvVerifyContactsLast_Name: TcxGridDBColumn;
    gvVerifyContactsLinkID: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvVerifyContactsDblClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmVerifyContacts: TfrmVerifyContacts;

implementation
uses udmContactMgr, ufrmContactDEF, uGridOperations, uGasBinder;

{$R *.dfm}

procedure TfrmVerifyContacts.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;

end;

procedure TfrmVerifyContacts.FormShow(Sender: TObject);
begin
  inherited;

  //open lookup table
  dmContactMgr.qryStatusDetail.Close;
  dmContactMgr.qryStatusDetail.sql.Clear;
  dmContactMgr.qryStatusDetail.sql.add('SELECT * FROM ContractorStatusDetail');
  dmContactMgr.qryStatusDetail.Open;

    with dmContactMgr.qryVerify do begin
      Close;
      sql.Clear;
      sql.Add('SELECT * ');
      sql.Add('from ContactsView');
      sql.Add('WHERE ((Contact_Type = ''Contractor'') OR (Contact_Type = ''Trade Partner''))');
//      sql.Add('WHERE Verified_Date is null');
      Open;
    end;

    with gvVerifyContacts.DataController.Filter do begin
        Clear;
        gvVerifyContacts.DataController.Filter.AddItem(Root,gvVerifyContactsVerified_Date, foEqual, NULL, '' );
        Active := True;
    SaveGridToRegistry(gvVerifyContacts);
    end;

    SaveGridToRegistry(gvVerifyContacts);


end;

procedure TfrmVerifyContacts.gvVerifyContactsDblClick(Sender: TObject);
var iRecordID : Integer;
    sCompanyName, sContactID, sCaller : String;
begin
  inherited;

  try
    if frmContactDEF = nil then
      Application.CreateForm(TfrmContactDEF, frmContactDEF);

    with frmContactDEF do begin
    iRecordID       := gvVerifyContacts.Controller.SelectedRecords[0].RecordIndex;
    sContractor    := VarNullToString(gvVerifyContacts.DataController.GetValue(iRecordID, gvVerifyContactsCompany_name.Index));
    sContactID      := gvVerifyContacts.DataController.GetValue(iRecordID, gvVerifyContactsID.Index);
    sLinkID         := VarNullToString(gvVerifyContacts.DataController.GetValue(iRecordID, gvVerifyContactsLinkID.Index));
    sCaller         := 'CONTACTMGR';
    frmContactDEF.ShowModal;
  end;
  finally
    PCTRefreshButton1.Click;
    FreeAndNil(frmContactDEF);
  end;
//  try
//    if frmVerifyForm = nil then
//      Application.CreateForm(TfrmVerifyForm, frmVerifyForm);
//
//    with frmVerifyForm do begin
//    iRecordID   := gvVerifyContacts.Controller.SelectedRecords[0].RecordIndex;
//    sContactID  := gvVerifyContacts.DataController.GetValue(iRecordID, gvVerifyContactsID.Index);
//    frmVerifyForm.ShowModal;
//  end;
//  finally
//    FreeAndNil(frmVerifyForm);
//    PCTRefreshButton1.Click;
//  end;
end;

function TfrmVerifyContacts.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;
end.


