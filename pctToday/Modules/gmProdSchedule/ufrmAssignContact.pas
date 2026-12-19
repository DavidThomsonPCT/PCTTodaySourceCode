unit ufrmAssignContact;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, ToolWin, cxGraphics, dxSkinsCore, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, StdCtrls,
  cxClasses, cxCustomData, cxStyles,
  dxSkinscxPCPainter, cxFilter, cxData, cxDataStorage, DB, cxDBData,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGridLevel,
  cxGridCustomView, cxGrid, cxCheckBox, cxLabel, PCTPrint, dxPSGlbl, dxPSUtl,
  dxPSEngn, dxPrnPg, dxBkgnd, dxWrap, dxPrnDev, dxPSCompsProvider,
  dxPSFillPatterns, dxPSEdgePatterns, dxPSCore, dxPScxCommon,
  cxHyperLinkEdit, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxEditorProducers, dxPScxExtEditorProducers, dxPScxDBEditorLnks,
  dxPSTextLnk, dxScrollbarAnnotations, dxPSImgLnk, dxPSPrVwAdv, dxPSPrVwRibbon,
  Vcl.AppEvnts;

type
  TfrmAssignContact = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    pnlContacts: TJvCaptionPanel;
    Label8: TLabel;
    cbContractor: TcxComboBox;
    cbOwner: TcxComboBox;
    Label9: TLabel;
    gvAssigned: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    gvAssignedID: TcxGridDBColumn;
    gvAssignedContact: TcxGridDBColumn;
    cxGrid2: TcxGrid;
    gvAvailable: TcxGridDBTableView;
    cxGridLevel1: TcxGridLevel;
    gvAvailableID: TcxGridDBColumn;
    gvAvailableName: TcxGridDBColumn;
    gvAvailableTitle: TcxGridDBColumn;
    gvAvailableAssign: TcxGridDBColumn;
    gvAssignedTitle: TcxGridDBColumn;
    Label1: TLabel;
    Label2: TLabel;
    btnAllContacts: TToolButton;
    ToolButton3: TToolButton;
    pnlAllContacts: TJvCaptionPanel;
    cxGrid3: TcxGrid;
    gvAllContacts: TcxGridDBTableView;
    gvAllContactsID: TcxGridDBColumn;
    gvAllContactsName: TcxGridDBColumn;
    gvAllContactsTitle: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    ToolBar2: TToolBar;
    btnClosePanel: TToolButton;
    PCTPrint1: TPCTPrint;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxGridReportLink;
    gvAllContactsPhone: TcxGridDBColumn;
    gvAllContactsCell: TcxGridDBColumn;
    gvAllContactsFax: TcxGridDBColumn;
    gvAllContactsEmail: TcxGridDBColumn;
    gvAssignedAssignPD: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure cbContractorEnter(Sender: TObject);
    procedure LoadAssigned;
    procedure LoadAvailable;
    procedure cbOwnerEnter(Sender: TObject);
    procedure gvAvailableEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure cbContractorPropertiesCloseUp(Sender: TObject);
    procedure cbOwnerPropertiesCloseUp(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure btnPostClick(Sender: TObject);
    procedure gvAvailableEditValueChanged(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem);
    procedure btnClosePanelClick(Sender: TObject);
    procedure btnAllContactsClick(Sender: TObject);
    procedure gvAssignedEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure gvAssignedEditValueChanged(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem);
  private
    { Private declarations }
  public
    { Public declarations }
    sContractor, sProject : String;
  end;

var
  frmAssignContact: TfrmAssignContact;

implementation
uses udmProdSchedule, ufrmProdSchedule;

{$R *.dfm}

procedure TfrmAssignContact.btnAllContactsClick(Sender: TObject);
begin
  inherited;

  if sContractor = '' then begin
    MessageDlg('Please pick a Contractor before Viewing Assigned Contacts.', mtError , [mbOK], 0);
    Exit;
  end;


  with dmProdSchedule.qryAllContacts do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Leads_Contacts WHERE Company_Name = '''+sContractor+''' AND CloseDate IS NULL ORDER BY Name ');
    Open;
  end;
  pnlAllContacts.Visible  := True;
  pnlAllContacts.Top      := 0;
  pnlAllContacts.Left     := 0;
  pnlAllContacts.Caption  := 'Assigned Contacts for: '+ sContractor;
  dxComponentPrinter1Link1.ReportTitle.Text := 'Assigned Contacts for: '+ sContractor;
end;

procedure TfrmAssignContact.btnCancelClick(Sender: TObject);
begin
  inherited;
  cbContractor.Clear;
  cbOwner.Clear;
  dmProdSchedule.qryAssigned.Close;
  dmProdSchedule.qryAvailable.Close;
  btnPost.Enabled := False;
  btnCancel.Enabled := False;
end;

procedure TfrmAssignContact.btnClosePanelClick(Sender: TObject);
begin
  inherited;
  dmProdSchedule.qryAllContacts.Close;
  pnlAllContacts.Visible := False;
end;

procedure TfrmAssignContact.btnPostClick(Sender: TObject);
var sContact, sTitle, sID : String;
begin
  inherited;
  Toolbar1.SetFocus;

  if cbOwner.Text = '' then begin
    MessageDlg('Please pick a Project before Assigning Contacts.', mtError , [mbOK], 0);
    Exit;
  end;

  //ASSIGN CONTACT TO PROJECT
  with dmProdSchedule.qrySearch do begin
    Close;
    sql.Clear;
    sql.Add('SELECT * FROM Leads_Contacts WHERE AssignPD = 1');
    Open;
    First;
    while not eof do begin
      sContact  := FieldValues['Name'];
      sTitle    := VarToStr(FieldValues['Title']);
      sID       := FieldValues['ID'];
      with dmProdSchedule.ADOCommand1 do begin
          CommandText := ' INSERT into Leads_Contacts_PD (Company, Project, Contact, Title, ContactID) VALUES ('''+sContractor+''', '''+sProject+''', '''+sContact+''', '''+sTitle+''', '''+sID+''' ) ';
          Execute;
          end;
        Next;
      end;
  //Reset to TRUE
  with dmProdSchedule.ADOCommand1 do begin
    CommandText := 'UPDATE Leads_Contacts SET AssignPD = 0 WHERE AssignPD = 1 ';
    Execute;
    end;
  end;

  //REMOVE ASSIGNED CONTACT FROM PROJECT
    with dmProdSchedule.ADOCommand1 do begin
      CommandText := 'DELETE FROM Leads_Contacts_PD WHERE Remove = 1';
      Execute;
      end;

  dmProdSchedule.qryAvailable.Close;
  dmProdSchedule.qryAvailable.Open;
  dmProdSchedule.qryAssigned.Close;
  dmProdSchedule.qryAssigned.Open;

  btnPost.Enabled := False;
  btnCancel.Enabled := False;

end;

procedure TfrmAssignContact.cbContractorEnter(Sender: TObject);
begin
  inherited;
  cbOwner.Clear;
  cbOwner.Properties.Items.Clear;;
  cbContractor.Clear;
  cbContractor.Properties.Items.Clear;
  dmProdSchedule.qryAssigned.Close;
  dmProdSchedule.qryAvailable.Close;

    with dmProdSchedule.qrySearch do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT DISTINCT(Name) FROM Contractor WHERE Sales_Person like ''PD'' AND ((AcctStatus like ''Customer'') OR (AcctStatus like ''Prospect'')) ORDER BY Name');
      Open;
        while not Eof do begin
          cbContractor.Properties.Items.Add(FieldByName('Name').AsString);
          Next;
         end;
      end;
end;

procedure TfrmAssignContact.cbContractorPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  sContractor := cbContractor.Text;
  cbOwner.SetFocus;
  LoadAvailable;
end;

procedure TfrmAssignContact.cbOwnerEnter(Sender: TObject);
begin
  inherited;
  cbOwner.Clear;
  cbOwner.Properties.Items.Clear;
      with dmProdSchedule.qrySearch do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT DISTINCT(Owner) FROM PCJobData WHERE Contractor = '''+cbContractor.Text+''' ORDER BY Owner');
      Open;
        while not Eof do begin
          cbOwner.Properties.Items.Add(FieldByName('Owner').AsString);
          Next;
         end;
      end;
end;

procedure TfrmAssignContact.cbOwnerPropertiesCloseUp(Sender: TObject);
begin
  inherited;
  sProject := cbOwner.Text;
  LoadAvailable;
  LoadAssigned;
  Toolbar1.SetFocus;
end;

procedure TfrmAssignContact.LoadAssigned;
begin
  Screen.Cursor := crHourglass;

    with dmProdSchedule.qryAssigned do begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Leads_Contacts_PD_View WHERE Project like '''+sProject+''' ');
      Open;
      end;

  Toolbar1.SetFocus;
  Screen.Cursor := crArrow;
end;


procedure TfrmAssignContact.LoadAvailable;
begin
  Screen.Cursor := crHourglass;

    with dmProdSchedule.qryAvailable do begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Leads_Contacts WHERE (Name NOT IN(SELECT Contact FROM Leads_Contacts_PD WHERE (Project like '''+sProject+'''))) ');
      sql.Add(' AND Company_Name like '''+sContractor+''' AND CloseDate IS NULL ');
      Open;
      end;

  Toolbar1.SetFocus;
  Screen.Cursor := crArrow;
end;


procedure TfrmAssignContact.FormCreate(Sender: TObject);
begin
  FormRev := '1.0f';
  inherited;

end;

procedure TfrmAssignContact.FormShow(Sender: TObject);
begin
  inherited;
  Toolbar1.SetFocus;

  pnlAllContacts.Visible := False;

  with dmProdSchedule.qryAssigned do begin
    Close;
//    sql.Clear;
//    sql.Add('SELECT * FROM Leads_Contacts_PD WHERE Project like '''+sProject+'''  ');
//    Open;
  end;

  with dmProdSchedule.qryAvailable do begin
    Close;
//    sql.Clear;
//    sql.Add('SELECT * FROM Leads_Contacts WHERE Company_Name like '''+sContractor+'''  ');
//    Open;
  end;

end;

procedure TfrmAssignContact.gvAssignedEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if (AItem = gvAssignedAssignPD)  then AAllow := True else AAllow := False;
end;

procedure TfrmAssignContact.gvAssignedEditValueChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
begin
  inherited;
  dmProdSchedule.qryAssigned.Next;
end;

procedure TfrmAssignContact.gvAvailableEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  inherited;
  if ((AItem = gvAvailableAssign) AND (cbOwner.Text <> '')) then AAllow := True else AAllow := False;
end;

procedure TfrmAssignContact.gvAvailableEditValueChanged(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem);
begin
  inherited;
  dmProdSchedule.qryAvailable.Next;
end;

end.
