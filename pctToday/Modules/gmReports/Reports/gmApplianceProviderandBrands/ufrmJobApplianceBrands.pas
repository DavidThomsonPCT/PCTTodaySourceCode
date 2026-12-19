unit ufrmJobApplianceBrands;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit,
  cxImageComboBox, cxDBEdit, System.Actions, Vcl.ActnList, Data.DB,
  Data.Win.ADODB, cxTextEdit, Vcl.StdCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls, cxCalendar,
  Vcl.Grids, Vcl.DBGrids, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TcxImageComboBoxPropertiesAccess = class(TcxImageComboBoxProperties);

type
  TfrmJobApplianceBrands = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    pnlJobInfo: TJvCaptionPanel;
    Label1: TLabel;
    Label2: TLabel;
    Name: TLabel;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    edtJobName: TcxDBTextEdit;
    datJobInfo: TADODataSet;
    dsJobInfo: TDataSource;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlBrandPurchase: TJvCaptionPanel;
    Label3: TLabel;
    datJobApp: TADODataSet;
    dsJobApp: TDataSource;
    cxDBImageComboBox1: TcxDBImageComboBox;
    qryAppliances: TADODataSet;
    Label4: TLabel;
    cxDBDateEdit1: TcxDBDateEdit;
    Label5: TLabel;
    Label6: TLabel;
    cxDBDateEdit2: TcxDBDateEdit;
    cxDBTextEdit1: TcxDBTextEdit;
    qryJobBrands: TADODataSet;
    dsJobBrands: TDataSource;
    updJobApplianceBrands: TADOCommand;
    Label8: TLabel;
    Label9: TLabel;
    Bevel1: TBevel;
    qryApplianceProvider: TADODataSet;
    dsApplianceProvider: TDataSource;
    pnlApplianceProvider: TJvCaptionPanel;
    Label7: TLabel;
    edtApplianceProviderID: TcxDBLookupComboBox;
    procedure datJobAppNewRecord(DataSet: TDataSet);
    procedure FormShow(Sender: TObject);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FJobID: integer;
    FUserID: string;
    iComponentCount: integer;
    FcbEnabled: boolean;
    procedure GetJobInfo(const aJobID : integer);
    procedure GetJobAppliances(const aJobID : integer);
    procedure GetJobBrands(const aJobID : integer);
    procedure SetJobID(const Value: integer);
    procedure SetUserID(const Value: string);
    procedure SetComboBoxes(const aApplianceID, aBrandID: integer);
    procedure ResetComboBoxes;
    procedure CreateApplianceText;
    procedure PostCancelEnable(Sender: TObject);
    procedure UpdateJobApplianceBrands;
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property UserID: string read FUserID write SetUserID;
  end;

var
  frmJobApplianceBrands: TfrmJobApplianceBrands;

implementation

{$R *.dfm}

uses udmApplianceProviderandBrands;

{ TfrmJobApplianceBrands }

procedure TfrmJobApplianceBrands.acCancelExecute(Sender: TObject);
begin
  datJobApp.Cancel;
  GetJobInfo(FJobID);
  GetJobAppliances(FJobID);
  GetJobBrands(FJobID);
  FcbEnabled := False;
end;

procedure TfrmJobApplianceBrands.acSaveExecute(Sender: TObject);
begin
  if datJobApp.State in [dsInsert, dsEdit] then datJobApp.Post;
  if datJobInfo.State in [dsInsert, dsEdit] then datJobInfo.Post;
  UpdateJobApplianceBrands;
  GetJobInfo(FJobID);
  GetJobAppliances(FJobID);
  GetJobBrands(FJobID);
  FcbEnabled := False;
end;

procedure TfrmJobApplianceBrands.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datJobApp.Active and ((datJobApp.State in [dsEdit, dsInsert]) or FcbEnabled)) or
     (datJobInfo.Active and ((datJobInfo.State in [dsEdit, dsInsert])));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmJobApplianceBrands.CreateApplianceText;
