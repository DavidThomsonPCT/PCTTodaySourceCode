unit ufrmCompetitorDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, System.Actions, Vcl.ActnList, Data.DB,
  Data.Win.ADODB, Vcl.ExtCtrls, Vcl.ComCtrls, Vcl.ToolWin, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  Vcl.StdCtrls, cxTextEdit, cxDBEdit, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, cxHyperLinkEdit, cxMaskEdit, cxDropDownEdit, cxLookupEdit,
  cxDBLookupEdit, cxDBLookupComboBox, cxCalendar, cxCurrencyEdit,
  dxBarBuiltInMenu, cxPC, cxMemo, System.StrUtils, System.UITypes, Winapi.ShellAPI,
  System.IOUtils, System.Types, cxCheckBox;

type
  TfrmCompetitorDEF = class(TForm)
    datCompetitor: TADODataSet;
    dsCompetitor: TDataSource;
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    acNew: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlCompetitorInfo: TJvCaptionPanel;
    btnDocs: TButton;
    btnLostJobsHistory: TButton;
    qryCities: TADODataSet;
    dsCities: TDataSource;
    qryPast: TADODataSet;
    dsPast: TDataSource;
    GroupBox1: TGroupBox;
    Label2: TLabel;
    Label1: TLabel;
    edtCompanyName: TcxDBTextEdit;
    Label3: TLabel;
    edtStreetNumber: TcxDBTextEdit;
    Label4: TLabel;
    edtAddress: TcxDBTextEdit;
    Label5: TLabel;
    cbCity: TcxDBLookupComboBox;
    Label6: TLabel;
    edtState: TcxDBTextEdit;
    Label7: TLabel;
    cxDBHyperLinkEdit1: TcxDBHyperLinkEdit;
    Label8: TLabel;
    edOfficePhone: TcxDBMaskEdit;
    Label9: TLabel;
    edtOwnerName: TcxDBTextEdit;
    Label14: TLabel;
    Label12: TLabel;
    edtLostBidQty3Yrs: TcxDBCurrencyEdit;
    Label13: TLabel;
    edtLostBidAmount3Yrs: TcxDBCurrencyEdit;
    Label10: TLabel;
    edtLoggedBy: TcxDBTextEdit;
    Label11: TLabel;
    edtLoggedDate: TcxDBDateEdit;
    cbProductLine: TcxDBComboBox;
    datCabinets: TADODataSet;
    dsCabinets: TDataSource;
    datAppliance: TADODataSet;
    dsAppliance: TDataSource;
    datCounterTop: TADODataSet;
    dsCounterTop: TDataSource;
    datDesign: TADODataSet;
    dsDesign: TDataSource;
    datWindow: TADODataSet;
    dsWindow: TDataSource;
    datFloor: TADODataSet;
    dsFloor: TDataSource;
    pgProducts: TcxPageControl;
    tsCabinets: TcxTabSheet;
    tsAppliance: TcxTabSheet;
    tsCounterTop: TcxTabSheet;
    tsFloor: TcxTabSheet;
    tsDesign: TcxTabSheet;
    tsWindow: TcxTabSheet;
    pnlCabinets: TJvCaptionPanel;
    pnlAppliance: TJvCaptionPanel;
    pnlCounterTop: TJvCaptionPanel;
    pnlFloor: TJvCaptionPanel;
    pnlDesign: TJvCaptionPanel;
    pnlWindow: TJvCaptionPanel;
    gbCabMarket: TGroupBox;
    mCabMarketComments: TcxDBMemo;
    gbCabProduct: TGroupBox;
    mCabProductComments: TcxDBMemo;
    gbCabService: TGroupBox;
    mCabServiceComments: TcxDBMemo;
    gbCabQuality: TGroupBox;
    mCabQualityComments: TcxDBMemo;
    gbCabPricing: TGroupBox;
    mCabPricingComments: TcxDBMemo;
    gbAppMarket: TGroupBox;
    mAppMarketComments: TcxDBMemo;
    gbAppProduct: TGroupBox;
    mAppProductComments: TcxDBMemo;
    gbAppService: TGroupBox;
    mAppServiceComments: TcxDBMemo;
    gbAppQuality: TGroupBox;
    mAppQualityComments: TcxDBMemo;
    gbAppPricing: TGroupBox;
    mAppPricingComments: TcxDBMemo;
    gbSSMarket: TGroupBox;
    mSSMarketComments: TcxDBMemo;
    gbSSProduct: TGroupBox;
    mSSProductComments: TcxDBMemo;
    gbSSService: TGroupBox;
    mSSServiceComments: TcxDBMemo;
    gbQuality: TGroupBox;
    mSSQualityComments: TcxDBMemo;
    gbPricing: TGroupBox;
    mSSPricingComments: TcxDBMemo;
    gbFLMarket: TGroupBox;
    mFLMarketComments: TcxDBMemo;
    gbFLProduct: TGroupBox;
    mFLProductComments: TcxDBMemo;
    gbFLService: TGroupBox;
    mFLServiceComments: TcxDBMemo;
    gbFLQuality: TGroupBox;
    mFLQualityComments: TcxDBMemo;
    gbFLPricing: TGroupBox;
    mFLPricingComments: TcxDBMemo;
    gbDSMarket: TGroupBox;
    mDSMarketComments: TcxDBMemo;
    gbDSProduct: TGroupBox;
    mDSProductComments: TcxDBMemo;
    gbDSService: TGroupBox;
    mDSServiceComments: TcxDBMemo;
    gbDSQuality: TGroupBox;
    mDSQualityComments: TcxDBMemo;
    gbDSPricing: TGroupBox;
    mDSPricingComments: TcxDBMemo;
    gbWCMarket: TGroupBox;
    mWCMarketComments: TcxDBMemo;
    gbWCProduct: TGroupBox;
    mWCProductComments: TcxDBMemo;
    gbWCService: TGroupBox;
    mWCServiceComments: TcxDBMemo;
    gbWCQuality: TGroupBox;
    mWCQualityComments: TcxDBMemo;
    gbWCPricing: TGroupBox;
    mWCPricingComments: TcxDBMemo;
    spUpdateCompetitorLinks: TADOStoredProc;
    Label15: TLabel;
    cxDBCheckBox1: TcxDBCheckBox;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datCompetitorNewRecord(DataSet: TDataSet);
    procedure btnLostJobsHistoryClick(Sender: TObject);
    procedure cbProductLinePropertiesChange(Sender: TObject);
    procedure datCompetitorAfterPost(DataSet: TDataSet);
    procedure datCabinetsNewRecord(DataSet: TDataSet);
    procedure btnDocsClick(Sender: TObject);
    procedure datCompetitorAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
    FCompetitorID: integer;
    FUserID: String;
    FProductLine: String;
    procedure SetCompetitorID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure SetProductLine(const Value: String);
    procedure GetCompetitor;
    procedure GetProducts;
    procedure GetPast;
    procedure SelectProduct;
    function GetCompetitorDocCount(const aBusinessName: String): Integer;
  public
    { Public declarations }
    property CompetitorID: integer read FCompetitorID write SetCompetitorID;
    property ProductLine: String read FProductLine write SetProductLine;
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmCompetitorDEF: TfrmCompetitorDEF;

