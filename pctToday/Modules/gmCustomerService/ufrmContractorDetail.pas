unit ufrmContractorDetail;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, cxGridLevel, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxClasses, cxControls,
  cxGridCustomView, cxGrid, cxLabel, cxMemo, cxDBEdit, cxCurrencyEdit,
  StdCtrls, Mask, DBCtrls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, ComCtrls, ToolWin, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, JvExControls, JvGradient, ufrmWorkOrder,
  cxGraphics, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, DB,
  cxDBData, cxCalendar, cxCheckBox, dxSkinsCore, dxSkinscxPCPainter, ExtCtrls,
  cxHyperLinkEdit, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations, Vcl.AppEvnts;

type
  TfrmContractorDetail = class(TPCTSecureForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnContractorHistory: TToolButton;
    gbContractorData: TGroupBox;
    lblCompanyName: TLabel;
    lblOwner: TLabel;
    lblStreet_Name: TLabel;
    lblAddress2: TLabel;
    lblCity: TLabel;
    lblZip: TLabel;
    lblStatus: TLabel;
    lblAssignedSalesPerson: TLabel;
    lblBillingTerms: TLabel;
    lblStreetNumber: TLabel;
    lblLoggedInBy: TLabel;
    lblLogInDate: TLabel;
    edtOwner: TDBEdit;
    edtStreet_Name: TDBEdit;
    edtAddress2: TDBEdit;
    edtZip: TDBEdit;
    cbCity: TcxDBComboBox;
    cbStatus: TcxDBComboBox;
    cbAssignedSalesPerson: TcxDBComboBox;
    cbBillingTerms: TcxDBComboBox;
    edLogInDate: TDBEdit;
    edLoggedInBy: TDBEdit;
    edtStreetNumber: TcxDBMaskEdit;
    gbGeneralComments: TGroupBox;
    memoComments: TcxDBMemo;
    gbContacts: TGroupBox;
    grdContacts: TcxGrid;
    grdContactsDBTableView1: TcxGridDBTableView;
    grdContactsDBTableView1Name: TcxGridDBColumn;
    grdContactsDBTableView1Title: TcxGridDBColumn;
    grdContactsDBTableView1Phone: TcxGridDBColumn;
    grdContactsDBTableView1Cell: TcxGridDBColumn;
    grdContactsDBTableView1Fax: TcxGridDBColumn;
    grdContactsDBTableView1Email: TcxGridDBColumn;
    grdContactsDBTableView1ID: TcxGridDBColumn;
    grdContactsDBTableView2: TcxGridDBTableView;
    grdContactsLevel1: TcxGridLevel;
    gbFollowup: TGroupBox;
    grdFollowUp: TcxGrid;
    grdFollowUpDBTableView1: TcxGridDBTableView;
    grdFollowUpDBTableView1EntryDate: TcxGridDBColumn;
    grdFollowUpDBTableView1UserName: TcxGridDBColumn;
    grdFollowUpDBTableView1Contact: TcxGridDBColumn;
    grdFollowUpDBTableView1Comments: TcxGridDBColumn;
    grdFollowUpDBTableView1NextFollowUp: TcxGridDBColumn;
    grdFollowUpLevel1: TcxGridLevel;
    StyCtrlEditBoxes: TcxEditStyleController;
    edCompanyName: TcxDBTextEdit;
    ToolButton2: TToolButton;
    procedure FormCreate(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnContractorHistoryClick(Sender: TObject);
    procedure grdFollowUpDBTableView1CustomDrawColumnHeader(
      Sender: TcxGridTableView; ACanvas: TcxCanvas;
      AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
    procedure grdContactsDBTableView1Editing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sContractor : String;
  end;

var
  frmContractorDetail: TfrmContractorDetail;

implementation

uses
  uHandleQuotes, ufrmContractorHistory, udmWorkorder;

{$R *.dfm}

procedure TfrmContractorDetail.FormCreate(Sender: TObject);
begin
  FormRev:= '1.1b';
  inherited;
end;

procedure TfrmContractorDetail.FormShow(Sender: TObject);
begin
  inherited;

  Toolbar1.SetFocus;

    with dmWorkorder.qryContractor do begin
      Close;
      sql.Clear;
      sql.Add('SELECT * FROM Contractor WHERE Name = ''' + sContractor + '''');
      Open;
    end;    // with
    with dmWorkOrder.tblLeads_Contacts do begin
      Close;
      Filter:= 'Company_Name = ''' + HandleQuotes(sContractor) + ''' AND Contact_Type = ''Contractor''';
      Filtered:= True;
      Open;
    end;    // with
    with dmWorkOrder.tblLeads_FollowUp do begin
      Close;
      Filter:= 'Contractor = ''' + HandleQuotes(sContractor) + '''';
      Filtered:= True;
      Open;
    end;    // with
  Caption:= Caption + ' - ' + sContractor;
end;

procedure TfrmContractorDetail.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  inherited;
  with dmWorkOrder do begin
    {with tblContractor do begin
      Close;
      Filtered:= False;
      Filter:= '';
    end;    // with }
    with tblLeads_Contacts do begin
      Close;
      Filtered:= False;
      Filter:= '';
    end;    // with
    with tblLeads_FollowUp do begin
      Close;
      Filtered:= False;
      Filter:= '';
    end;    // with
  end;    // with
end;

  // show contractor history
procedure TfrmContractorDetail.btnContractorHistoryClick(Sender: TObject);
var sContractor : String;
begin
  inherited;
  try
    Screen.Cursor:= crSQLWait;
    if frmContractorHistory = nil then
      Application.CreateForm(TfrmContractorHistory, frmContractorHistory);

   sContractor := edCompanyName.Text;

    with dmWorkOrder.qryPCJobData do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM DataEntryView WHERE Contractor = '''+ sContractor + '''');
      Open;
      frmContractorHistory.ShowModal;
      Close;
    end;
  finally
  	// free resources
    FreeAndNil(frmContractorHistory);
    Screen.Cursor:= crArrow;
  end;  // try/finally
end;

procedure TfrmContractorDetail.grdContactsDBTableView1Editing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  inherited;
  AAllow := False;
  if AItem = grdContactsDBTableView1Email then AAllow := True;
end;

procedure TfrmContractorDetail.grdFollowUpDBTableView1CustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  inherited;
  if AViewInfo.Column.Filtered then
    ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

end.

