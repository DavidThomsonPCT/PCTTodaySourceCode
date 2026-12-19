unit ufrmMissingContacts;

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
  dxPScxGridLnk, dxPScxGridLayoutViewLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPScxDBEditorLnks, dxPSTextLnk;

type
  TfrmMissingContacts = class(TPCTSecureForm)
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
    gvMissing: TcxGridDBTableView;
    gvMissingCompany_name: TcxGridDBColumn;
    gvMissingAcctStatus: TcxGridDBColumn;
    gvMissingStatusDetail: TcxGridDBColumn;
    gvMissingSales_Person: TcxGridDBColumn;
    gvMissingID: TcxGridDBColumn;
    Level1: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link2: TdxGridReportLink;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure gvMissingDblClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmMissingContacts: TfrmMissingContacts;

implementation

uses
  udmContactMgr, uGridOperations, ufrmContactDEF, udmContacts;

{$R *.dfm}

procedure TfrmMissingContacts.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;

end;

procedure TfrmMissingContacts.FormShow(Sender: TObject);
begin
  inherited;

    //open lookup table
  dmContactMgr.qryStatusDetail.Close;
  dmContactMgr.qryStatusDetail.sql.Clear;
  dmContactMgr.qryStatusDetail.sql.add('SELECT * FROM ContractorStatusDetail');
  dmContactMgr.qryStatusDetail.Open;

  with dmContactMgr.qryMissing do begin
    Close;
    Sql.Clear;
    sql.Add('Select * from contractor where (NOT EXISTS (Select contractor_name from ContactsView where (contractor.name = Company_name))) ');
    Open;
  end;
    with gvMissing.DataController.Filter do begin
        Clear;
        gvMissing.DataController.Filter.Root.BoolOperatorKind := fboOR;
        gvMissing.DataController.Filter.AddItem(Root,gvMissingAcctStatus,foEqual, 'Customer', 'Customer');
        gvMissing.DataController.Filter.AddItem(Root,gvMissingAcctStatus,foEqual, 'Prospect', 'Prospect');
        Active := True;
    end;
    SaveGridToRegistry(gvMissing);
end;

procedure TfrmMissingContacts.gvMissingDblClick(Sender: TObject);
var iRecordID : Integer;
    sCompanyName, sContactID, sCaller, sLinkID : String;
begin
  inherited;
//
//
//  try
//    if frmContactDEF = nil then
//      Application.CreateForm(TfrmContactDEF, frmContactDEF);
//
//    with frmContactDEF do begin
//    iRecordID       := gvMissing.Controller.SelectedRecords[0].RecordIndex;
//    sCompanyName    := VarNullToString(gvMissing.DataController.GetValue(iRecordID, gvMissingCompany_name.Index));
//    sContactID      := gvMissing.DataController.GetValue(iRecordID, gvMissingID.Index);
//    sLinkID         := VarNullToString(gvMissing.DataController.GetValue(iRecordID, gvMissingLinkID.Index));
//    sCaller         := 'CONTACTMGR';
//    frmContactDEF.ShowModal;
//  end;
//  finally
//    PCTRefreshButton1.Click;
//    FreeAndNil(frmContactDEF);
//  end;
end;

function TfrmMissingContacts.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

end.


