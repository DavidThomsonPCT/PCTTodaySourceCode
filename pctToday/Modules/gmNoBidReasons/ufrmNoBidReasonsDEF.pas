unit ufrmNoBidReasonsDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Data.DB, Data.Win.ADODB, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, Vcl.ComCtrls, Vcl.ToolWin, Vcl.ExtCtrls,
  System.Actions, Vcl.ActnList, System.StrUtils, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, Vcl.StdCtrls,
  cxMaskEdit, cxDropDownEdit, cxImageComboBox, cxDBEdit, cxTextEdit, Vcl.Grids,
  Vcl.DBGrids, cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox;

type
  TfrmNoBidReasonsDEF = class(TForm)
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    pnlNoBidReason: TJvCaptionPanel;
    datNoBidReasons: TADODataSet;
    dsNoBidReasons: TDataSource;
    edtNoBidReason: TcxDBTextEdit;
    edtActive: TcxDBImageComboBox;
    Label1: TLabel;
    Label2: TLabel;
    cbProductLine: TcxComboBox;
    Label3: TLabel;
    qryProductLines: TADODataSet;
    dsProductLines: TDataSource;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure cbProductLinePropertiesCloseUp(Sender: TObject);
  private
    FID: integer;
    FProductLine: String;
    procedure SetID(const Value: integer);
    procedure SetProductLine(const Value: String);
    { Private declarations }
    procedure SetupProductLine(const aProductLine: String);
  public
    { Public declarations }
    property ID: integer read FID write SetID;
    property ProductLine: String read FProductLine write SetProductLine;
  end;

var
  frmNoBidReasonsDEF: TfrmNoBidReasonsDEF;

implementation

{$R *.dfm}

uses udmNoBidReasons;

{ TfrmNoBidReasonsDEF }

procedure TfrmNoBidReasonsDEF.acCancelExecute(Sender: TObject);
begin
  datNoBidReasons.Cancel;
  if FID = -1 then
  begin
    cbProductLine.Enabled := True;
    cbProductLine.SetFocus;
    edtNoBidReason.Enabled := False;
    edtActive.Enabled := False;
  end
end;

procedure TfrmNoBidReasonsDEF.acSaveExecute(Sender: TObject);
begin
  if datNoBidReasons.State in [dsEdit, dsInsert] then datNoBidReasons.Post;
end;

procedure TfrmNoBidReasonsDEF.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
      ((datNoBidReasons.Active) and (datNoBidReasons.State in [dsEdit, dsInsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmNoBidReasonsDEF.cbProductLinePropertiesCloseUp(Sender: TObject);
begin
  FProductLine := cbProductLine.Text;
  if cbProductLine.ItemIndex > 0 then
  begin
    edtNoBidReason.Enabled := True;
    edtActive.Enabled := True;
    SetupProductLine(FProductLine);
  end;
end;

procedure TfrmNoBidReasonsDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datNoBidReasons.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Changes have been made.'+#13+#10+'Do you want to Save them?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datNoBidReasons.Post
    else
      datNoBidReasons.Cancel;
  end;
end;

procedure TfrmNoBidReasonsDEF.FormShow(Sender: TObject);
begin
  cbProductLine.Properties.Items.Clear;
  cbProductLine.Properties.Items.Append('Select Product Line');
  qryProductLines.Close;
  qryProductLines.Open;
  while not qryProductLines.eof do
  begin
    cbProductLine.Properties.Items.Append(qryProductLines.FieldByName('Name').AsString);
    qryProductLines.Next;
  end;
  qryProductLines.Close;

  if FID = -1 then
  begin
    cbProductLine.Enabled := True;
    cbProductLine.SetFocus;
    edtNoBidReason.Enabled := False;
    edtActive.Enabled := False;
  end
  else
  begin
    cbProductLine.ItemIndex := cbProductLine.Properties.Items.IndexOf(FProductLine);
    cbProductLine.Enabled := False;
    SetupProductLine(FProductLine);
  end;
end;

procedure TfrmNoBidReasonsDEF.SetID(const Value: integer);
begin
  FID := Value;
end;

procedure TfrmNoBidReasonsDEF.SetProductLine(const Value: String);
begin
  FProductLine := Value;
end;

procedure TfrmNoBidReasonsDEF.SetupProductLine(const aProductLine: String);
var
  sSQL: string;
begin
  pnlNoBidReason.Caption := Stringreplace(pnlNoBidReason.Caption,'ProductLine',aProductLine,[]);

  if ContainsText(aProductLine,'Appliance') then
  begin
    edtNoBidReason.DataBinding.DataField := 'NoApplianceBidReason';
    sSQL :=
      'SELECT * '+
      'FROM NoApplianceBidReasons '+
      'WHERE ID = '+ IntToStr(FID);
  end;

  if ContainsText(aProductLine,'Solid') then
  begin
    edtNoBidReason.DataBinding.DataField := 'NoCounterTopBidReason';
    sSQL :=
      'SELECT * '+
      'FROM NoCounterTopBidReasons '+
      'WHERE ID = '+ IntToStr(FID);
  end;

  if ContainsText(aProductLine,'Window') then
  begin
    edtNoBidReason.DataBinding.DataField := 'NoWindowBidReason';
    sSQL :=
      'SELECT * '+
      'FROM NoWindowBidReasons '+
      'WHERE ID = '+ IntToStr(FID);
  end;

  if ContainsText(aProductLine,'Design') then
  begin
    edtNoBidReason.DataBinding.DataField := 'NoDesignBidReason';
    sSQL :=
      'SELECT * '+
      'FROM NoDesignBidReasons '+
      'WHERE ID = '+ IntToStr(FID);
  end;

  if ContainsText(aProductLine,'Flooring') then
  begin
    edtNoBidReason.DataBinding.DataField := 'NoFloorBidReason';
    sSQL :=
      'SELECT * '+
      'FROM NoFloorBidReasons '+
      'WHERE ID = '+ IntToStr(FID);
  end;

  if ContainsText(aProductLine,'Tile') then
  begin
    edtNoBidReason.DataBinding.DataField := 'NoTileBidReason';
    sSQL :=
      'SELECT * '+
      'FROM NoTileBidReasons '+
      'WHERE ID = '+ IntToStr(FID);
  end;

  if ContainsText(aProductLine,'Wood') then
  begin
    edtNoBidReason.DataBinding.DataField := 'NoWoodBidReason';
    sSQL :=
      'SELECT * '+
      'FROM NoWoodBidReasons '+
      'WHERE ID = '+ IntToStr(FID);
  end;

  if ContainsText(aProductLine,'Carpet') then
  begin
    edtNoBidReason.DataBinding.DataField := 'NoCarpetBidReason';
    sSQL :=
      'SELECT * '+
      'FROM NoCarpetBidReasons '+
      'WHERE ID = '+ IntToStr(FID);
  end;

  datNoBidReasons.Close;
  datNoBidReasons.CommandText := sSQL;
  datNoBidReasons.Open;
end;

end.
