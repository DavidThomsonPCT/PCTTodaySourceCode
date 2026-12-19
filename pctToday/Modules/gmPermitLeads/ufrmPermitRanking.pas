unit ufrmPermitRanking;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Vcl.StdCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  System.Actions, Vcl.ActnList, Data.DB, Data.Win.ADODB, cxTextEdit,
  cxCurrencyEdit, cxDBEdit, Vcl.ComCtrls, Vcl.ToolWin, dxBarBuiltInMenu, cxPC,
  System.StrUtils, System.UITypes;

type
  TfrmPermitRanking = class(TForm)
    pnlToolBar: TPanel;
    datNewRank1: TADODataSet;
    dsNewRank1: TDataSource;
    ActionList1: TActionList;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    acSave: TAction;
    acCancel: TAction;
    datNewRank2: TADODataSet;
    dsNewRank2: TDataSource;
    datNewRank3: TADODataSet;
    dsNewRank3: TDataSource;
    datNewRank4: TADODataSet;
    dsNewRank4: TDataSource;
    datRemodelRank1: TADODataSet;
    dsRemodelRank1: TDataSource;
    datRemodelRank2: TADODataSet;
    dsRemodelRank2: TDataSource;
    datRemodelRank3: TADODataSet;
    dsRemodelRank3: TDataSource;
    datRemodelRank4: TADODataSet;
    dsRemodelRank4: TDataSource;
    btnAdmin: TToolButton;
    cxPageControl1: TcxPageControl;
    cxTabSheet1: TcxTabSheet;
    cxTabSheet2: TcxTabSheet;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label9: TLabel;
    Label14: TLabel;
    Label15: TLabel;
    Label18: TLabel;
    Label19: TLabel;
    Label20: TLabel;
    Label21: TLabel;
    Label22: TLabel;
    Label23: TLabel;
    Label24: TLabel;
    Label25: TLabel;
    Label26: TLabel;
    Label27: TLabel;
    Label28: TLabel;
    Label29: TLabel;
    Label30: TLabel;
    Label31: TLabel;
    Label36: TLabel;
    Label37: TLabel;
    Label40: TLabel;
    Label41: TLabel;
    Label42: TLabel;
    Label43: TLabel;
    Label44: TLabel;
    Shape1: TShape;
    Shape2: TShape;
    edtNewRank1Upper: TcxDBCurrencyEdit;
    edtNewRank2Lower: TcxDBCurrencyEdit;
    edtNewRank3Lower: TcxDBCurrencyEdit;
    edtNewRank4Lower: TcxDBCurrencyEdit;
    edtNewRank2Upper: TcxDBCurrencyEdit;
    edtNewRank3Upper: TcxDBCurrencyEdit;
    edtRemodelRank1Upper: TcxDBCurrencyEdit;
    edtRemodelRank2Lower: TcxDBCurrencyEdit;
    edtRemodelRank2Upper: TcxDBCurrencyEdit;
    edtRemodelRank3Lower: TcxDBCurrencyEdit;
    edtRemodelRank3Upper: TcxDBCurrencyEdit;
    edtRemodelRank4Lower: TcxDBCurrencyEdit;
    mRankCalc: TMemo;
    cmdUpdRankCalc: TADOCommand;
    cxTabSheet3: TcxTabSheet;
    mNewCalc: TMemo;
    ToolButton2: TToolButton;
    btnCompare: TToolButton;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
    procedure datRemodelRank1NewRecord(DataSet: TDataSet);
    procedure datRemodelRank2NewRecord(DataSet: TDataSet);
    procedure datRemodelRank3NewRecord(DataSet: TDataSet);
    procedure datRemodelRank4NewRecord(DataSet: TDataSet);
    procedure datNewRank1NewRecord(DataSet: TDataSet);
    procedure datNewRank2NewRecord(DataSet: TDataSet);
    procedure datNewRank3NewRecord(DataSet: TDataSet);
    procedure datNewRank4NewRecord(DataSet: TDataSet);
    procedure btnCompareClick(Sender: TObject);
  private
    { Private declarations }
    sOriginalRankCalc: String;
    FUserID: String;
    procedure ChangeRankCalc;
    procedure SetUserID(const Value: String);
  public
    { Public declarations }
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmPermitRanking: TfrmPermitRanking;

