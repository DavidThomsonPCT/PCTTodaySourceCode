unit ufrmDuplicateContacts;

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
  TfrmDuplicateContacts = class(TPCTSecureForm)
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
    gvDuplicateContacts: TcxGridDBTableView;
    gvDuplicateContactsContact_type: TcxGridDBColumn;
    gvDuplicateContactsLead_Number: TcxGridDBColumn;
    gvDuplicateContactsJob_Number: TcxGridDBColumn;
    gvDuplicateContactsCompany_name: TcxGridDBColumn;
    gvDuplicateContactsAcctStatus: TcxGridDBColumn;
    gvDuplicateContactsStatusDetail: TcxGridDBColumn;
    gvDuplicateContactsSales_Person: TcxGridDBColumn;
    gvDuplicateContactsTitle: TcxGridDBColumn;
    gvDuplicateContactsStreet_Number: TcxGridDBColumn;
    gvDuplicateContactsStreet_Name: TcxGridDBColumn;
    gvDuplicateContactsAddress2: TcxGridDBColumn;
    gvDuplicateContactsCity: TcxGridDBColumn;
    gvDuplicateContactsState: TcxGridDBColumn;
    gvDuplicateContactsZip: TcxGridDBColumn;
    gvDuplicateContactsPhone: TcxGridDBColumn;
    gvDuplicateContactsPhone_ext: TcxGridDBColumn;
    gvDuplicateContactsCell: TcxGridDBColumn;
    gvDuplicateContactsFax: TcxGridDBColumn;
    gvDuplicateContactsEmail: TcxGridDBColumn;
    gvDuplicateContactsLogin_Date: TcxGridDBColumn;
    gvDuplicateContactsLogin_By: TcxGridDBColumn;
    gvDuplicateContactsLast_Update_On: TcxGridDBColumn;
    gvDuplicateContactsLast_Update_By: TcxGridDBColumn;
    gvDuplicateContactsID: TcxGridDBColumn;
    Level1: TcxGridLevel;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link2: TdxGridReportLink;
    gvDuplicateContactsLinked: TcxGridDBColumn;
    gvDuplicateContactsLinked_Date: TcxGridDBColumn;
    gvDuplicateContactsLinked_By: TcxGridDBColumn;
    btnLinkContacts: TToolButton;
    ToolButton6: TToolButton;
    gvDuplicateContactsLinkID: TcxGridDBColumn;
    gvDuplicateContactsFirst_Name: TcxGridDBColumn;
    gvDuplicateContactsLast_Name: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure btnLinkContactsClick(Sender: TObject);
    function GetLinkID : String;
    procedure gvDuplicateContactsDblClick(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
    procedure gvDuplicateContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    iLinkID : Integer;
  end;

var
  frmDuplicateContacts: TfrmDuplicateContacts;

implementation
uses udmContactMgr, uGridOperations, uGasBinder, ufrmContactDEF, udmContacts;

{$R *.dfm}

procedure TfrmDuplicateContacts.btnLinkContactsClick(Sender: TObject);
var sSql, sUser : String; dToday : TDateTime;
begin
  inherited;

  Toolbar1.SetFocus;

  dToday  := Now;
  sUser   := gasBinder.UserID;

  GetLinkID;
  iLinkID := iLinkID + 1;

  sSql :=        ' UPDATE Leads_Contacts SET Linked_Date = ''' + DateToStr(dToday) + ''', Linked_By = ''' + sUser + ''', LinkID = ''' + IntToStr(iLinkID) + '''';
  sSql := sSql + ' WHERE Leads_Contacts.Linked = ''True'' and LinkID is null';
  dmContactMgr.adoCommand.CommandText := sSql;
  dmContactMgr.adoCommand.Execute;

  PCTRefreshButton1.Click;

end;


function TfrmDuplicateContacts.GetLinkID : String;
begin
  inherited;

  with dmContactMgr.qrySearch do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT MAX(LinkID) as LastLinkID from Leads_Contacts');
    Open;
  end;

//  begin
    iLinkID := dmContactMgr.qrySearch.FieldValues['LastLinkID'];
//    iLinkID := (iLinkID) + 1;
//    iLinkID := IntToStr(iLinkID);
//  end;
end;


procedure TfrmDuplicateContacts.gvDuplicateContactsDblClick(Sender: TObject);
var iRecordID : Integer;
    sCompanyName, sContactID, sCaller, sLinkID : String;
begin
  inherited;


  try
    if frmContactDEF = nil then
      Application.CreateForm(TfrmContactDEF, frmContactDEF);

    with frmContactDEF do begin
    iRecordID       := gvDuplicateContacts.Controller.SelectedRecords[0].RecordIndex;
    sContractor    := VarNuLLToString(gvDuplicateContacts.DataController.GetValue(iRecordID, gvDuplicateContactsCompany_name.Index));
    sContactID      := gvDuplicateContacts.DataController.GetValue(iRecordID, gvDuplicateContactsID.Index);
    sLinkID         := VarNulLToString(gvDuplicateContacts.DataController.GetValue(iRecordID, gvDuplicateContactsLinkID.Index));
    sCaller         := 'CONTACTMGR';
    frmContactDEF.ShowModal;
  end;
  finally
    PCTRefreshButton1.Click;
    FreeAndNil(frmContactDEF);
  end;
end;

procedure TfrmDuplicateContacts.gvDuplicateContactsEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
 AAllow := False;
 if AItem = gvDuplicateContactsLinked then
    AAllow := True;
end;

function TfrmDuplicateContacts.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmDuplicateContacts.FormCreate(Sender: TObject);
begin
  FormRev := '1.0b';
  inherited;

end;

procedure TfrmDuplicateContacts.FormShow(Sender: TObject);
begin
  inherited;

  //open lookup table
  dmContactMgr.qryStatusDetail.Close;
  dmContactMgr.qryStatusDetail.sql.Clear;
  dmContactMgr.qryStatusDetail.sql.add('SELECT * FROM ContractorStatusDetail');
  dmContactMgr.qryStatusDetail.Open;

//    with dmContactMgr.qryDuplicates do begin
//      Close;
//      sql.Clear;
//      sql.Add('SELECT Leads_Contacts.ID, Leads_Contacts.Company_Name, Leads_Contacts.First_Name, Leads_Contacts.Last_Name, Leads_Contacts.Title, Leads_Contacts.Phone,');
//      sql.Add('Leads_Contacts.Phone_ext, Leads_Contacts.Cell, Leads_Contacts.Fax, Leads_Contacts.Email,');
//      sql.Add('Leads_Contacts.Street_Number AS Alt_Street_Number, Leads_Contacts.Street_Name AS Alt_Street_Name,');
//      sql.Add('Leads_Contacts.City AS Alt_City, Leads_Contacts.State AS Alt_State, Leads_Contacts.Zip AS Alt_Zip, Leads_Contacts.Trade,');
//      sql.Add('Leads_Contacts.Login_Date, Leads_Contacts.Login_By, Leads_Contacts.Address2 AS Alt_Address2, Leads_Contacts.Contact_Type,');
//      sql.Add('Leads_Contacts.Lead_Number, Leads_Contacts.Job_Number, Leads_Contacts.CloseDate, Leads_Contacts.CloseMemo,');
//      sql.Add('Leads_Contacts.CloseBy, Leads_Contacts.Last_Update_On, Leads_Contacts.Last_Update_By, Contractor.Sales_Person,');
//      sql.Add('Contractor.AcctStatus, Contractor.Street_Number AS Company_Street_Number, Contractor.Street_Name AS Company_Street_Name,');
//      sql.Add('Contractor.Address2 AS Company_Address2, Contractor.City AS Company_City, Contractor.State AS Company_State,');
//      sql.Add('Contractor.Zip AS Company_Zip, Leads_Contacts.Verified_Date, Leads_Contacts.Verified_By, Contractor.StatusDetail,');
//      sql.Add('Leads_Contacts.Linked, Leads_Contacts.LinkID, Leads_Contacts.Linked_Date, Leads_Contacts.Linked_By');
//      sql.Add('FROM Leads_Contacts LEFT OUTER JOIN Contractor ON Leads_Contacts.Company_Name = Contractor.Name ');
//      sql.Add('where (Leads_Contacts.LinkID is null) AND ((Leads_Contacts.Contact_Type = ''Contractor'') OR (Leads_Contacts.Contact_Type = ''Trade Partner'')) AND leads_contacts.Name in (select lc.name from leads_contacts as lc group by lc.name having count(*) > 1)');

    with dmContactMgr.qryDuplicates do begin
      Close;
      sql.Clear;
      sql.Add('SELECT     l.ID, l.Linked, l.LinkID, l.Linked_Date, l.Linked_By, l.Company_Name, l.First_Name, l.Last_Name, l.Title, l.Phone, l.Phone_ext, l.Cell, l.Fax, l.Email, l.Street_Number AS Alt_Street_Number,');
      sql.Add('l.Street_Name AS Alt_Street_Name, l.City AS Alt_City, l.State AS Alt_State, l.Zip AS Alt_Zip, l.Trade, l.Login_Date, l.Login_By,');
      sql.Add('l.Address2 AS Alt_Address2, l.Contact_Type, l.Lead_Number, l.Job_Number, l.CloseDate, l.CloseMemo, l.CloseBy, l.Last_Update_On,');
      sql.Add('l.Last_Update_By, c.Sales_Person, c.AcctStatus, c.Street_Number AS Company_Street_Number, c.Street_Name AS Company_Street_Name,');
      sql.Add('c.Address2 AS Company_Address2, c.City AS Company_City, c.State AS Company_State, c.Zip AS Company_Zip, l.Verified_Date, l.Verified_By,');
      sql.Add('c.StatusDetail');
      sql.Add('FROM Leads_Contacts AS l INNER JOIN (SELECT First_Name, Last_Name FROM Leads_Contacts GROUP BY First_Name, Last_Name');
      sql.Add('HAVING (COUNT(*) > 1)) AS d ON l.First_Name = d.First_Name AND l.Last_Name = d.Last_Name LEFT OUTER JOIN Contractor AS c ON l.Company_Name = c.Name');
      sql.Add('WHERE (l.LinkID IS NULL) AND (l.Contact_Type = ''Contractor'' OR  l.Contact_Type = ''Trade Partner'')');
      Open;
    end;
    SaveGridToRegistry(gvDuplicateContacts);
end;

end.



