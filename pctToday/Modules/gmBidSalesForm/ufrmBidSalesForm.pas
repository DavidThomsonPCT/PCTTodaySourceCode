unit ufrmBidSalesForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore, cxGraphics,
  cxStyles, dxSkinscxPCPainter, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxEdit, DB, cxDBData, cxTextEdit, cxHyperLinkEdit, cxCalendar, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxLabel, cxCurrencyEdit, cxDBEdit,
  cxGridLevel, cxGridCustomTableView, cxGridTableView, cxGridDBTableView,
  cxClasses, cxControls, cxGridCustomView, cxGrid, cxDropDownEdit, cxMaskEdit,
  cxMemo, cxContainer, StdCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  PCTPrint, ToolWin, dxPSGlbl, dxPSUtl, dxPSEngn, dxPrnPg, dxBkgnd, dxWrap,
  dxPrnDev, dxPSCompsProvider, dxPSFillPatterns, dxPSEdgePatterns, dxPSCore,
  dxPSContainerLnk, PCTPageSetup, PCTPrintPreview, cxLookAndFeels,
  cxLookAndFeelPainters, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  dxPSPDFExportCore, dxPSPDFExport, cxDrawTextUtils, dxPSPrVwStd,
  dxPScxPageControlProducer, dxPScxGridLnk, dxPScxGridLayoutViewLnk,
  dxPScxDBEditorLnks, dxPSTextLnk, dxPScxEditorProducers,
  dxPScxExtEditorProducers, dxPSPrVwAdv, dxPSPrVwRibbon, Vcl.AppEvnts;

type
  TfrmBidSalesForm = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    PCTPrint1: TPCTPrint;
    ToolButton2: TToolButton;
    pnljobinfo: TJvCaptionPanel;
    gbjobsiteinfo: TGroupBox;
    lblcity: TLabel;
    lblstate: TLabel;
    lblzip: TLabel;
    lblsuitepobox: TLabel;
    lblstreetname: TLabel;
    lblstreetnum: TLabel;
    lbljobname: TLabel;
    lblSiteComments: TLabel;
    edjsstreetnum: TcxDBTextEdit;
    edjscity: TcxDBTextEdit;
    edjsstate: TcxDBTextEdit;
    edjszip: TcxDBTextEdit;
    edjssuitepobox: TcxDBTextEdit;
    edjsstreetname: TcxDBTextEdit;
    edjobname: TcxDBTextEdit;
    memSiteComments: TcxDBMemo;
    gbJobInfo: TGroupBox;
    lbljobnum: TLabel;
    lblpart: TLabel;
    lblTeam: TLabel;
    lblJobOwner: TLabel;
    lblBuyer: TLabel;
    lblSiteReady: TLabel;
    lblCommittedDel: TLabel;
    lblSalesRep: TLabel;
    lblUnits: TLabel;
    lblMarket: TLabel;
    lblcontractor: TLabel;
    edTeam: TcxDBTextEdit;
    edJobOwner: TcxDBTextEdit;
    edBuyer: TcxDBTextEdit;
    edSiteReady: TcxDBDateEdit;
    edCommittedDel: TcxDBDateEdit;
    edSalesRep: TcxDBTextEdit;
    edUnits: TcxDBTextEdit;
    cbMarkets: TcxDBComboBox;
    edcontractor: TcxDBTextEdit;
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
    Label4: TLabel;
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
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    gvOwnerEmail: TcxGridDBColumn;
    cxGridLevel1: TcxGridLevel;
    cxGrid3: TcxGrid;
    gvJobSuper: TcxGridDBTableView;
    gvJobSuperFirst_Name: TcxGridDBColumn;
    gvJobSuperLast_Name: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    gvJobSuperEmail: TcxGridDBColumn;
    cxGridLevel2: TcxGridLevel;
    cxGrid4: TcxGrid;
    gvDesigner: TcxGridDBTableView;
    gvDesignerFirst_Name: TcxGridDBColumn;
    gvDesignerLast_Name: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    gvDesignerEmail: TcxGridDBColumn;
    cxGridLevel3: TcxGridLevel;
    cxGrid5: TcxGrid;
    gvContractor: TcxGridDBTableView;
    gvContractorFirst_Name: TcxGridDBColumn;
    gvContractorLast_Name: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    gvContractorEmail: TcxGridDBColumn;
    cxGridLevel4: TcxGridLevel;
    cxGrid6: TcxGrid;
    gvOther: TcxGridDBTableView;
    gvOtherFirst_Name: TcxGridDBColumn;
    gvOtherLast_Name: TcxGridDBColumn;
    cxGridDBColumn13: TcxGridDBColumn;
    cxGridDBColumn14: TcxGridDBColumn;
    cxGridDBColumn15: TcxGridDBColumn;
    gvOtherEmail: TcxGridDBColumn;
    cxGridLevel5: TcxGridLevel;
    pnlBidInfo: TJvCaptionPanel;
    gbBid: TGroupBox;
    lblBidDate: TLabel;
    lblBidAmount: TLabel;
    lblBidLF: TLabel;
    lblBidType: TLabel;
    lblBidComments: TLabel;
    Label5: TLabel;
    edBidDate: TcxDBDateEdit;
    edBidLF: TcxDBTextEdit;
    edBidAmount: TcxDBCurrencyEdit;
    memoComments: TcxDBMemo;
    cbJobStatus: TcxDBComboBox;
    cbbidlogtype: TcxDBComboBox;
    gbCloseBid: TGroupBox;
    lblBidResult: TLabel;
    lblResultDate: TLabel;
    lblAwardReason: TLabel;
    lblAwardedTo: TLabel;
    cbBidResult: TcxDBComboBox;
    edResultDate: TcxDBDateEdit;
    cbAwardedTo: TcxDBComboBox;
    memoAwardReason: TcxDBMemo;
    lblCloseDetail: TcxLabel;
    cbBidCloseDetail: TcxDBLookupComboBox;
    GroupBox1: TGroupBox;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    edSalesDate: TcxDBDateEdit;
    edSalesLF: TcxDBTextEdit;
    edSalesAmount: TcxDBCurrencyEdit;
    pnlBidFollowUp: TJvCaptionPanel;
    grdFollowUp: TcxGrid;
    tvFollowUp: TcxGridDBTableView;
    tvFollowUpLogin_Date: TcxGridDBColumn;
    tvFollowUpUser_Name: TcxGridDBColumn;
    tvFollowUpContact: TcxGridDBColumn;
    tvFollowUpComments: TcxGridDBColumn;
    tvFollowUpFollowUp_Date: TcxGridDBColumn;
    lvFollowUp: TcxGridLevel;
    PCTPrintPreview1: TPCTPrintPreview;
    PCTPageSetup1: TPCTPageSetup;
    dxComponentPrinter1: TdxComponentPrinter;
    dxComponentPrinter1Link1: TdxCustomContainerReportLink;
    cxDBTextEdit1: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    function VarNullToString(varValue: Variant):String;
  private
    { Private declarations }
  public
    { Public declarations }
    sAction, sJobID, sContractor, sJobNum, sPart, sJobNumFull, sJobName, sStreetNum,
    sStreetAddress, sSuitePOBox, sJobLocation, sState, sZip,
    sSalesRep, sRoleBuyer, sRoleOwner, sRoleJobSuper, sRoleDesigner, sRoleContractor,
    sRoleOther, sContactID, sCaller : String;
  end;