implementation

{$R *.dfm}

uses udmJobLeads, ufrmCompareRankingChanges;

procedure TfrmPermitRanking.acCancelExecute(Sender: TObject);
begin
  datNewRank1.Cancel;
  datNewRank2.Cancel;
  datNewRank3.Cancel;
  datNewRank4.Cancel;

  datRemodelRank1.Cancel;
  datRemodelRank2.Cancel;
  datRemodelRank3.Cancel;
  datRemodelRank4.Cancel;
end;

procedure TfrmPermitRanking.acSaveExecute(Sender: TObject);
var
  sSQL : String;
begin
  if (MessageDlg('You sure?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    if datNewRank1.State in [dsInsert, dsEdit] then datNewRank1.Post;
    if datNewRank2.State in [dsInsert, dsEdit] then datNewRank2.Post;
    if datNewRank3.State in [dsInsert, dsEdit] then datNewRank3.Post;
    if datNewRank4.State in [dsInsert, dsEdit] then datNewRank4.Post;

    if datRemodelRank1.State in [dsInsert, dsEdit] then datRemodelRank1.Post;
    if datRemodelRank2.State in [dsInsert, dsEdit] then datRemodelRank2.Post;
    if datRemodelRank3.State in [dsInsert, dsEdit] then datRemodelRank3.Post;
    if datRemodelRank4.State in [dsInsert, dsEdit] then datRemodelRank4.Post;

    ToolBar1.SetFocus;

    ChangeRankCalc;
    sSQL := cmdUpdRankCalc.CommandText;
    sSQL := StringReplace(sSQL,'<RankCalc>',mRankCalc.Lines.Text,[rfIgnoreCase]);
    cmdUpdRankCalc.CommandText := sSQL;

    cmdUpdRankCalc.Execute;

    mNewCalc.Lines.Clear;
    mNewCalc.Lines.Append(sSQL);
  end
  else
  begin
    btnCancel.Click;
    mRankCalc.Lines.Clear;
    mRankCalc.Lines.Append(sOriginalRankCalc);
  end;
end;

procedure TfrmPermitRanking.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datNewRank1.Active and (datNewRank1.State in [dsInsert, dsEdit])) or
    (datNewRank2.Active and (datNewRank2.State in [dsInsert, dsEdit])) or
    (datNewRank3.Active and (datNewRank3.State in [dsInsert, dsEdit])) or
    (datNewRank4.Active and (datNewRank4.State in [dsInsert, dsEdit])) or
    (datRemodelRank1.Active and (datRemodelRank1.State in [dsInsert, dsEdit])) or
    (datRemodelRank2.Active and (datRemodelRank2.State in [dsInsert, dsEdit])) or
    (datRemodelRank3.Active and (datRemodelRank3.State in [dsInsert, dsEdit])) or
    (datRemodelRank4.Active and (datRemodelRank4.State in [dsInsert, dsEdit]));

  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmPermitRanking.btnAdminClick(Sender: TObject);
begin
  cxPageControl1.HideTabs :=
      not((ContainsText(FUserID,'DavidT')) or (ContainsText(FUserID,'Mitchell')));

  if btnAdmin.Down then
  begin
    edtNewRank1Upper.Enabled := True;
    edtNewRank2Lower.Enabled := True;
    edtNewRank3Lower.Enabled := True;
    edtNewRank4Lower.Enabled := True;
    edtNewRank2Upper.Enabled := True;
    edtNewRank3Upper.Enabled := True;
    edtRemodelRank1Upper.Enabled := True;
    edtRemodelRank2Lower.Enabled := True;
    edtRemodelRank2Upper.Enabled := True;
    edtRemodelRank3Lower.Enabled := True;
    edtRemodelRank3Upper.Enabled := True;
    edtRemodelRank4Lower.Enabled := True;
  end
  else
  begin
    edtNewRank1Upper.Enabled := False;
    edtNewRank2Lower.Enabled := False;
    edtNewRank3Lower.Enabled := False;
    edtNewRank4Lower.Enabled := False;
    edtNewRank2Upper.Enabled := False;
    edtNewRank3Upper.Enabled := False;
    edtRemodelRank1Upper.Enabled := False;
    edtRemodelRank2Lower.Enabled := False;
    edtRemodelRank2Upper.Enabled := False;
    edtRemodelRank3Lower.Enabled := False;
    edtRemodelRank3Upper.Enabled := False;
    edtRemodelRank4Lower.Enabled := False;
  end;
end;

procedure TfrmPermitRanking.btnCompareClick(Sender: TObject);
var
  frmCompareRankingChanges: TfrmCompareRankingChanges;
begin
  frmCompareRankingChanges := TfrmCompareRankingChanges.Create(Self);
  try
    frmCompareRankingChanges.NewUpper1 := edtNewRank1Upper.Value;
    frmCompareRankingChanges.NewLower2 := edtNewRank2Lower.Value;
    frmCompareRankingChanges.NewUpper2 := edtNewRank2Upper.Value;
    frmCompareRankingChanges.NewLower3 := edtNewRank3lower.Value;
    frmCompareRankingChanges.NewUpper3 := edtNewRank3Upper.Value;
    frmCompareRankingChanges.NewLower4 := edtNewRank4Lower.Value;
    frmCompareRankingChanges.RemodelUpper1 := edtRemodelRank1Upper.Value;
    frmCompareRankingChanges.RemodelLower2 := edtRemodelRank2Lower.Value;
    frmCompareRankingChanges.RemodelUpper2 := edtRemodelRank2Upper.Value;
    frmCompareRankingChanges.RemodelLower3 := edtRemodelRank3lower.Value;
    frmCompareRankingChanges.RemodelUpper3 := edtRemodelRank3Upper.Value;
    frmCompareRankingChanges.RemodelLower4 := edtRemodelRank4Lower.Value;
    frmCompareRankingChanges.ShowModal;
  finally
    frmCompareRankingChanges.Release;
  end;
end;

procedure TfrmPermitRanking.ChangeRankCalc;
var
  sCalc: String;
begin
  sCalc := sOriginalRankCalc;;
  sCalc := StringReplace(sCalc,'<new1upper>',FormatFloat('0',datNewRank1.FieldByName('Upper').AsCurrency),[rfIgnoreCase]);
  sCalc := StringReplace(sCalc,'<new2lower>',FormatFloat('0',datNewRank2.FieldByName('Lower').AsCurrency),[rfIgnoreCase]);
  sCalc := StringReplace(sCalc,'<new2upper>',FormatFloat('0',datNewRank2.FieldByName('Upper').AsCurrency),[rfIgnoreCase]);
  sCalc := StringReplace(sCalc,'<new3lower>',FormatFloat('0',datNewRank3.FieldByName('Lower').AsCurrency),[rfIgnoreCase]);
  sCalc := StringReplace(sCalc,'<new3upper>',FormatFloat('0',datNewRank3.FieldByName('Upper').AsCurrency),[rfIgnoreCase]);
  sCalc := StringReplace(sCalc,'<new4lower>',FormatFloat('0',datNewRank4.FieldByName('Lower').AsCurrency),[rfIgnoreCase]);

  sCalc := StringReplace(sCalc,'<remodel1upper>',FormatFloat('0',datRemodelRank1.FieldByName('Upper').AsCurrency),[rfIgnoreCase]);
  sCalc := StringReplace(sCalc,'<remodel2lower>',FormatFloat('0',datRemodelRank2.FieldByName('Lower').AsCurrency),[rfIgnoreCase]);
  sCalc := StringReplace(sCalc,'<remodel2upper>',FormatFloat('0',datRemodelRank2.FieldByName('Upper').AsCurrency),[rfIgnoreCase]);
  sCalc := StringReplace(sCalc,'<remodel3lower>',FormatFloat('0',datRemodelRank3.FieldByName('Lower').AsCurrency),[rfIgnoreCase]);
  sCalc := StringReplace(sCalc,'<remodel3upper>',FormatFloat('0',datRemodelRank3.FieldByName('Upper').AsCurrency),[rfIgnoreCase]);
  sCalc := StringReplace(sCalc,'<remodel4lower>',FormatFloat('0',datRemodelRank4.FieldByName('Lower').AsCurrency),[rfIgnoreCase]);
  mRankCalc.Lines.Text := sCalc;
end;

procedure TfrmPermitRanking.datNewRank1NewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Newremodel').AsString := 'New';
  DataSet.FieldByName('Rank').AsInteger := 1;
end;

procedure TfrmPermitRanking.datNewRank2NewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Newremodel').AsString := 'New';
  DataSet.FieldByName('Rank').AsInteger := 2;
end;

procedure TfrmPermitRanking.datNewRank3NewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Newremodel').AsString := 'New';
  DataSet.FieldByName('Rank').AsInteger := 3;
end;

procedure TfrmPermitRanking.datNewRank4NewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Newremodel').AsString := 'New';
  DataSet.FieldByName('Rank').AsInteger := 4;
end;

procedure TfrmPermitRanking.datRemodelRank1NewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Newremodel').AsString := 'Remodel';
  DataSet.FieldByName('Rank').AsInteger := 1;
end;

procedure TfrmPermitRanking.datRemodelRank2NewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Newremodel').AsString := 'Remodel';
  DataSet.FieldByName('Rank').AsInteger := 2;
end;

procedure TfrmPermitRanking.datRemodelRank3NewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Newremodel').AsString := 'Remodel';
  DataSet.FieldByName('Rank').AsInteger := 3;
end;

procedure TfrmPermitRanking.datRemodelRank4NewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Newremodel').AsString := 'Remodel';
  DataSet.FieldByName('Rank').AsInteger := 4;
end;

procedure TfrmPermitRanking.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if (datNewRank1.Active and (datNewRank1.State in [dsInsert, dsEdit])) or
      (datNewRank2.Active and (datNewRank2.State in [dsInsert, dsEdit])) or
       (datNewRank3.Active and (datNewRank3.State in [dsInsert, dsEdit])) or
        (datNewRank4.Active and (datNewRank4.State in [dsInsert, dsEdit])) or
         (datRemodelRank1.Active and (datRemodelRank1.State in [dsInsert, dsEdit])) or
          (datRemodelRank2.Active and (datRemodelRank2.State in [dsInsert, dsEdit])) or
           (datRemodelRank3.Active and (datRemodelRank3.State in [dsInsert, dsEdit])) or
            (datRemodelRank4.Active and (datRemodelRank4.State in [dsInsert, dsEdit])) then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      if datNewRank1.State in [dsInsert, dsEdit] then datNewRank1.Post;
      if datNewRank2.State in [dsInsert, dsEdit] then datNewRank2.Post;
      if datNewRank3.State in [dsInsert, dsEdit] then datNewRank3.Post;
      if datNewRank4.State in [dsInsert, dsEdit] then datNewRank4.Post;

      if datRemodelRank4.State in [dsInsert, dsEdit] then datRemodelRank1.Post;
      if datRemodelRank4.State in [dsInsert, dsEdit] then datRemodelRank2.Post;
      if datRemodelRank4.State in [dsInsert, dsEdit] then datRemodelRank3.Post;
      if datRemodelRank4.State in [dsInsert, dsEdit] then datRemodelRank4.Post;
    end
    else
    begin
      datNewRank1.Cancel;
      datNewRank2.Cancel;
      datNewRank3.Cancel;
      datNewRank4.Cancel;

      datRemodelRank1.Cancel;
      datRemodelRank2.Cancel;
      datRemodelRank3.Cancel;
      datRemodelRank4.Cancel;
    end;
  end;
end;

procedure TfrmPermitRanking.FormShow(Sender: TObject);
begin
  datNewRank1.Close;
  datNewRank1.Open;
  datNewRank2.Close;
  datNewRank2.Open;
  datNewRank3.Close;
  datNewRank3.Open;
  datNewRank4.Close;
  datNewRank4.Open;

  datRemodelRank1.Close;
  datRemodelRank1.Open;
  datRemodelRank2.Close;
  datRemodelRank2.Open;
  datRemodelRank3.Close;
  datRemodelRank3.Open;
  datRemodelRank4.Close;
  datRemodelRank4.Open;

  sOriginalRankCalc :=  mRankCalc.Lines.Text;

  ToolBar1.SetFocus;
end;

procedure TfrmPermitRanking.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
