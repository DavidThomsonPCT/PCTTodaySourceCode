unit ufrmJobContactsForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData, cxDataStorage,            
  cxEdit, DB, cxDBData, StdCtrls, cxContainer, cxTextEdit, cxDBEdit,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, ToolWin, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, PCTPrint, cxMaskEdit, cxDropDownEdit, JvLinkLabel,
  dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev,
  dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPSContainerLnk, cxHyperLinkEdit, cxMemo, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts;

type
  TfrmJobContactsForm = class(TPCTSecureForm)
    pnlContacts: TJvCaptionPanel;
    lblRoleBuyer: TLabel;
    lblRoleContractor: TLabel;
    lblRoleDesigner: TLabel;
    lblRoleOwner: TLabel;
    lblRoleJobSuper: TLabel;
    lblRoleOther: TLabel;
    lblName: TLabel;
    lblTitle: TLabel;
    lblOffice: TLabel;
    lblEmail: TLabel;
    lblCell: TLabel;
    Label8: TLabel;
    cxGrid1: TcxGrid;
    gvBuyer: TcxGridDBTableView;
    gvBuyerFirst_Name: TcxGridDBColumn;
    gvBuyerLast_Name: TcxGridDBColumn;
    gvBuyerTitle: TcxGridDBColumn;
    gvBuyerPhone: TcxGridDBColumn;
    gvBuyerCell: TcxGridDBColumn;
    gvBuyerEmail: TcxGridDBColumn;
    cxGrid1Level1: TcxGridLevel;
    cxGrid2: TcxGrid;
    gvOwner: TcxGridDBTableView;
    gvOwnerFirst_Name: TcxGridDBColumn;
    gvOwnerLast_Name: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    gvOwnerEmail: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxGrid3: TcxGrid;
    gvJobSuper: TcxGridDBTableView;
    gvJobSuperFirst_Name: TcxGridDBColumn;
    gvJobSuperLast_Name: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    gvJobSuperEmail: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    cxGrid4: TcxGrid;
    gvDesigner: TcxGridDBTableView;
    gvDesignerFirst_Name: TcxGridDBColumn;
    gvDesignerLast_Name: TcxGridDBColumn;
    cxGridDBColumn16: TcxGridDBColumn;
    cxGridDBColumn17: TcxGridDBColumn;
    cxGridDBColumn18: TcxGridDBColumn;
    gvDesignerEmail: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxGrid5: TcxGrid;
    gvContractor: TcxGridDBTableView;
    gvContractorFirst_Name: TcxGridDBColumn;
    gvContractorLast_Name: TcxGridDBColumn;
    cxGridDBColumn23: TcxGridDBColumn;
    cxGridDBColumn24: TcxGridDBColumn;
    cxGridDBColumn25: TcxGridDBColumn;
    gvContractorEmail: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    cxGrid6: TcxGrid;
    gvOther: TcxGridDBTableView;
    gvOtherFirst_Name: TcxGridDBColumn;
    gvOtherLast_Name: TcxGridDBColumn;
    cxGridDBColumn30: TcxGridDBColumn;
    cxGridDBColumn31: TcxGridDBColumn;
    cxGridDBColumn32: TcxGridDBColumn;
    gvOtherEmail: TcxGridDBColumn;
    cxGridLevel5: TcxGridLevel;
    lblCustomerService: TLabel;
    cxGrid7: TcxGrid;
    gvCustomerService: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    cxGridLevel6: TcxGridLevel;
    cxLookAndFeelController1: TcxLookAndFeelController;
    procedure FormShow(Sender: TObject);
    procedure edJobNumExit(Sender: TObject);
    procedure LoadJobInfo;
    function VarNullToString(varValue: Variant):String;
    procedure cbPartEnter(Sender: TObject);
    procedure cbPartExit(Sender: TObject);
    procedure edJobNumEnter(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure FindContacts;
    procedure lblRoleBuyerMouseMove(Sender: TObject; Shift: TShiftState; X,
      Y: Integer);
    procedure lblRoleBuyerMouseLeave(Sender: TObject);
    procedure lblRoleBuyerClick(Sender: TObject);
    procedure lblRoleOwnerClick(Sender: TObject);
    procedure lblRoleJobSuperClick(Sender: TObject);
    procedure lblRoleDesignerClick(Sender: TObject);
    procedure lblRoleContractorClick(Sender: TObject);
    procedure lblRoleOtherClick(Sender: TObject);
    procedure mitmAboutClick(Sender: TObject);
    procedure gvBuyerEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvContractorEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvDesignerEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvJobSuperEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvOtherEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvOwnerEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure edJobNumKeyDown(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure cbPartKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure pnljobsiteResize(Sender: TObject);
    procedure FormResize(Sender: TObject);
    procedure gvOtherDblClick(Sender: TObject);
    procedure gvBuyerDblClick(Sender: TObject);
    procedure gvOwnerDblClick(Sender: TObject);
    procedure gvJobSuperDblClick(Sender: TObject);
    procedure gvDesignerDblClick(Sender: TObject);
    procedure gvContractorDblClick(Sender: TObject);
    procedure lblCustomerServiceClick(Sender: TObject);
    procedure gvCustomerServiceDblClick(Sender: TObject);
    procedure gvCustomerServiceEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
  public
    { Public declarations }
    sAction, sJobID, sContractor, sJobNum, sPart, sJobName, sStreetNum, sStreetAddress, sSuitePOBox, sJobLocation, sState, sZip  : String;
    sSalesRep, sRoleBuyer, sRoleOwner, sRoleJobSuper, sRoleDesigner, sGrid, sRoleContractor, sRoleOther, sContactID, sCaller : String;
    scStreetNum, scStreetName, scSuitePOBox, scCity, scState, scZip, sRoleCustomerService : String;
  end;

var
  frmJobContactsForm: TfrmJobContactsForm;

implementation
uses ufrmAvailableContacts, ufrmAbout, ufrmJobContactDEF, udmContacts, udmGasBinder;

{$R *.dfm}

procedure TfrmJobContactsForm.FormCreate(Sender: TObject);
begin
  FormRev := '1.0c';
  inherited;
end;

procedure TfrmJobContactsForm.FormResize(Sender: TObject);
begin
  inherited;
  exit;
end;

procedure TfrmJobContactsForm.FormShow(Sender: TObject);
begin
  inherited;

//  sAction := 'SEARCH';
//  edJobNum.SetFocus;
//     sJobID := '362819';

  if sGrid <> 'WORKORDER' then begin
    sCaller := dmGasBinder.GetAppParamValue('sCaller');
    sJobID  := dmGasBinder.GetAppParamValue('sJobID');
    if sCaller <> 'VIEW' then sJobID := '370699';
      with dmcontacts.qryGrid do begin
      Close;
      sql.Clear;
      sql.add('SELECT ctJobID, JobNum, Part, Contractor, ');
      sql.add('Role_Buyer, Role_Owner, Role_JobSuper, Role_Designer, Role_Contractor, Role_CustomerService, Role_Other ');
      sql.add('FROM DataEntryView WHERE ctJobID = ''' + sJobID + '''' );
      Open;
      sContractor         := VarNullToString(dmcontacts.qryGrid.FieldValues['Contractor']);
      sRoleBuyer          := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Buyer']);
      sRoleOwner          := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Owner']);
      sRoleJobSuper       := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_JobSuper']);
      sRoleDesigner       := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Designer']);
      sRoleContractor     := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Contractor']);
      sRoleCustomerService:= VarNullToString(dmcontacts.qryGrid.FieldValues['Role_CustomerService']);
      sRoleOther          := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Other']);
    end;
  end
  else
//  if self.sAction = 'SEARCH' then begin
//    sJobID := '0';
    with dmcontacts.qryGrid do begin
      Close;
      sql.Clear;
      sql.add('SELECT ctJobID, JobNum, Part, Contractor, ');
      sql.add('Role_Buyer, Role_Owner, Role_JobSuper, Role_Designer, Role_Contractor, Role_CustomerService, Role_Other ');
      sql.add('FROM DataEntryView WHERE ctJobID = ''' + sJobID + '''' );
      Open;
      sContractor         := VarNullToString(dmcontacts.qryGrid.FieldValues['Contractor']);
      sRoleBuyer          := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Buyer']);
      sRoleOwner          := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Owner']);
      sRoleJobSuper       := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_JobSuper']);
      sRoleDesigner       := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Designer']);
      sRoleContractor     := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Contractor']);
      sRoleCustomerService:= VarNullToString(dmcontacts.qryGrid.FieldValues['Role_CustomerService']);
      sRoleOther          := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Other']);
      end;
end;

procedure TfrmJobContactsForm.gvBuyerDblClick(Sender: TObject);
var
  iRecordID :Integer;
  frmJobContactDEF : TfrmJobContactDEF;
begin
  inherited;
  try
    frmJobContactDEF := TfrmJobContactDEF.Create(Self);
    frmJobContactDEF.ContactID := dmcontacts.qrybuyer.FieldByName('ID').AsInteger;
    frmJobContactDEF.ShowModal;
  finally
    frmJobContactDEF.Release;
    FindContacts;
  end;
end;

procedure TfrmJobContactsForm.gvBuyerEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = gvBuyerEmail then
    AAllow := True;
end;

procedure TfrmJobContactsForm.gvContractorDblClick(Sender: TObject);
var
  iRecordID :Integer;
  frmJobContactDEF : TfrmJobContactDEF;
begin
  inherited;
  try
    frmJobContactDEF := TfrmJobContactDEF.Create(Self);
    frmJobContactDEF.ContactID := dmcontacts.qrycontractor.FieldByName('ID').AsInteger;
    frmJobContactDEF.ShowModal;
  finally
    frmJobContactDEF.Release;
    FindContacts;
  end;
end;

procedure TfrmJobContactsForm.gvContractorEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = gvContractorEmail then
    AAllow := True;
end;

procedure TfrmJobContactsForm.gvCustomerServiceDblClick(Sender: TObject);
var
  iRecordID :Integer;
  frmJobContactDEF : TfrmJobContactDEF;
begin
  inherited;
  try
    frmJobContactDEF := TfrmJobContactDEF.Create(Self);
    frmJobContactDEF.ContactID := dmcontacts.qrycustomerservice.FieldByName('ID').AsInteger;
    frmJobContactDEF.ShowModal;
  finally
    frmJobContactDEF.Release;
    FindContacts;
  end;
end;

procedure TfrmJobContactsForm.gvCustomerServiceEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = cxGridDBColumn12 then
    AAllow := True;
end;

procedure TfrmJobContactsForm.gvDesignerDblClick(Sender: TObject);
var
  iRecordID :Integer;
  frmJobContactDEF : TfrmJobContactDEF;
begin
  inherited;
  try
    frmJobContactDEF := TfrmJobContactDEF.Create(Self);
    frmJobContactDEF.ContactID := dmcontacts.qrydesigner.FieldByName('ID').AsInteger;
    frmJobContactDEF.ShowModal;
  finally
    frmJobContactDEF.Release;
    FindContacts;
  end;
end;

procedure TfrmJobContactsForm.gvDesignerEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = gvDesignerEmail then
    AAllow := True;
end;

procedure TfrmJobContactsForm.gvJobSuperDblClick(Sender: TObject);
var
  iRecordID :Integer;
  frmJobContactDEF : TfrmJobContactDEF;
begin
  inherited;
  try
    frmJobContactDEF := TfrmJobContactDEF.Create(Self);
    frmJobContactDEF.ContactID := dmcontacts.qryjobsuper.FieldByName('ID').AsInteger;
    frmJobContactDEF.ShowModal;
  finally
    frmJobContactDEF.Release;
    FindContacts;
  end;
end;

procedure TfrmJobContactsForm.gvJobSuperEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = gvJobSuperEmail then
    AAllow := True;
end;

procedure TfrmJobContactsForm.gvOtherDblClick(Sender: TObject);
var
  iRecordID :Integer;
  frmJobContactDEF : TfrmJobContactDEF;
begin
  inherited;
  try
    frmJobContactDEF := TfrmJobContactDEF.Create(Self);
    frmJobContactDEF.ContactID := dmcontacts.qryother.FieldByName('ID').AsInteger;
    frmJobContactDEF.ShowModal;
  finally
    frmJobContactDEF.Release;
    FindContacts;
  end;
end;

procedure TfrmJobContactsForm.gvOtherEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = gvOtherEmail then
    AAllow := True;
end;

procedure TfrmJobContactsForm.gvOwnerDblClick(Sender: TObject);
var
  iRecordID :Integer;
  frmJobContactDEF : TfrmJobContactDEF;
begin
  inherited;
  try
    frmJobContactDEF := TfrmJobContactDEF.Create(Self);
    frmJobContactDEF.ContactID := dmcontacts.qryowner.FieldByName('ID').AsInteger;
    frmJobContactDEF.ShowModal;
  finally
    frmJobContactDEF.Release;
    FindContacts;
  end;
end;

procedure TfrmJobContactsForm.gvOwnerEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = gvOwnerEmail then
    AAllow := True;
end;

procedure TfrmJobContactsForm.lblCustomerServiceClick(Sender: TObject);
var iRecordID : Integer;
begin
  inherited;

    if frmAvailableContacts = nil then
      Application.CreateForm(TfrmAvailableContacts, frmAvailableContacts);

    with frmAvailableContacts do begin
      sJobID      := dmcontacts.qryGrid.FieldValues['ctJobID'];
      sContractor := dmcontacts.qryGrid.FieldValues['Contractor'];
      sAction     := 'CHANGE';
      sCaller     := 'CUSTOMERSERVICE';
      frmAvailableContacts.ShowModal;
    end;
    FreeAndNil(frmAvailableContacts);
    FindContacts;
end;

procedure TfrmJobContactsForm.lblRoleBuyerClick(Sender: TObject);
var iRecordID : Integer;
begin
  inherited;

    if frmAvailableContacts = nil then
      Application.CreateForm(TfrmAvailableContacts, frmAvailableContacts);

    with frmAvailableContacts do begin
      sJobID      := dmcontacts.qryGrid.FieldValues['ctJobID'];
      sContractor := dmcontacts.qryGrid.FieldValues['Contractor'];
      sAction     := 'CHANGE';
      sCaller     := 'BUYER';
      frmAvailableContacts.ShowModal;
    end;
    FreeAndNil(frmAvailableContacts);
    FindContacts;
end;

procedure TfrmJobContactsForm.lblRoleBuyerMouseLeave(Sender: TObject);
begin
  inherited;
  Screen.Cursor := crDefault;
end;

procedure TfrmJobContactsForm.lblRoleBuyerMouseMove(Sender: TObject;
  Shift: TShiftState; X, Y: Integer);
begin
  inherited;
  Screen.Cursor := crHandPoint;
end;

procedure TfrmJobContactsForm.lblRoleContractorClick(Sender: TObject);
var iRecordID : Integer;
begin
  inherited;

    if frmAvailableContacts = nil then
      Application.CreateForm(TfrmAvailableContacts, frmAvailableContacts);

    with frmAvailableContacts do begin
      sJobID      := dmcontacts.qryGrid.FieldValues['ctJobID'];
      sContractor := dmcontacts.qryGrid.FieldValues['Contractor'];
      sAction     := 'CHANGE';
      sCaller     := 'CONTRACTOR';
      frmAvailableContacts.ShowModal;
    end;
    FreeAndNil(frmAvailableContacts);
    FindContacts;
end;

procedure TfrmJobContactsForm.lblRoleDesignerClick(Sender: TObject);
var iRecordID : Integer;
begin
  inherited;

    if frmAvailableContacts = nil then
      Application.CreateForm(TfrmAvailableContacts, frmAvailableContacts);

    with frmAvailableContacts do begin
      sJobID      := dmcontacts.qryGrid.FieldValues['ctJobID'];
      sContractor := dmcontacts.qryGrid.FieldValues['Contractor'];
      sAction     := 'CHANGE';
      sCaller     := 'DESIGNER';
      frmAvailableContacts.ShowModal;
    end;
    FreeAndNil(frmAvailableContacts);
    FindContacts;
end;

procedure TfrmJobContactsForm.lblRoleJobSuperClick(Sender: TObject);
var iRecordID : Integer;
begin
  inherited;

    if frmAvailableContacts = nil then
      Application.CreateForm(TfrmAvailableContacts, frmAvailableContacts);

    with frmAvailableContacts do begin
      sJobID      := dmcontacts.qryGrid.FieldValues['ctJobID'];
      sContractor := dmcontacts.qryGrid.FieldValues['Contractor'];
      sAction     := 'CHANGE';
      sCaller     := 'JOBSUPER';
      frmAvailableContacts.ShowModal;
    end;
    FreeAndNil(frmAvailableContacts);
    FindContacts;
end;

procedure TfrmJobContactsForm.lblRoleOtherClick(Sender: TObject);
var iRecordID : Integer;
begin
  inherited;

    if frmAvailableContacts = nil then
      Application.CreateForm(TfrmAvailableContacts, frmAvailableContacts);

    with frmAvailableContacts do begin
      sJobID      := dmcontacts.qryGrid.FieldValues['ctJobID'];
      sContractor := dmcontacts.qryGrid.FieldValues['Contractor'];
      sAction     := 'CHANGE';
      sCaller     := 'OTHER';
      frmAvailableContacts.ShowModal;
    end;
    FreeAndNil(frmAvailableContacts);
    FindContacts;
end;

procedure TfrmJobContactsForm.lblRoleOwnerClick(Sender: TObject);
var iRecordID : Integer;
begin
  inherited;

    if frmAvailableContacts = nil then
      Application.CreateForm(TfrmAvailableContacts, frmAvailableContacts);

    with frmAvailableContacts do begin
      sJobID      := dmcontacts.qryGrid.FieldValues['ctJobID'];
      sContractor := dmcontacts.qryGrid.FieldValues['Contractor'];
      sAction     := 'CHANGE';
      sCaller     := 'OWNER';
      frmAvailableContacts.ShowModal;
    end;
    FreeAndNil(frmAvailableContacts);
    FindContacts;
end;

procedure TfrmJobContactsForm.FindContacts;
begin

    with dmcontacts.qryGrid do begin
      Close;
      sql.Clear;
      sql.add('SELECT *');
      sql.add('FROM DataEntryView WHERE ctJobID = ''' + sJobID + '''' );
      Open;
    end;

    sRoleBuyer          := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Buyer']);
    sRoleOwner          := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Owner']);
    sRoleJobSuper       := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_JobSuper']);
    sRoleDesigner       := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Designer']);
    sRoleContractor     := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Contractor']);
    sRoleCustomerService:= VarNullToString(dmcontacts.qryGrid.FieldValues['Role_CustomerService']);
    sRoleOther          := VarNullToString(dmcontacts.qryGrid.FieldValues['Role_Other']);

    with dmcontacts.qryBuyer do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE ID = ''' + sRoleBuyer + '''' );
      Open;
    end;

    with dmcontacts.qryOwner do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE ID = ''' + sRoleOwner + '''' );
      Open;
    end;

     with dmcontacts.qryJobSuper do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE ID = ''' + sRoleJobSuper + '''' );
      Open;
    end;

    with dmcontacts.qryDesigner do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE ID = ''' + sRoleDesigner + '''' );
      Open;
    end;

    with dmcontacts.qryContractor do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE ID = ''' + sRoleContractor + '''' );
      Open;
    end;

    with dmcontacts.qryCustomerService do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE ID = ''' + sRoleCustomerService + '''' );
      Open;
    end;

    with dmcontacts.qryOther do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE ID = ''' + sRoleOther + '''' );
      Open;
    end;
end;


procedure TfrmJobContactsForm.cbPartEnter(Sender: TObject);
begin
  inherited;
//  if edJobNum.Text = '' then
//    exit;
//
//  //Lookup and populate Part drop down.
//  with cbPart do begin
//    Properties.Items.Clear;
//    Clear;
//  end;    // with

//  // get all jobs w/this part.
//  with dmcontacts.qrySearch do begin
//    Close;
//    SQL.Clear;
//    SQL.Add('SELECT Part FROM PCJobData WHERE JobNum = ''' + edJobNum.Text +
//            ''' AND Part <> '''' AND Part IS NOT NULL ORDER BY Part');
//    Open;
//    First;
//    while not Eof do begin
//      cbPart.Properties.Items.Add(Fields[0].AsString);
//      Next;
//    end;    // while
//  end;
end;

procedure TfrmJobContactsForm.cbPartExit(Sender: TObject);
begin
  inherited;
  LoadJobInfo;
end;

procedure TfrmJobContactsForm.cbPartKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
    SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);
end;

procedure TfrmJobContactsForm.edJobNumEnter(Sender: TObject);
begin
  inherited;
//  edJobNum.Clear;
//  cbPart.Clear;
  with dmContacts do begin
    qryGrid.Close;
    qryCon.Close;
    qryBuyer.Close;
    qryOwner.Close;
    qryJobSuper.Close;
    qryDesigner.Close;
    qryContractor.Close;
    qryOther.Close;
  end;
end;

procedure TfrmJobContactsForm.edJobNumExit(Sender: TObject);
begin
  inherited;
  LoadJobInfo;
//  edJobnum.Enabled  := False;
//  cbPart.Clear;
//  cbPart.SetFocus
end;

procedure TfrmJobContactsForm.edJobNumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  inherited;
  if Key = VK_RETURN then
    SendMessage(Self.Handle,WM_NEXTDLGCTL,0,0);
end;

// load Job info
procedure TfrmJobContactsForm.LoadJobInfo;
var sSQL, sSQL2 : string;
begin

  ////validate jobnumber
//  if edJobNum.Text = '' then exit;
//
//  with dmcontacts.qrygrid do begin
//    sql.clear;
//    sSQL := 'select ctJobID, JobNum, Part, Contractor, Job_Name, streetadress, jobsitecomments, ';
//    sSQL := sSQL + 'streetnum, job_location, suitepobox, state, zip, sales_initial ';
//    sSQL := sSQL +  'from DataEntryView where jobnum =''' + edJobNum.Text + '''' ;
//    if cbPart.Text <> '' then
//      sSQL := sSQL +  ' AND part = ''' + cbPart.Text +'''';
//    sql.Add(sSQL);
//    Open;
//
//    sContractor := VarNullToString(FieldValues['Contractor']);
//
//    if RecordCount > 0 then begin
//      sJobID            := FieldValues['ctjobid'];
//      sJobnum           := edJobNum.Text;
//      sPart             := cbPart.Text;
//      sContractor       := VarNullToString(FieldValues['Contractor']);
//      sJobName          := VarNullToString(FieldValues['job_name']);
//      sJobLocation      := VarNullToString(FieldValues['job_location']);
//      sStreetNum        := VarNullToString(FieldValues['streetnum']);
//      sStreetAddress    := VarNullToString(FieldValues['streetadress']);
//      sSuitePOBox       := VarNullToString(FieldValues['suitepobox']);
//      sState            := VarNullToString(FieldValues['state']);
//      sZip              := VarNullToString(FieldValues['zip']);
//      sSalesRep         := VarNullToString(FieldValues['sales_initial']);
//      Close;
//
//      edJobnum.Text       := sJobnum;
//      cbPart.Text         := sPart;
//      edContractor.Text   := sContractor;
//      edJobName.Text      := sJobName;
//      edjsCity.Text         := sJobLocation;
//      edjsStreetNum.Text    := sStreetNum;
//      edjsStreetName.text   := sStreetAddress;
//      edjsSuitePOBox.Text   := sSuitePOBox;
//      edjsState.Text        := sState;
//      edjsZip.Text          := sZip;
//      edSalesRep.Text       := sSalesRep;
//
//      with dmcontacts.qrycon do begin
//        sql.clear;
//        sSQL2 := 'select name, street_number, street_name, address2, city, state, zip, owner, phone ';
//        sSQL2 := sSQL2 +  'from Contractor where name =''' + sContractor + '''' ;
//        sql.Add(sSQL2);
//        Open;
//      end;
//    FindContacts;
//    end
//    else begin
//    MessageDlg('Job number not found.'+#13+#10+'    Please try again.', mtError, [mbOK], 0);
//    edJobNum.Clear;
//    dmcontacts.qrycon.Close;
//    dmcontacts.qryGrid.Close;
//    end;
//end;
end;

function TfrmJobContactsForm.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;
end;

procedure TfrmJobContactsForm.mitmAboutClick(Sender: TObject);
begin
  inherited;
  with frmAbout do begin
    //set description & pic.
    memAppDescription.Lines.Clear;
    memAppDescription.Lines.Add('A form to view all contacts for a job ' +
                                'and the roles that they play.');
    try
      ShowModal;
    finally
      FreeAndNil(frmAbout);
    end;
  end;
end;

procedure TfrmJobContactsForm.pnljobsiteResize(Sender: TObject);
begin
  inherited;
  exit;
end;

end.
