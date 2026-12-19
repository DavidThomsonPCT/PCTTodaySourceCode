unit ufrmProductLineScore;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, cxDBData, cxCheckBox, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, Datasnap.DBClient, Datasnap.Provider, cxRadioGroup, cxCurrencyEdit,
  Vcl.Grids, Vcl.DBGrids, Vcl.StdCtrls, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, dxmdaset, System.StrUtils, System.Actions,
  Vcl.ActnList, System.ImageList, Vcl.ImgList, cxImageList, Vcl.ComCtrls,
  Vcl.ToolWin, System.UITypes, ShellAPI, cxContainer, cxTextEdit, cxDBEdit,
  cxHyperLinkEdit, ComObj, JPEG, System.IOUtils, cxImage, cxMaskEdit,
  cxDropDownEdit, cxCalendar, JvExControls, JvLabel, JvDBControls, dxUIAClasses;

type
  TfrmProductLineScore = class(TForm)
    qryBidTemplate: TADODataSet;
    dspBidTemplate: TDataSetProvider;
    cdsBidTemplate: TClientDataSet;
    dsBidTemplate: TDataSource;
    cdsBidTemplateID: TIntegerField;
    cdsBidTemplateDescription: TStringField;
    cdsBidTemplateExplaination: TMemoField;
    cdsBidTemplateStage: TStringField;
    cdsBidTemplateSortOrder: TIntegerField;
    cdsBidTemplateScore: TStringField;
    InsAuditLog: TADOCommand;
    qryScore: TADODataSet;
    pnlToolBar: TPanel;
    cxLookAndFeelController1: TcxLookAndFeelController;
    qrySoldTemplate: TADODataSet;
    dspSoldTemplate: TDataSetProvider;
    cdsSoldTemplate: TClientDataSet;
    IntegerField1: TIntegerField;
    StringField1: TStringField;
    MemoField1: TMemoField;
    StringField2: TStringField;
    IntegerField2: TIntegerField;
    StringField3: TStringField;
    dsSoldTemplate: TDataSource;
    qryFinalizedTemplate: TADODataSet;
    dspFinalizedTemplate: TDataSetProvider;
    cdsFinalizedTemplate: TClientDataSet;
    IntegerField3: TIntegerField;
    StringField4: TStringField;
    MemoField2: TMemoField;
    StringField5: TStringField;
    IntegerField4: TIntegerField;
    StringField6: TStringField;
    dsFinalizedTemplate: TDataSource;
    mScores: TdxMemData;
    mScoresID: TIntegerField;
    mScoresScore: TStringField;
    mScoresStage: TStringField;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ButtonImageList: TImageList;
    srProductLines: TcxStyleRepository;
    styDesignService: TcxStyle;
    styCabinets: TcxStyle;
    stySolidSurface: TcxStyle;
    styAppliances: TcxStyle;
    styWindow: TcxStyle;
    qryJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    updAudit: TADOCommand;
    ToolButton1: TToolButton;
    btnEmail: TToolButton;
    qryEmail: TADODataSet;
    styBold: TcxStyle;
    styOdd: TcxStyle;
    pnlBid: TJvCaptionPanel;
    grdBid: TcxGrid;
    tvBid: TcxGridDBTableView;
    tvBidID: TcxGridDBColumn;
    tvBidSortOrder: TcxGridDBColumn;
    tvBidDescription: TcxGridDBColumn;
    tvBidExplaination: TcxGridDBColumn;
    tvBidStage: TcxGridDBColumn;
    tvBidScore: TcxGridDBColumn;
    lvBid: TcxGridLevel;
    pnlFinalized: TJvCaptionPanel;
    grdFinalized: TcxGrid;
    tvFinalized: TcxGridDBTableView;
    tvFinalizedID: TcxGridDBColumn;
    tvFinalizedSortOrder: TcxGridDBColumn;
    tvFinalizedDescription: TcxGridDBColumn;
    tvFinalizedExplaination: TcxGridDBColumn;
    tvFinalizedStage: TcxGridDBColumn;
    tvFinalizedScore: TcxGridDBColumn;
    lvFinalized: TcxGridLevel;
    pnlProductLineInfo: TJvCaptionPanel;
    Label1: TLabel;
    Label5: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label6: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    btnJobFolderLink: TButton;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtSalesInitials: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    edtJobLocation: TcxDBTextEdit;
    edtContractor: TcxDBTextEdit;
    btnInputForm: TButton;
    edtStreetNum: TcxDBTextEdit;
    edtStreetName: TcxDBTextEdit;
    edtState: TcxDBTextEdit;
    edtZip: TcxDBTextEdit;
    pnlSold: TJvCaptionPanel;
    grdSold: TcxGrid;
    tvSold: TcxGridDBTableView;
    tvSoldID: TcxGridDBColumn;
    tvSoldSortOrder: TcxGridDBColumn;
    tvSoldDescription: TcxGridDBColumn;
    tvSoldExplaination: TcxGridDBColumn;
    tvSoldStage: TcxGridDBColumn;
    tvSoldScore: TcxGridDBColumn;
    lvSold: TcxGridLevel;
    styGreen: TcxStyle;
    styRed: TcxStyle;
    cdsBidTemplateLinkToDoc: TStringField;
    cdsSoldTemplateLinkToDoc: TStringField;
    cdsFinalizedTemplateLinkToDoc: TStringField;
    tvBidLinkToDoc: TcxGridDBColumn;
    tvSoldLinkToDoc: TcxGridDBColumn;
    tvFinalizedLinkToDoc: TcxGridDBColumn;
    styYellow: TcxStyle;
    Label11: TLabel;
    cbExempt: TcxCheckBox;
    Label12: TLabel;
    edtExemptDate: TcxDBDateEdit;
    datExempt: TADODataSet;
    dsExempt: TDataSource;
    edtExemptBy: TcxDBTextEdit;
    Label13: TLabel;
    DelAudit: TADOCommand;
    ToolButton2: TToolButton;
    btnShowAll: TToolButton;
    qryGetEmail: TADODataSet;
    Label14: TLabel;
    edtEmail: TcxTextEdit;
    procedure FormShow(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure cdsBidTemplateAfterPost(DataSet: TDataSet);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnJobFolderLinkClick(Sender: TObject);
    procedure btnInputFormClick(Sender: TObject);
    procedure btnEmailClick(Sender: TObject);
    procedure tvBidLinkToDocGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure tvBidScoreStylesGetContentStyle(Sender: TcxCustomGridTableView;
      ARecord: TcxCustomGridRecord; AItem: TcxCustomGridTableItem;
      var AStyle: TcxStyle);
    procedure cbExemptClick(Sender: TObject);
    procedure datExemptNewRecord(DataSet: TDataSet);
    procedure btnShowAllClick(Sender: TObject);
  private
    { Private declarations }
    FJobID: integer;
    FProductLineID: integer;
    FProductLine: String;
    FStage: String;
    FUserID: String;
    startRecording: boolean;
    FJobDate: TDateTime;
    FScreenShot: TBitMap;
    TheRealProductLineID : integer;
    ExemptLoading: boolean;
    procedure SetJobID(const Value: integer);
    procedure SetProductLineID(const Value: integer);
    procedure SetProductLine(const Value: String);
    procedure SetStage(const Value: String);
    procedure SetUserID(const Value: String);
    procedure GetJobInfo(const aJobID: integer);
    procedure GetBid;
    procedure GetSold;
    procedure GetFinalized;
    procedure SaveChanges;
    procedure CancelChanges;
    function GetEmail(const aJobID: integer; aProductLine: String): string;
    function JobNumPart(const aJobNum, aPart: String): String;
    procedure SetJobDate(const Value: TDateTime);
    procedure EmailLink(const aPath: String);
    procedure BMPToJPG(MyBitmap: TBitmap; JPGName: String);
    procedure SnapShot(activeWindow: bool);
    procedure GetExempt(const aJobID, aProductLineID: integer);
    procedure ClearScore;
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property ProductLineID: integer read FProductLineID write SetProductLineID;
    property ProductLine: String read FProductLine write SetProductLine;
    property Stage: String read FStage write SetStage;
    property UserID: String read FUserID write SetUserID;
    property JobDate: TDateTime read FJobDate write SetJobDate;
  end;

const
  olMailItem = 0;
  olFormatHTML = 2;

var
  frmProductLineScore: TfrmProductLineScore;

implementation

{$R *.dfm}

uses ufrmProductLines, udmProductLineAudit, ugasBinder;

procedure TfrmProductLineScore.acCancelExecute(Sender: TObject);
begin
  CancelChanges;
end;

procedure TfrmProductLineScore.acSaveExecute(Sender: TObject);
begin
  SaveChanges;
end;

procedure TfrmProductLineScore.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (cdsBidTemplate.Active and (cdsBidTemplate.State in [dsEdit, dsInsert])) or
    (cdsSoldTemplate.Active and (cdsSoldTemplate.State in [dsEdit, dsInsert])) or
    (cdsFinalizedTemplate.Active and (cdsFinalizedTemplate.State in [dsEdit, dsInsert])) or
    (mScores.Active) and (mScores.RecordCount > 0) or
    ((datExempt.Active) and (datExempt.State in [dsEdit, dsInsert]));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmProductLineScore.BMPToJPG(MyBitmap: TBitmap; JPGName: String);
var
  MyJPEG : TJPEGImage;
begin
  MyJPEG := TJPEGImage.Create;
  try
    try
      MyJPEG.Assign(MyBitmap);
      MyJPEG.SaveToFile(JPGName);
      MyJPEG.CompressionQuality := 50;
    finally
    end;
  finally
    MyJPEG.Free;
  end;
end;

procedure TfrmProductLineScore.btnEmailClick(Sender: TObject);
begin
  inherited;
  EmailLink(qryJobInfo.FieldByName('JobFolderLink').AsString);
end;

procedure TfrmProductLineScore.btnInputFormClick(Sender: TObject);
var
  frmProductLines: TfrmProductLines;
begin
  try
    frmProductLines := TfrmProductLines.Create(Self);
    frmProductLines.JobID := FJobID;
    frmProductLines.UserID := FUserID;
    frmProductLines.ShowAppliance := ContainsText(FProductLine,'Appliance');
    frmProductLines.ShowCounterTop := ContainsText(FProductLine,'Solid');
    frmProductLines.ShowFloor := ContainsText(FProductLine,'Floor');
    frmProductLines.ShowTile := ContainsText(FProductLine,'Tile');
    frmProductLines.ShowWood := ContainsText(FProductLine,'Wood');
    frmProductLines.ShowCarpet := ContainsText(FProductLine,'Carpet');
    frmProductLines.ShowDesign := ContainsText(FProductLine,'Design');
    frmProductLines.ShowWindow := ContainsText(FProductLine,'Window');
    frmProductLines.ShowModal;
  finally
    frmProductLines.Release;
  end;
end;

procedure TfrmProductLineScore.btnJobFolderLinkClick(Sender: TObject);
begin
  ShellExecute(Handle,'open', PChar(qryJobInfo.FieldByName('JobFolderLink').AsString), nil, nil, SW_SHOWNORMAL);
end;

procedure TfrmProductLineScore.btnShowAllClick(Sender: TObject);
begin
  if btnShowAll.Down then
  begin
    Self.Height :=
      pnlToolBar.Height + pnlProductLineInfo.Height + (250*3);

    if TheRealProductLineID = 1 then pnlBid.Caption := 'Cabinets Bid';
    if TheRealProductLineID = 2 then pnlBid.Caption := 'Appliance Bid';
    if TheRealProductLineID = 3 then pnlBid.Caption := 'Solid Surface Bid';
    if TheRealProductLineID = 4 then pnlBid.Caption := 'Flooring Bid';
    if TheRealProductLineID = 5 then pnlBid.Caption := 'Tile Bid';
    if TheRealProductLineID = 6 then pnlBid.Caption := 'Wood Bid';
    if TheRealProductLineID = 7 then pnlBid.Caption := 'Carpet Bid';
    if TheRealProductLineID = 8 then pnlBid.Caption := 'Window Bid';
    if TheRealProductLineID = 9 then pnlBid.Caption := 'Design Bid';

    pnlBid.Enabled := True;
    pnlSold.Enabled := True;
    pnlFinalized.Enabled := True;

    pnlBid.Visible := True;
    pnlSold.Visible := True;
    pnlFinalized.Visible := True;
    Self.Top := 100;
  end
  else
  begin
    Self.Height :=
      pnlToolBar.Height + pnlProductLineInfo.Height + 250;

    pnlBid.Enabled := False;
    pnlSold.Enabled := False;
    pnlFinalized.Enabled := False;

    pnlBid.Visible := False;
    pnlSold.Visible := False;
    pnlFinalized.Visible := False;

    if FStage = 'Bid' then
    begin
      if TheRealProductLineID = 1 then pnlBid.Caption := 'Cabinets Bid';
      if TheRealProductLineID = 2 then pnlBid.Caption := 'Appliance Bid';
      if TheRealProductLineID = 3 then pnlBid.Caption := 'Solid Surface Bid';
      if TheRealProductLineID = 4 then pnlBid.Caption := 'Flooring Bid';
      if TheRealProductLineID = 5 then pnlBid.Caption := 'Tile Bid';
      if TheRealProductLineID = 6 then pnlBid.Caption := 'Wood Bid';
      if TheRealProductLineID = 7 then pnlBid.Caption := 'Carpet Bid';
      if TheRealProductLineID = 8 then pnlBid.Caption := 'Window Bid';
      if TheRealProductLineID = 9 then pnlBid.Caption := 'Design Bid';
      pnlBid.Enabled := True;
      pnlBid.Visible := True;
    end
    else
    if FStage = 'Sold' then
    begin
      if TheRealProductLineID = 1 then pnlSold.Caption := 'Cabinets Sold';
      if TheRealProductLineID = 2 then pnlSold.Caption := 'Appliance Sold';
      if TheRealProductLineID = 3 then pnlSold.Caption := 'Solid Surface Sold';
      if TheRealProductLineID = 4 then pnlSold.Caption := 'Flooring Sold';
      if TheRealProductLineID = 5 then pnlSold.Caption := 'Tile Sold';
      if TheRealProductLineID = 6 then pnlSold.Caption := 'Wood Sold';
      if TheRealProductLineID = 7 then pnlSold.Caption := 'Carpet Sold';
      if TheRealProductLineID = 8 then pnlSold.Caption := 'Window Sold';
      if TheRealProductLineID = 9 then pnlSold.Caption := 'Design Sold';
      pnlSold.Enabled := True;
      pnlSold.Visible := True;
    end
    else
    if FStage = 'Finalized' then
    begin
      if TheRealProductLineID = 1 then pnlFinalized.Caption := 'Cabinets Finalized';
      if TheRealProductLineID = 2 then pnlFinalized.Caption := 'Appliance Finalized';
      if TheRealProductLineID = 3 then pnlFinalized.Caption := 'Solid Surface Finalized';
      if TheRealProductLineID = 4 then pnlFinalized.Caption := 'Flooring Finalized';
      if TheRealProductLineID = 5 then pnlFinalized.Caption := 'Tile Finalized';
      if TheRealProductLineID = 6 then pnlFinalized.Caption := 'Wood Finalized';
      if TheRealProductLineID = 7 then pnlFinalized.Caption := 'Carpet Finalized';
      if TheRealProductLineID = 8 then pnlFinalized.Caption := 'Window Finalized';
      if TheRealProductLineID = 9 then pnlFinalized.Caption := 'Design Finalized';
      pnlFinalized.Enabled := True;
      pnlFinalized.Visible := True;
    end;
  end;
end;

procedure TfrmProductLineScore.CancelChanges;
begin
  GetBid;
  GetSold;
  GetFinalized;
  GetExempt(FJobID, TheRealProductLineID);
  mScores.Close;
  mScores.Open;
  datExempt.Cancel;
  Close;
end;

procedure TfrmProductLineScore.cbExemptClick(Sender: TObject);
begin
  if ExemptLoading then Exit;

  if cbExempt.Checked then
  begin
    if not(datExempt.State in [dsEdit, dsInsert]) then datExempt.Edit;
    datExempt.FieldByName('ExemptDate').AsDateTime := Now;
    datExempt.FieldByName('ExemptBy').AsString := FUserID;
  end
  else
  begin
    if not(datExempt.State in [dsEdit, dsInsert]) then datExempt.Edit;
    datExempt.FieldByName('ExemptDate').Clear;
    datExempt.FieldByName('ExemptBy').Clear;
  end;
end;

procedure TfrmProductLineScore.cdsBidTemplateAfterPost(DataSet: TDataSet);
var
  sStage: String;
begin
  if ContainsText(DataSet.Name,'Bid') then sStage := 'Bid';
  if ContainsText(DataSet.Name,'Sold') then sStage := 'Sold';
  if ContainsText(DataSet.Name,'Finalized') then sStage := 'Finalized';

  if startRecording then
  begin
    mScores.Insert;
    mScores.FieldByName('ID').AsInteger := DataSet.FieldByName('ID').AsInteger;
    mScores.FieldByName('Stage').AsString := sStage;
    mScores.FieldByName('Score').AsString := DataSet.FieldByName('Score').AsString;
    mScores.Post;
  end;
end;

procedure TfrmProductLineScore.ClearScore;
begin
  DelAudit.Parameters.ParamByName('JobID').Value := FJobID;
  DelAudit.Parameters.ParamByName('UserID').Value := FUserID;
  DelAudit.Execute;
end;

procedure TfrmProductLineScore.datExemptNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('ProductLineID').AsInteger := TheRealProductLineID;
end;

procedure TfrmProductLineScore.EmailLink(const aPath: String);
var
  Outlook: OLEVariant;
  MailItem: Variant;
  StringList : TStringList;
  tempFilename: String;
begin
  Screen.Cursor := crHourGlass;
  if Length(edtEmail.Text) = 0 then edtEmail.Text := ' ';

  SnapShot(true);

  tempFilename := ChangeFileExt(TPath.GetTempFileName,'.jpg');
  BMPToJPG(FScreenShot,tempFilename);

  StringList := TStringList.Create;

  StringList.Add('<body>');
  StringList.Add('Job#: '+JobNumPart(edtJobNum.Text, edtPart.Text)+'<br>');

  if Length(aPath) > 0 then
    StringList.Add('Job Folder Link:<a href="file:///'+aPath+'">'+aPath+'</a>');

  StringList.Add('<br><br><img src='+'"'+tempFilename+'"'+'>');
  StringList.Add('</body>');
  try
    try
      Outlook := GetActiveOleObject('Outlook.Application');
    except
      Outlook := CreateOleObject('Outlook.Application');
    end;
    try
      MailItem := Outlook.CreateItem(olMailItem);
      MailItem.BodyFormat := olFormatHTML;
      MailItem.Recipients.Add(edtEmail.Text);

      MailItem.Subject := 'Please Fix';
      MailItem.HTMLBody := StringList.Text;
      MailItem.Display;
    except
    end;
  finally
    Outlook := Unassigned;
    StringList.Free;
    Screen.Cursor := crDefault;
  end;
end;

procedure TfrmProductLineScore.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if cdsBidTemplate.State in [dsEdit, dsinsert] then cdsBidTemplate.Post;
  if cdsSoldTemplate.State in [dsEdit, dsinsert] then cdsSoldTemplate.Post;
  if cdsFinalizedTemplate.State in [dsEdit, dsinsert] then cdsFinalizedTemplate.Post;

  if (mScores.RecordCount > 0) or (datExempt.State in [dsEdit, dsInsert]) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      SaveChanges
    else
      CancelChanges;
  end;
  FScreenShot.FreeImage;
  FreeAndNil(FScreenShot);
end;

procedure TfrmProductLineScore.FormCreate(Sender: TObject);
begin
  startRecording := False;
  FScreenShot := TBitmap.Create;
end;

procedure TfrmProductLineScore.FormShow(Sender: TObject);
begin
  GetJobInfo(FJobID);

  if ContainsText(FProductLine,'Cabinet') then TheRealProductLineID := 1;
  if ContainsText(FProductLine,'Appliance') then TheRealProductLineID := 2;
  if ContainsText(FProductLine,'Solid') then TheRealProductLineID := 3;
  if ContainsText(FProductLine,'Floor') then TheRealProductLineID := 4;
  if ContainsText(FProductLine,'Tile') then TheRealProductLineID := 5;
  if ContainsText(FProductLine,'Wood') then TheRealProductLineID := 6;
  if ContainsText(FProductLine,'Carpet') then TheRealProductLineID := 7;
  if ContainsText(FProductLine,'Window') then TheRealProductLineID := 8;
  if ContainsText(FProductLine,'Design') then TheRealProductLineID := 9;

  GetBid;
  GetSold;
  GetFinalized;
  GetExempt(FJobID, TheRealProductLineID);

  Self.Height :=
    pnlToolBar.Height + pnlProductLineInfo.Height + 250;

  startRecording := True;
  mScores.Open;

  pnlBid.Enabled := False;
  pnlSold.Enabled := False;
  pnlFinalized.Enabled := False;

  pnlBid.Visible := False;
  pnlSold.Visible := False;
  pnlFinalized.Visible := False;

  if FStage = 'Bid' then
  begin
    if TheRealProductLineID = 1 then pnlBid.Caption := 'Cabinets Bid';
    if TheRealProductLineID = 2 then pnlBid.Caption := 'Appliance Bid';
    if TheRealProductLineID = 3 then pnlBid.Caption := 'Solid Surface Bid';
    if TheRealProductLineID = 4 then pnlBid.Caption := 'Flooring Bid';
    if TheRealProductLineID = 5 then pnlBid.Caption := 'Tile Bid';
    if TheRealProductLineID = 6 then pnlBid.Caption := 'Wood Bid';
    if TheRealProductLineID = 7 then pnlBid.Caption := 'Carpet Bid';
    if TheRealProductLineID = 8 then pnlBid.Caption := 'Window Bid';
    if TheRealProductLineID = 9 then pnlBid.Caption := 'Design Bid';
    pnlBid.Enabled := True;
    pnlBid.Visible := True;
  end
  else
  if FStage = 'Sold' then
  begin
    if TheRealProductLineID = 1 then pnlSold.Caption := 'Cabinets Sold';
    if TheRealProductLineID = 2 then pnlSold.Caption := 'Appliance Sold';
    if TheRealProductLineID = 3 then pnlSold.Caption := 'Solid Surface Sold';
    if TheRealProductLineID = 4 then pnlSold.Caption := 'Flooring Sold';
    if TheRealProductLineID = 5 then pnlSold.Caption := 'Tile Sold';
    if TheRealProductLineID = 6 then pnlSold.Caption := 'Wood Sold';
    if TheRealProductLineID = 7 then pnlSold.Caption := 'Carpet Sold';
    if TheRealProductLineID = 8 then pnlSold.Caption := 'Window Sold';
    if TheRealProductLineID = 9 then pnlSold.Caption := 'Design Sold';
    pnlSold.Enabled := True;
    pnlSold.Visible := True;
  end
  else
  if FStage = 'Finalized' then
  begin
    if TheRealProductLineID = 1 then pnlFinalized.Caption := 'Cabinets Finalized';
    if TheRealProductLineID = 2 then pnlFinalized.Caption := 'Appliance Finalized';
    if TheRealProductLineID = 3 then pnlFinalized.Caption := 'Solid Surface Finalized';
    if TheRealProductLineID = 4 then pnlFinalized.Caption := 'Flooring Finalized';
    if TheRealProductLineID = 5 then pnlFinalized.Caption := 'Tile Finalized';
    if TheRealProductLineID = 6 then pnlFinalized.Caption := 'Wood Finalized';
    if TheRealProductLineID = 7 then pnlFinalized.Caption := 'Carpet Finalized';
    if TheRealProductLineID = 8 then pnlFinalized.Caption := 'Window Finalized';
    if TheRealProductLineID = 9 then pnlFinalized.Caption := 'Design Finalized';
    pnlFinalized.Enabled := True;
    pnlFinalized.Visible := True;
  end;

  qryGetEmail.Close;
  qryGetEmail.Parameters.ParamByName('JobID').Value := FJobID;
  qryGetEmail.Parameters.ParamByName('ProductLineID').Value := TheRealProductLineID;
  qryGetEmail.Open;
  if qryGetEmail.RecordCount = 1 then
  begin
    if FStage = 'Bid' then edtEmail.Text := qryGetEmail.FieldByName('BidEmail').AsString;
    if FStage = 'Sold' then edtEmail.Text := qryGetEmail.FieldByName('SoldEmail').AsString;
    if FStage = 'Finalized' then edtEmail.Text := qryGetEmail.FieldByName('FinalEmail').AsString;
  end;
  qryGetEmail.Close;
end;

procedure TfrmProductLineScore.GetBid;
begin
  cdsBidTemplate.DisableControls;
  cdsBidTemplate.Close;
  qryBidTemplate.Parameters.ParamByName('BidSentDate').Value := FJobDate;
  qryBidTemplate.Parameters.ParamByName('ProductLine').Value := FProductLine;
  cdsBidTemplate.Open;
  cdsBidTemplate.First;
  while not cdsBidTemplate.eof do
  begin
    qryScore.Close;
    qryScore.Parameters.ParamByName('AuditID').Value := cdsBidTemplate.FieldByName('ID').AsInteger;
    qryScore.Parameters.ParamByName('JobID').Value := FJobID;
    qryScore.Parameters.ParamByName('ProductLineID').Value := FProductLineID;
    qryScore.Parameters.ParamByName('ProductLine').Value := FProductLine;
    qryScore.Parameters.ParamByName('Stage').Value := 'Bid';
    qryScore.Open;
    if qryScore.RecordCount = 1 then
    begin
      cdsBidTemplate.Edit;
      cdsBidTemplate.FieldByName('Score').AsString := qryScore.FieldByName('Score').AsString;
      cdsBidTemplate.Post;
    end;
    cdsBidTemplate.Next;
  end;
  qryScore.Close;
  cdsBidTemplate.First;
  cdsBidTemplate.EnableControls;
end;

function TfrmProductLineScore.GetEmail(const aJobID: integer;
  aProductLine: String): string;
begin
  Result := '';
  qryEmail.Close;
  qryEmail.Parameters.ParamByName('JobID').Value := aJobID;
  qryEmail.Parameters.ParamByName('ProductLine').Value := aProductLine;
  qryEmail.Open;
  if qryEmail.RecordCount = 1 then
  begin
    if Length(qryEmail.FieldByName('eMail').AsString) > 0 then
      Result := qryEmail.FieldByName('eMail').AsString;
  end;
  qryEmail.Close;
end;

procedure TfrmProductLineScore.GetExempt(const aJobID, aProductLineID: integer);
begin
  ExemptLoading := True;
  datExempt.Close;
  datExempt.Parameters.ParamByName('JobID').Value := ajobID;
  datExempt.Parameters.ParamByName('ProductLineID').Value := aProductLineID;
  datExempt.Open;
  cbExempt.Checked := (datExempt.RecordCount = 1) and not(datExempt.FieldByName('ExemptDate').IsNull);
  ExemptLoading := False;
end;

procedure TfrmProductLineScore.GetFinalized;
begin
  cdsFinalizedTemplate.DisableControls;
  cdsFinalizedTemplate.Close;
  qryFinalizedTemplate.Parameters.ParamByName('FinalizedDate').Value := FJobDate;
  qryFinalizedTemplate.Parameters.ParamByName('ProductLine').Value := FProductLine;
  cdsFinalizedTemplate.Open;
  cdsFinalizedTemplate.First;
  while not cdsFinalizedTemplate.eof do
  begin
    qryScore.Close;
    qryScore.Parameters.ParamByName('AuditID').Value := cdsFinalizedTemplate.FieldByName('ID').AsInteger;
    qryScore.Parameters.ParamByName('JobID').Value := FJobID;
    qryScore.Parameters.ParamByName('ProductLineID').Value := FProductLineID;
    qryScore.Parameters.ParamByName('ProductLine').Value := FProductLine;
    qryScore.Parameters.ParamByName('Stage').Value := 'Finalized';
    qryScore.Open;
    if qryScore.RecordCount = 1 then
    begin
      cdsFinalizedTemplate.Edit;
      cdsFinalizedTemplate.FieldByName('Score').AsString := qryScore.FieldByName('Score').AsString;
      cdsFinalizedTemplate.Post;
    end;
    cdsFinalizedTemplate.Next;
  end;
  qryScore.Close;
  cdsFinalizedTemplate.First;
  cdsFinalizedTemplate.EnableControls;
end;

procedure TfrmProductLineScore.GetJobInfo(const aJobID: integer);
begin
  qryJobInfo.Close;
  qryJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobInfo.Open;

  btnJobFolderLink.Enabled :=
    Length(qryJobInfo.FieldByName('JobFolderLink').AsString) > 0;

  if FProductLine = 'Cabinets' then pnlBid.CaptionColor := gasBinder.styCabinets.Color;
  if FProductLine = 'Appliance' then pnlBid.CaptionColor :=gasBinder.styAppliance.Color;
  if FProductLine = 'Solid Surface' then pnlBid.CaptionColor := gasBinder.stySolidSurface.Color;
  if FProductLine = 'Flooring' then pnlBid.CaptionColor := gasBinder.styFlooring.Color;
  if FProductLine = 'Tile' then pnlBid.CaptionColor := gasBinder.styTile.Color;
  if FProductLine = 'Wood' then pnlBid.CaptionColor := gasBinder.styWood.Color;
  if FProductLine = 'Carpet' then pnlBid.CaptionColor := gasBinder.styCarpet.Color;
  if FProductLine = 'Design Service' then pnlBid.CaptionColor := gasBinder.styDesign.Color;
  if FProductLine = 'Window Covering' then pnlBid.CaptionColor := gasBinder.styWindow.Color;

  pnlSold.CaptionColor := pnlBid.CaptionColor;
  pnlFinalized.CaptionColor := pnlBid.CaptionColor;
end;

procedure TfrmProductLineScore.GetSold;
begin
  cdsSoldTemplate.DisableControls;
  cdsSoldTemplate.Close;
  qrySoldTemplate.Parameters.ParamByName('SoldDate').Value := FJobDate;
  qrySoldTemplate.Parameters.ParamByName('ProductLine').Value := FProductLine;
  cdsSoldTemplate.Open;
  cdsSoldTemplate.First;
  while not cdsSoldTemplate.eof do
  begin
    qryScore.Close;
    qryScore.Parameters.ParamByName('AuditID').Value := cdsSoldTemplate.FieldByName('ID').AsInteger;
    qryScore.Parameters.ParamByName('JobID').Value := FJobID;
    qryScore.Parameters.ParamByName('ProductLineID').Value := FProductLineID;
    qryScore.Parameters.ParamByName('ProductLine').Value := FProductLine;
    qryScore.Parameters.ParamByName('Stage').Value := 'Sold';
    qryScore.Open;
    if qryScore.RecordCount = 1 then
    begin
      cdsSoldTemplate.Edit;
      cdsSoldTemplate.FieldByName('Score').AsString := qryScore.FieldByName('Score').AsString;
      cdsSoldTemplate.Post;
    end;
    cdsSoldTemplate.Next;
  end;
  qryScore.Close;
  cdsSoldTemplate.First;
  cdsSoldTemplate.EnableControls;
end;

function TfrmProductLineScore.JobNumPart(const aJobNum, aPart: String): String;
begin
  Result := aJobNum;
  if Length(aPart) > 0 then
  begin
    Result := aJobNum+'-'+aPart;
  end;
end;

procedure TfrmProductLineScore.SaveChanges;
begin
  if cdsBidTemplate.State in [dsEdit, dsinsert] then cdsBidTemplate.Post;
  if cdsSoldTemplate.State in [dsEdit, dsinsert] then cdsSoldTemplate.Post;
  if cdsFinalizedTemplate.State in [dsEdit, dsinsert] then cdsFinalizedTemplate.Post;
  if datExempt.State in [dsEdit, dsInsert] then datExempt.Post;

  mScores.DisableControls;
  mScores.First;
  while not mScores.eof do
  begin
    InsAuditLog.Parameters.ParamByName('AuditID').Value := mScores.FieldByName('ID').AsInteger;
    InsAuditLog.Parameters.ParamByName('JobID').Value := FJobID;
    InsAuditLog.Parameters.ParamByName('ProductLineID').Value := FProductLineID;
    InsAuditLog.Parameters.ParamByName('ProductLine').Value := FProductLine;
    InsAuditLog.Parameters.ParamByName('Stage').Value := mScores.FieldByName('Stage').AsString;
    InsAuditLog.Parameters.ParamByName('Score').Value := mScores.FieldByName('Score').AsString;
    InsAuditLog.Parameters.ParamByName('ScoredBy').Value := FUserID;
    InsAuditLog.Execute;

    updAudit.Parameters.ParamByName('AuditID').Value := mScores.FieldByName('ID').AsInteger;
    updAudit.Parameters.ParamByName('JobID').Value := FJobID;
    updAudit.Parameters.ParamByName('ProductLineID').Value := FProductLineID;
    updAudit.Parameters.ParamByName('ProductLine').Value := FProductLine;
    updAudit.Parameters.ParamByName('Stage').Value := mScores.FieldByName('Stage').AsString;
    updAudit.Parameters.ParamByName('Score').Value := mScores.FieldByName('Score').AsString;
    updAudit.Execute;

    mScores.Next;
  end;
  mScores.Close;
  mScores.Open;
  if cbExempt.Checked then ClearScore;
  mScores.EnableControls;
  Close;
end;

procedure TfrmProductLineScore.SetJobDate(const Value: TDateTime);
begin
  FJobDate := Value;
end;

procedure TfrmProductLineScore.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmProductLineScore.SetProductLine(const Value: String);
begin
  FProductLine := Value;
end;

procedure TfrmProductLineScore.SetProductLineID(const Value: integer);
begin
  FProductLineID := Value;
end;

procedure TfrmProductLineScore.SetStage(const Value: String);
begin
  FStage := Value;
end;

procedure TfrmProductLineScore.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

procedure TfrmProductLineScore.SnapShot(activeWindow: bool);
var
  w,h : integer;
  DC : HDC;
  hWin : Cardinal;
  r : TRect;
begin
  if activeWindow then
  begin
    hWin := GetForegroundWindow;
    dc := GetWindowDC(hWin);
    GetWindowRect(hWin,r);
    w := r.Right - r.Left;
    h := r.Bottom - r.Top;
  end
  else
  begin
    hWin := GetDesktopWindow;
    dc := GetDC(hWin);
    w := GetDeviceCaps (DC, HORZRES);
    h := GetDeviceCaps (DC, VERTRES);
  end;

  try
    FScreenShot.Width := w;
    FScreenShot.Height := h;
    BitBlt(FScreenShot.Canvas.Handle,0,0,FScreenShot.Width,FScreenShot.Height,DC,0,0,SRCCOPY);
  finally
    ReleaseDC(hWin, DC);
  end;
end;

procedure TfrmProductLineScore.tvBidLinkToDocGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  AText := ExtractFileName(AText);
end;

procedure TfrmProductLineScore.tvBidScoreStylesGetContentStyle(
  Sender: TcxCustomGridTableView; ARecord: TcxCustomGridRecord;
  AItem: TcxCustomGridTableItem; var AStyle: TcxStyle);
var
  cellValue: String;
begin
  inherited;
  cellValue := VarToStr(ARecord.Values[Aitem.Index]);
  if (ContainsText(cellValue, 'Pass')) then AStyle := styGreen
  else
  if (ContainsText(cellValue, 'Fail')) then AStyle := styRed
  else
  if (ContainsText(cellValue, 'Corr')) then AStyle := styYellow;
end;

end.
