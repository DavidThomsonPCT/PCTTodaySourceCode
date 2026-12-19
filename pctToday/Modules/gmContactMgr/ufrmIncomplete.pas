unit ufrmIncomplete;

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
  TfrmIncomplete = class(TPCTSecureForm)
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
    gvIncomplete: TcxGridDBTableView;
    gvIncompleteContact_type: TcxGridDBColumn;
    gvIncompleteLead_Number: TcxGridDBColumn;
    gvIncompleteJob_Number: TcxGridDBColumn;
    gvIncompleteCompany_name: TcxGridDBColumn;
    gvIncompleteAcctStatus: TcxGridDBColumn;
    gvIncompleteStatusDetail: TcxGridDBColumn;
    gvIncompleteSales_Person: TcxGridDBColumn;
    gvIncompleteTitle: TcxGridDBColumn;
    gvIncompleteStreet_Number: TcxGridDBColumn;
    gvIncompleteStreet_Name: TcxGridDBColumn;
    gvIncompleteAddress2: TcxGridDBColumn;
    gvIncompleteCity: TcxGridDBColumn;
    gvIncompleteState: TcxGridDBColumn;
    gvIncompleteZip: TcxGridDBColumn;
    gvIncompletePhone: TcxGridDBColumn;
    gvIncompletePhone_ext: TcxGridDBColumn;
    gvIncompleteCell: TcxGridDBColumn;
    gvIncompleteFax: TcxGridDBColumn;
    gvIncompleteEmail: TcxGridDBColumn;
    gvIncompleteLogin_Date: TcxGridDBColumn;
    gvIncompleteLogin_By: TcxGridDBColumn;
    gvIncompleteLast_Update_On: TcxGridDBColumn;
    gvIncompleteLast_Update_By: TcxGridDBColumn;
    gvIncompleteID: TcxGridDBColumn;
    Level1: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link2: TdxGridReportLink;
    gvIncompleteLinkID: TcxGridDBColumn;
    gvIncompleteFirst_Name: TcxGridDBColumn;
    gvIncompleteLast_Name: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvIncompleteDblClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmIncomplete: TfrmIncomplete;

implementation
uses udmContactMgr, uGridOperations, ufrmContactDEF, udmContacts;

{$R *.dfm}

procedure TfrmIncomplete.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;

end;

procedure TfrmIncomplete.FormShow(Sender: TObject);
begin
  inherited;

  //open lookup table
  dmContactMgr.qryStatusDetail.Close;
  dmContactMgr.qryStatusDetail.sql.Clear;
  dmContactMgr.qryStatusDetail.sql.add('SELECT * FROM ContractorStatusDetail');
  dmContactMgr.qryStatusDetail.Open;

    with dmContactMgr.qryIncomplete do begin
      Close;
      Sql.Clear;
      sql.Add('Select * from ContactsView where (alt_street_number is null) AND (alt_Street_Name is null) AND (alt_Address2 IS NULL)');
      sql.Add('UNION ALL');
      sql.Add('Select * from ContactsView where (alt_street_number is not null) AND (alt_street_Name is null) AND (alt_Address2 IS NULL)');
      sql.Add('UNION ALL');
      sql.add('select * from ContactsView where (alt_street_Number is null) and (alt_street_name is not null) AND (alt_Address2 IS NULL)');
      sql.Add('UNION ALL');
      sql.add('select * from ContactsView where (alt_state is null)');
      sql.Add('UNION ALL');
      sql.add('select * from ContactsView where (alt_city is null)');
      sql.Add('UNION ALL');
      sql.add('select * from ContactsView where (alt_zip is null)');
      Open;
    end;
    with gvIncomplete.DataController.Filter do begin
        Clear;
        gvIncomplete.DataController.Filter.Root.BoolOperatorKind := fboOR;
        gvIncomplete.DataController.Filter.AddItem(Root,gvIncompleteContact_type,foEqual, 'Contractor', 'Contractor');
        gvIncomplete.DataController.Filter.AddItem(Root,gvIncompleteContact_type,foEqual, 'Trade Partner', 'Trade Partner');
        Active := True;
    end;
    SaveGridToRegistry(gvIncomplete);
end;

procedure TfrmIncomplete.gvIncompleteDblClick(Sender: TObject);
var iRecordID : Integer;
    sCompanyName, sContactID, sCaller, sLinkID : String;
begin
  inherited;

  try
    if frmContactDEF = nil then
      Application.CreateForm(TfrmContactDEF, frmContactDEF);

    with frmContactDEF do begin
    iRecordID       := gvIncomplete.Controller.SelectedRecords[0].RecordIndex;
    sContractor    := VarNullToString(gvIncomplete.DataController.GetValue(iRecordID, gvIncompleteCompany_name.Index));
    sContactID      := gvIncomplete.DataController.GetValue(iRecordID, gvIncompleteID.Index);
    sLinkID         := VarNullToString(gvIncomplete.DataController.GetValue(iRecordID, gvincompleteLinkID.Index));
    sCaller         := 'CONTACTMGR';
    frmContactDEF.ShowModal;
  end;
  finally
    PCTRefreshButton1.Click;
    FreeAndNil(frmContactDEF);
  end;
end;

function TfrmIncomplete.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.


