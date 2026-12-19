unit ufrmBusinessSearch;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit, cxCurrencyEdit,
  Vcl.StdCtrls, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  cxStyles, cxCustomData, cxFilter, cxData, cxDataStorage, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, Data.DB, cxDBData, Data.Win.ADODB,
  cxGridLevel, cxClasses, cxGridCustomView, cxGridCustomTableView, cxVariants,
  cxGridTableView, cxGridDBTableView, cxGrid, cxCustomListBox, cxCheckListBox,
  cxDBCheckListBox, cxGroupBox, cxCheckGroup, cxHyperLinkEdit, ShellAPI,
  cxMaskEdit, cxDropDownEdit, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox,
  System.ImageList, Vcl.ImgList, cxImageList, Vcl.ComCtrls, Vcl.ToolWin,
  cxButtonEdit, cxDBEdit, cxCalendar;

type
  TfrmBusinessSearch = class(TForm)
    pnlSearch: TJvCaptionPanel;
    pnlContractors: TJvCaptionPanel;
    Label2: TLabel;
    edtVendorName: TcxTextEdit;
    edtContact: TcxTextEdit;
    tvVendors: TcxGridDBTableView;
    lvVendors: TcxGridLevel;
    grdVendors: TcxGrid;
    qryVendors: TADODataSet;
    dsVendors: TDataSource;
    cxLookAndFeelController1: TcxLookAndFeelController;
    pnlToolBar: TPanel;
    btnAddNewBusiness: TButton;
    btnClearSearch: TButton;
    Label7: TLabel;
    cbRemove: TCheckBox;
    tvVendorsVendorID: TcxGridDBColumn;
    tvVendorsCompanyName: TcxGridDBColumn;
    tvVendorsStreetNumber: TcxGridDBColumn;
    tvVendorsStreetName: TcxGridDBColumn;
    tvVendorsSuitePOBox: TcxGridDBColumn;
    tvVendorsCity: TcxGridDBColumn;
    tvVendorsState: TcxGridDBColumn;
    tvVendorsZipCode: TcxGridDBColumn;
    tvVendorsMainPhone: TcxGridDBColumn;
    tvVendorsWebSite: TcxGridDBColumn;
    tvVendorsContact: TcxGridDBColumn;
    tvVendorsLoggedBy: TcxGridDBColumn;
    tvVendorsLoggedDate: TcxGridDBColumn;
    tvVendorsTotalPOAmount: TcxGridDBColumn;
    tvVendorsPOMaterialAmount: TcxGridDBColumn;
    tvVendorsPOLaborAmount: TcxGridDBColumn;
    tvVendorsProductLines: TcxGridDBColumn;
    procedure tvVendorsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvVendorsCustomDrawColumnHeader(Sender: TcxGridTableView;
      ACanvas: TcxCanvas; AViewInfo: TcxGridColumnHeaderViewInfo;
      var ADone: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvVendorsDblClick(Sender: TObject);
    procedure edtContactExit(Sender: TObject);
    procedure btnClearSearchClick(Sender: TObject);
    procedure cbRemoveClick(Sender: TObject);
    procedure edtVendorNamePropertiesChange(Sender: TObject);
    procedure btnAddNewBusinessClick(Sender: TObject);
    procedure edtContactPropertiesChange(Sender: TObject);
  private
    { Private declarations }
    FVendorID: integer;
    FUserID: String;
    procedure GetSearchResults;
  public
    { Public declarations }
    property VendorID: integer read FVendorID write FVendorID;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmBusinessSearch: TfrmBusinessSearch;

implementation

{$R *.dfm}

uses udmVendor, uGridComparisons, ufrmVendorDEF;

procedure TfrmBusinessSearch.btnAddNewBusinessClick(Sender: TObject);
var
  frmVendorDEF: TfrmVendorDEF;
begin
  Screen.Cursor := crHourGlass;
  frmVendorDEF := TfrmVendorDEF.Create(self);
  try
    frmVendorDEF.VendorID := -1;
    frmVendorDEF.UserID := FUserID;
    frmVendorDEF.ShowModal;
  finally
    FreeAndNil(frmVendorDEF);
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmBusinessSearch.btnClearSearchClick(Sender: TObject);
begin
  edtVendorName.Clear;
  edtContact.Clear;

  GetSearchResults;
end;

procedure TfrmBusinessSearch.cbRemoveClick(Sender: TObject);
begin
  GetSearchResults;
end;

procedure TfrmBusinessSearch.edtContactExit(Sender: TObject);
begin
  if length(edtContact.Text) > 0 then GetSearchResults;
  GetSearchResults;
end;

procedure TfrmBusinessSearch.edtContactPropertiesChange(Sender: TObject);
begin
  GetSearchResults;
end;

procedure TfrmBusinessSearch.edtVendorNamePropertiesChange(Sender: TObject);
begin
  GetSearchResults;
end;

procedure TfrmBusinessSearch.FormShow(Sender: TObject);
begin
  FVendorID := 0;
  GetSearchResults;
end;

procedure TfrmBusinessSearch.GetSearchResults;
var
  sCompanyName, sContact: String;
begin
  if cbRemove.Checked then
  begin
    sCompanyName := StringReplace(edtVendorName.Text,' ','',[rfReplaceAll]);
    sContact := StringReplace(edtContact.Text,' ','',[rfReplaceAll]);

    sCompanyName := StringReplace(sCompanyName,',','',[rfReplaceAll]);
    sContact := StringReplace(sContact,',','',[rfReplaceAll]);

    sCompanyName := StringReplace(sCompanyName,'.','',[rfReplaceAll]);
    sContact := StringReplace(sContact,'.','',[rfReplaceAll]);
  end
  else
  begin
    sCompanyName := edtVendorName.Text;
    sContact := edtContact.Text;
  end;

  qryVendors.Close;
  qryVendors.Parameters.ParamByName('Spaces').Value := cbRemove.Checked;
  qryVendors.Parameters.ParamByName('CompanyName').Value := sCompanyName;
  qryVendors.Parameters.ParamByName('Contact').Value := sContact;
  qryVendors.Open;
end;

procedure TfrmBusinessSearch.tvVendorsCustomDrawColumnHeader(
  Sender: TcxGridTableView; ACanvas: TcxCanvas;
  AViewInfo: TcxGridColumnHeaderViewInfo; var ADone: Boolean);
begin
  if AViewInfo.Column.Filtered then ACanvas.FillRect(AViewInfo.RealBounds, clSkyBlue);
end;

procedure TfrmBusinessSearch.tvVendorsDblClick(Sender: TObject);
var
  iRecordID : Integer;
  sVendorID : String;
  FBookMark : TBookmark;
  frmVendorDEF: TfrmVendorDEF;
begin
  inherited;
  if tvVendors.Controller.SelectedRecordCount < 1 then exit;

  Screen.Cursor := crSQLWait;
  FBookMark := TcxGridDBTableView(grdVendors.ActiveView).DataController.DataSet.BookMark;

  iRecordID := tvVendors.Controller.SelectedRecords[0].RecordIndex;
  sVendorID := tvVendors.DataController.GetValue(iRecordID, tvVendorsVendorID.Index);

  frmVendorDEF :=  TfrmVendorDEF.Create(self);
  try
    frmVendorDEF.VendorID := StrToIntDef(sVendorID,0);
    frmVendorDEF.UserID := FUserID;
    frmVendorDEF.ShowModal;
  finally
    frmVendorDEF.Release;

    qryVendors.Close;
    qryVendors.Open;

    TcxGridDBTableView(grdVendors.ActiveView).DataController.DataSet.BookMark := FBookMark;

    if tvVendors.DataController.Search.Locate(tvVendorsVendorID.Index, sVendorID) then
    begin
      if not(tvVendors.Controller.FocusedRow.IsData) then
      begin
        tvVendors.Controller.FocusedRow.Expand(false);
        tvVendors.Controller.GoToNext(False);
      end;
    end
    else
    begin
      tvVendors.Controller.GoToNext(true);
      tvVendors.Controller.FocusedRow.Expand(false);
    end;
    tvVendors.Controller.MakeFocusedRecordVisible;
  end;
  Screen.Cursor := crDefault;
end;

procedure TfrmBusinessSearch.tvVendorsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