var
  frmBidSalesForm: TfrmBidSalesForm;

implementation
uses udmBidSalesForm, udmGasBinder;

{$R *.dfm}

procedure TfrmBidSalesForm.FormCreate(Sender: TObject);
begin
  Formrev := '1.0a';
  inherited;

end;

procedure TfrmBidSalesForm.FormShow(Sender: TObject);
begin
  inherited;
//     sJobID :=  '356692';
//    sJobID := '0';

    sCaller := dmGasBinder.GetAppParamValue('sCaller');
    sJobID  := dmGasBinder.GetAppParamValue('sJobID');

    if sCaller <> 'VIEW' then sJobID := '0';


      with dmBidSalesForm.qryGrid do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM DataEntryView WHERE ctJobID = ''' + sJobID + '''' );
      Open;
    sContractor := VarNullToString(FieldValues['Contractor']);
    sJobID      := VarNullToString(FieldValues['ctJobID']);
    sJobNum     := VarNullToString(FieldValues['JobNum']);
    sPart       := VarNullToString(FieldValues['Part']);
    end;

    if sPart <> '' then
      sJobNumFull := sJobNum + '-' + sPart
    else
      sJobNumFull:= sJobNum;

    with dmBidSalesForm.qryFollowUP do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM ChangeLog WHERE (Fielda = ''FollowUp'' OR FieldA =' +
            '''PMFollowUp'') AND JobID = ''' + sJobNumFull + '''');
      Open;
    end;    // with

    with dmBidSalesForm.qryCon do begin
      sql.clear;
      sql.add('select * ');
      sql.add('from ContractorView where name =''' + sContractor + '''' );
      Open;
    end;

    sRoleBuyer      := VarNullToString(dmBidSalesForm.qryGrid.FieldValues['Role_Buyer']);
    sRoleOwner      := VarNullToString(dmBidSalesForm.qryGrid.FieldValues['Role_Owner']);
    sRoleJobSuper   := VarNullToString(dmBidSalesForm.qryGrid.FieldValues['Role_JobSuper']);
    sRoleDesigner   := VarNullToString(dmBidSalesForm.qryGrid.FieldValues['Role_Designer']);
    sRoleContractor := VarNullToString(dmBidSalesForm.qryGrid.FieldValues['Role_Contractor']);
    sRoleOther      := VarNullToString(dmBidSalesForm.qryGrid.FieldValues['Role_Other']);

//    with dmBidSalesForm.qryJobInfo do begin
//      Close;
//      sql.Clear;
//      sql.add('SELECT *');
//      sql.add('FROM DataEntryView WHERE ctJobID = ''' + sJobID + '''' );
//       Open;
//    end;

    with dmBidSalesForm.qryBuyer do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE ID = ''' + sRoleBuyer + '''' );
      Open;
    end;

    with dmBidSalesForm.qryOwner do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE ID = ''' + sRoleOwner + '''' );
      Open;
    end;

     with dmBidSalesForm.qryJobSuper do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE ID = ''' + sRoleJobSuper + '''' );
      Open;
    end;

    with dmBidSalesForm.qryDesigner do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE ID = ''' + sRoleDesigner + '''' );
      Open;
    end;

    with dmBidSalesForm.qryContractor do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE ID = ''' + sRoleContractor + '''' );
      Open;
    end;

    with dmBidSalesForm.qryOther do begin
      Close;
      sql.Clear;
      sql.add('SELECT * ');
      sql.add('FROM Leads_Contacts WHERE ID = ''' + sRoleOther + '''' );
      Open;
    end;
end;

function TfrmBidSalesForm.VarNullToString(varValue: Variant):String;
begin
  if VarIsNull(varValue) then
    Result := ''
  else
    Result := varValue;

  end;


end.