var
  lb : TLabel;
  ed : TcxTextEdit;
  cb : TcxImageComboBox;
  iLeft, iTop, iWidth, iHeight: integer;
  iCount, iSpace: integer;
  qryBrand : TADODataSet;
  sSQL : String;
begin
  iLeft := 110;
  iTop := 90;
  iHeight := 21;
  iSpace := 3;
  iCount := 1;

  qryBrand := TADODataSet.Create(Self);
  qryBrand.Connection := dmApplianceProviderandBrands.dbMPCS;
  sSQL :=
    'SELECT '+
    '  A.ApplianceID '+
    '  ,A.BrandID '+
    '  ,B.BrandName '+
    'FROM ApplianceBrands A '+
    '  INNER JOIN ApplianceBrand B ON B.ID = A.BrandID '+
    'WHERE A.ApplianceID = ';

  qryAppliances.Close;
  qryAppliances.Open;
  while not qryAppliances.eof do
  begin
    // Labels
    lb := TLabel.Create(pnlBrandPurchase);
    lb.Parent := pnlBrandPurchase;
    lb.Name := 'lb'+IntToStr(iCount); //sComponentName;
    lb.Left := iLeft;
    lb.Top := iTop + 2;
    lb.Width := 15;
    lb.AutoSize := False;
    lb.Alignment := taCenter;
    lb.Tag := qryAppliances.FieldByName('ID').AsInteger;
    lb.Caption := qryAppliances.FieldByName('ID').AsString;

    //Edits
    ed := TcxTextEdit.Create(pnlBrandPurchase);
    ed.Parent := pnlBrandPurchase;
    ed.Name := 'ed'+IntToStr(iCount); //sComponentName;
    ed.Left := iLeft + lb.Width + iSpace;
    ed.Top := iTop;
    ed.Width := 120;
    ed.Tag := qryAppliances.FieldByName('ID').AsInteger;
    ed.Text := qryAppliances.FieldByName('Appliances').AsString;
    ed.Properties.Alignment.Horz := taCenter;
    ed.Enabled := False;
    ed.StyleDisabled.TextColor := clWindowText;

    //ComboBoxes
    cb := TcxImageComboBox.Create(pnlBrandPurchase);
    cb.Parent := pnlBrandPurchase;
    cb.Name := 'cb'+IntToStr(iCount); //sComponentName;
    cb.Left := iLeft + lb.Width + ed.Width + 20;
    cb.Top := iTop;
    cb.Width := 150;
    cb.Tag := qryAppliances.FieldByName('ID').AsInteger;
    cb.Properties.Alignment.Horz := taCenter;
    qryBrand.Close;
    qryBrand.CommandText := sSQL + IntToStr(qryAppliances.FieldByName('ID').AsInteger);
    qryBrand.Open;
    while not qryBrand.eof do
    begin
      with cb.Properties.Items.Add do
      begin
        Value := qryBrand.FieldByName('BrandID').AsString;
        Description := qryBrand.FieldByName('BrandName').AsString;
      end;
      qryBrand.Next;
    end;
    qryBrand.Close;

    cb.Properties.OnChange := PostCancelEnable;

    Inc(iCount);
    iTop := iTop + iHeight + iSpace;
    qryAppliances.Next;
  end;
  iComponentCount := qryAppliances.RecordCount;
  qryAppliances.Close;
end;

procedure TfrmJobApplianceBrands.datJobAppNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsInteger := FJobID;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmJobApplianceBrands.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datJobApp.Active and ((datJobApp.State in [dsEdit, dsInsert]) or FcbEnabled)) or
      (datJobInfo.Active and ((datJobInfo.State in [dsEdit, dsInsert]))) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datJobApp.State in [dsInsert, dsEdit] then datJobApp.Post;
      if datJobInfo.State in [dsInsert, dsEdit] then datJobInfo.Post;
      UpdateJobApplianceBrands;
    end
    else
    begin
      datJobApp.Cancel;
      datJobInfo.Cancel;
    end;
  end;
end;

procedure TfrmJobApplianceBrands.FormShow(Sender: TObject);
begin
//  FJobID := 394992;
  iComponentCount := 0;
  CreateApplianceText;
  GetJobInfo(FJobID);
  GetJobAppliances(FJobID);
  GetJobBrands(FJobID);
