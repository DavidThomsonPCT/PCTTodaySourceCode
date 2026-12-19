unit ufrmVendorContactList;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls, cxTextEdit,
  cxDBEdit, Data.DB, Data.Win.ADODB, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage,
  cxNavigator, dxDateRanges, dxScrollbarAnnotations, cxDBData, cxCurrencyEdit,
  cxCalendar, cxCheckBox, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid;

type
  TfrmVendorContactList = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    qryVendorInfo: TADODataSet;
    dsVendorInfo: TDataSource;
    Label1: TLabel;
    edtCompanyName: TcxDBTextEdit;
    Label2: TLabel;
    edtStreetNumber: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    Label4: TLabel;
    edtSuitePOBox: TcxDBTextEdit;
    Label5: TLabel;
    edtCity: TcxDBTextEdit;
    Label6: TLabel;
    edtState: TcxDBTextEdit;
    Label7: TLabel;
    edtZipCode: TcxDBTextEdit;
    btnNewContact: TButton;
    qryContactList: TADODataSet;
    dsContactList: TDataSource;
    tvContactList: TcxGridDBTableView;
    lvContactList: TcxGridLevel;
    grdContactList: TcxGrid;
    tvContactListID: TcxGridDBColumn;
    tvContactListFirst_Name: TcxGridDBColumn;
    tvContactListLast_Name: TcxGridDBColumn;
    tvContactListTitle: TcxGridDBColumn;
    tvContactListPhone: TcxGridDBColumn;
    tvContactListPhone_ext: TcxGridDBColumn;
    tvContactListCell: TcxGridDBColumn;
    tvContactListEmail: TcxGridDBColumn;
    tvContactListCloseDate: TcxGridDBColumn;
    tvContactListCloseMemo: TcxGridDBColumn;
    tvContactListCloseBy: TcxGridDBColumn;
    tvContactListVendorID: TcxGridDBColumn;
    tvContactListBillingContact: TcxGridDBColumn;
    tvContactListName: TcxGridDBColumn;
    tvContactListLinkID: TcxGridDBColumn;
    procedure FormShow(Sender: TObject);
    procedure tvContactListEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvContactListDblClick(Sender: TObject);
    procedure btnNewContactClick(Sender: TObject);
  private
    FVendorID: integer;
    FUserID: String;
    { Private declarations }
  public
    { Public declarations }
    property VendorID: integer read FVendorID write FVendorID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmVendorContactList: TfrmVendorContactList;

implementation

{$R *.dfm}

uses udmVendor, ufrmVendorContactDEF;

procedure TfrmVendorContactList.btnNewContactClick(Sender: TObject);
var
  frmVendorContactDEF: TfrmVendorContactDEF;
begin

  frmVendorContactDEF := TfrmVendorContactDEF.Create(Self);
  try
    frmVendorContactDEF.VendorID := FVendorID;
    frmVendorContactDEF.ContactID := 0;
    frmVendorContactDEF.UserID := UserID;
    frmVendorContactDEF.LinkID := 0;
    frmVendorContactDEF.ShowModal;
  finally
    frmVendorContactDEF.Release;
    qryContactList.Close;
    qryContactList.Parameters.ParamByName('VendorID').Value := FVendorID;
    qryContactList.Open;
  end;
end;

procedure TfrmVendorContactList.FormShow(Sender: TObject);
begin
  qryVendorInfo.Close;
  qryVendorInfo.Parameters.ParamByName('VendorID').Value := FVendorID;
  qryVendorInfo.Open;

  qryContactList.Close;
  qryContactList.Parameters.ParamByName('VendorID').Value := FVendorID;
  qryContactList.Open;

  tvContactList.DataController.Groups.FullExpand;
end;

procedure TfrmVendorContactList.tvContactListDblClick(Sender: TObject);
var
  frmVendorContactDEF: TfrmVendorContactDEF;
  iRecordID, iContactID, iLinkID: integer;
begin
  if tvContactList.Controller.SelectedRecordCount < 1 then exit;

  iRecordID := tvContactList.Controller.SelectedRecords[0].RecordIndex;
  iContactID := StrTointDef(VarToStr(tvContactList.DataController.GetValue(iRecordID, tvContactListID.Index)),0);
  iLinkID := StrTointDef(VarToStr(tvContactList.DataController.GetValue(iRecordID, tvContactListLinkID.Index)),0);

  frmVendorContactDEF := TfrmVendorContactDEF.Create(Self);
  try
    frmVendorContactDEF.VendorID := FVendorID;
    frmVendorContactDEF.ContactID := iContactID;
    frmVendorContactDEF.UserID := UserID;
    frmVendorContactDEF.LinkID := iLinkID;
    frmVendorContactDEF.ShowModal;
  finally
    frmVendorContactDEF.Release;
    qryContactList.Close;
    qryContactList.Parameters.ParamByName('VendorID').Value := FVendorID;
    qryContactList.Open;
  end;
end;

procedure TfrmVendorContactList.tvContactListEditing(
  Sender: TcxCustomGridTableView; AItem: TcxCustomGridTableItem;
  var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