implementation

{$R *.dfm}

uses udmCompetitors, ufrmLostJobs, ugasBinder;

{ TfrmCompetitorDEF }

procedure TfrmCompetitorDEF.acCancelExecute(Sender: TObject);
begin
  datCompetitor.Cancel;
  datCabinets.Cancel;
  datAppliance.Cancel;
  datCounterTop.Cancel;
  datFloor.Cancel;
  datDesign.Cancel;
  datWindow.Cancel;
end;

procedure TfrmCompetitorDEF.acNewExecute(Sender: TObject);
begin
  if datCompetitor.State in [dsEdit, dsInsert] then datCompetitor.Post;
  datCompetitor.Insert;
end;

procedure TfrmCompetitorDEF.acSaveExecute(Sender: TObject);
begin
  if datCompetitor.State in [dsEdit, dsInsert] then datCompetitor.Post;
  if datCabinets.State in [dsEdit, dsInsert] then datCabinets.Post;
  if datAppliance.State in [dsEdit, dsInsert] then datAppliance.Post;
  if datCounterTop.State in [dsEdit, dsInsert] then datCounterTop.Post;
  if datFloor.State in [dsEdit, dsInsert] then datFloor.Post;
  if datDesign.State in [dsEdit, dsInsert] then datDesign.Post;
  if datWindow.State in [dsEdit, dsInsert] then datWindow.Post;