end;

procedure TfrmJobApplianceBrands.GetJobAppliances(const aJobID: integer);
begin
  datJobApp.Close;
  datJobApp.Parameters.ParamByName('JobID').Value := aJobID;
  datJobApp.Open;
end;

procedure TfrmJobApplianceBrands.GetJobBrands(const aJobID: integer);
begin
  ResetComboBoxes;
  qryJobBrands.Close;
  qryJobBrands.Parameters.ParamByName('JobID').Value := aJobID;
  qryJobBrands.Open;
  while not qryJobBrands.eof do
  begin
    SetComboBoxes(qryJobBrands.FieldByName('ApplianceID').AsInteger, qryJobBrands.FieldByName('BrandID').AsInteger);
    qryJobBrands.Next;
  end;
  qryJobBrands.First;
  FcbEnabled := False;
end;

procedure TfrmJobApplianceBrands.GetJobInfo(const aJobID: integer);
begin
  datJobInfo.Close;
  datJobInfo.Parameters.ParamByName('JobID').Value := aJobID;
  datJobInfo.Open;

  qryApplianceProvider.Close;
  qryApplianceProvider.Open;
end;

procedure TfrmJobApplianceBrands.PostCancelEnable(Sender: TObject);
begin
  FcbEnabled := True;
end;

procedure TfrmJobApplianceBrands.ResetComboBoxes;
var
  i : integer;
  cb : TcxImageComboBox;
begin
  for I := 1 to iComponentCount do
  begin
    cb := pnlBrandPurchase.FindComponent('cb'+IntToStr(i)) as TcxImageComboBox;
    if Assigned(cb) then
    begin
      cb.ItemIndex := -1;
    end;
  end;
end;

procedure TfrmJobApplianceBrands.SetComboBoxes(const aApplianceID,
  aBrandID: integer);
var
  i: Integer;
  cb: TcxImageComboBox;
  AItem: TcxImageComboBoxItem;
begin
  cb := pnlBrandPurchase.FindComponent('cb'+IntToStr(aApplianceID)) as TcxImageComboBox;
  if Assigned(cb) then
  begin
    cb.ItemIndex := -1;
    if cb.Tag = aApplianceID then
    begin
      AItem := TcxImageComboBoxPropertiesAccess(cb.Properties).FindItemByValue(aBrandID);
      cb.ItemIndex :=  AItem.Index;
    end;
  end;
end;

procedure TfrmJobApplianceBrands.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmJobApplianceBrands.SetUserID(const Value: string);
begin
  FUserID := Value;
end;

procedure TfrmJobApplianceBrands.UpdateJobApplianceBrands;
var
  i: Integer;
  ed: TcxTextEdit;
  cb: TcxImageComboBox;
  AItem: TcxImageComboBoxItem;
  ApplianceID, BrandID: integer;
begin
//  Memo1.Lines.Clear;
  for I := 1 to iComponentCount do
  begin
    ed := pnlBrandPurchase.FindComponent('ed'+IntToStr(i)) as TcxTextEdit;
    if Assigned(ed) then
    begin
      cb := pnlBrandPurchase.FindComponent('cb'+IntToStr(i)) as TcxImageComboBox;
      if Assigned(cb) then
      begin
        ApplianceID := ed.Tag;
        if cb.ItemIndex = -1 then
          BrandID := -1
        else
          BrandID := cb.Properties.Items[cb.ItemIndex].Value;

//        Memo1.Lines.Append('ApplianceID='+IntToStr(ApplianceID)+ ', BrandID='+IntToStr(BrandID));
        updJobApplianceBrands.Parameters.ParamByName('JobID').Value := FJobID;
        updJobApplianceBrands.Parameters.ParamByName('ApplianceID').Value := ApplianceID;
        updJobApplianceBrands.Parameters.ParamByName('BrandID').Value := BrandID;
        updJobApplianceBrands.Execute;
      end;
    end;
  end;
end;

end.