end;

procedure TfrmCompetitorDEF.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datCompetitor.Active and (datCompetitor.State in [dsEdit, dsInsert])) or
     (datCabinets.Active and (datCabinets.State in [dsEdit, dsInsert])) or
      (datAppliance.Active and (datAppliance.State in [dsEdit, dsInsert])) or
       (datCounterTop.Active and (datCounterTop.State in [dsEdit, dsInsert])) or
        (datFloor.Active and (datFloor.State in [dsEdit, dsInsert])) or
         (datDesign.Active and (datDesign.State in [dsEdit, dsInsert])) or
          (datWindow.Active and (datWindow.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
  acNew.Enabled := not(acSave.Enabled);
end;

procedure TfrmCompetitorDEF.btnLostJobsHistoryClick(Sender: TObject);
var
  frmLostJobs : TfrmLostJobs;
begin
  if FProductLine = 'Cabinets' then FProductLine := '1 - Cabinets'
  else
	if FProductLine = 'Appliance' then FProductLine := '2 - Appliance'
  else
	if FProductLine = 'Solid Surface' then FProductLine := '3 - Solid Surface'
  else
  if FProductLine = 'Flooring' then FProductLine := '4 - Flooring'
  else
	if FProductLine = 'Design Service' then FProductLine := '5 - Design Service'
  else
	if FProductLine = 'Window Covering' then FProductLine := '6 - Window Covering';

  frmLostJobs := TfrmLostJobs.Create(self);
  try
    frmLostJobs.CompetitorID := FCompetitorID;
    frmLostJobs.ProductLine := FProductLine;
    frmLostJobs.ShowModal;
  finally
    frmLostJobs.Release;
  end;
end;

procedure TfrmCompetitorDEF.btnDocsClick(Sender: TObject);
var
  FolderName : string;
begin
  inherited;
  FolderName :=
    gasBinder.CompetitorFolderLink + datCompetitor.FieldByName('CompanyName').AsString;
  if DirectoryExists(FolderName) then
  begin
    ShellExecute(Application.Handle, 'open', 'explorer.exe',
      PChar('/open,"' + FolderName+'"'), nil, SW_NORMAL);
  end
  else
  begin
    if (MessageDlg('Folder does not exist.'+#13+#10+'Do you want to create it?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      ForceDirectories(FolderName);
      ShellExecute(Application.Handle, 'open', 'explorer.exe',
        PChar('/open,"' + FolderName+'"'), nil, SW_NORMAL);
    end;
  end;
  spUpdateCompetitorLinks.ExecProc;
end;

procedure TfrmCompetitorDEF.cbProductLinePropertiesChange(Sender: TObject);
begin
  FProductLine := cbProductLine.Text;
  GetPast;
  SelectProduct;
end;

procedure TfrmCompetitorDEF.datCabinetsNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('CompetitorID').Value := FCompetitorID;
end;

procedure TfrmCompetitorDEF.datCompetitorAfterOpen(DataSet: TDataSet);
begin
  if (DataSet.Active) and (DataSet.State = dsBrowse)  then
  begin
    btnDocs.Caption := 'Docs Available '+ IntToStr(GetCompetitorDocCount(DataSet.FieldByName('CompanyName').AsString));
    btnDocs.Enabled := True;
  end
  else
  begin
    btnDocs.Caption := 'Docs Available 0';
    btnDocs.Enabled := False;
  end;

end;

procedure TfrmCompetitorDEF.datCompetitorAfterPost(DataSet: TDataSet);
begin
  FCompetitorID := DataSet.FieldByName('ID').AsInteger;

  btnDocs.Caption := 'Docs Available '+ IntToStr(GetCompetitorDocCount(DataSet.FieldByName('CompanyName').AsString));
  btnDocs.Enabled := True;
end;

procedure TfrmCompetitorDEF.datCompetitorNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmCompetitorDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datCompetitor.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datCompetitor.State in [dsEdit, dsInsert] then datCompetitor.Post;
      if datCabinets.State in [dsEdit, dsInsert] then datCabinets.Post;
      if datAppliance.State in [dsEdit, dsInsert] then datAppliance.Post;
      if datCounterTop.State in [dsEdit, dsInsert] then datCounterTop.Post;
      if datFloor.State in [dsEdit, dsInsert] then datFloor.Post;
      if datDesign.State in [dsEdit, dsInsert] then datDesign.Post;
      if datWindow.State in [dsEdit, dsInsert] then datWindow.Post;
    end;
  end;
end;

procedure TfrmCompetitorDEF.FormShow(Sender: TObject);
begin
  pgProducts.HideTabs := True;

  qryCities.Close;
  qryCities.Open;

  GetCompetitor;
end;

procedure TfrmCompetitorDEF.GetCompetitor;
begin
  datCompetitor.Close;
  datCompetitor.Parameters.ParamByName('CompetitorID').Value := FCompetitorID;
  datCompetitor.Open;
  if datCompetitor.RecordCount = 1 then
  begin
    FProductLine := datCompetitor.FieldByName('ProductLine').AsString;
    cbProductLine.Enabled := False;
    edtCompanyName.SetFocus;
    GetProducts;
  end;
end;

function TfrmCompetitorDEF.GetCompetitorDocCount(
  const aBusinessName: String): Integer;
var
  LList: TStringDynArray;
  I, FileCount: Integer;
  LSearchOption: TSearchOption;
  FolderName: String;
  Attributes: Word;
begin
  Result := 0;

  FolderName := gasBinder.CompetitorFolderLink + aBusinessName + '\';
  if DirectoryExists(FolderName) then
  begin
    LSearchOption := TSearchOption.soAllDirectories;
    LList := TDirectory.GetFiles(FolderName, '*.*', LSearchOption);
    FileCount := 0;
    for I := 0 to Length(LList) - 1 do
    begin
      Attributes := FileGetAttr(LList[I]);
      if not((Attributes and faHidden) = faHidden) then Inc(FileCount);
    end;
    Result := FileCount;
  end;
end;

procedure TfrmCompetitorDEF.GetPast;
begin
  qryPast.Close;
  qryPast.Parameters.ParamByName('CompetitorID').Value := FCompetitorID;
  qryPast.Parameters.ParamByName('ProductLine').Value := FProductLine;
  qryPast.Open;
end;

procedure TfrmCompetitorDEF.GetProducts;
begin
  datCabinets.Close;
  datCabinets.Open;

  datAppliance.Close;
  datAppliance.Open;

  datCounterTop.Close;
  datCounterTop.Open;

  datFloor.Close;
  datFloor.Open;

  datDesign.Close;
  datDesign.Open;

  datWindow.Close;
  datWindow.Open;
end;

procedure TfrmCompetitorDEF.SelectProduct;
begin
  tsCabinets.Visible := ContainsText(FProductLine,'Cabinets');
  tsAppliance.Visible := ContainsText(FProductLine,'Appliance');
  tsCounterTop.Visible := ContainsText(FProductLine,'Solid');
  tsFloor.Visible := ContainsText(FProductLine,'Flooring');
  tsDesign.Visible := ContainsText(FProductLine,'Design');
  tsWindow.Visible := ContainsText(FProductLine,'Window');

  pnlCabinets.Visible := ContainsText(FProductLine,'Cabinets');
  pnlAppliance.Visible := ContainsText(FProductLine,'Appliance');
  pnlCounterTop.Visible := ContainsText(FProductLine,'Solid');
  pnlFloor.Visible := ContainsText(FProductLine,'Flooring');
  pnlDesign.Visible := ContainsText(FProductLine,'Design');
  pnlWindow.Visible := ContainsText(FProductLine,'Window');
end;

procedure TfrmCompetitorDEF.SetCompetitorID(const Value: integer);
begin
  FCompetitorID := Value;
end;

procedure TfrmCompetitorDEF.SetProductLine(const Value: String);
begin
  FProductLine := Value;
end;

procedure TfrmCompetitorDEF.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
