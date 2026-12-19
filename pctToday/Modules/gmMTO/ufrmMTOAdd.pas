unit ufrmMTOAdd;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, ToolWin, StdCtrls,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxGraphics, cxLookAndFeels,
  cxLookAndFeelPainters, Data.DB, Data.Win.ADODB, cxMaskEdit, cxDropDownEdit,
  Vcl.AppEvnts, System.UITypes, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxLookupEdit, cxDBLookupEdit,
  cxDBLookupComboBox;

type
  TfrmMTOAdd = class(TForm)
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    ToolButton4: TToolButton;
    Panel1: TPanel;
    edJobnum: TcxTextEdit;
    Label1: TLabel;
    Label2: TLabel;
    datNewMTO: TFDQuery;
    qryParts: TFDQuery;
    qrySearch: TFDQuery;
    cbParts: TcxLookupComboBox;
    dsParts: TDataSource;
    procedure btnPostClick(Sender: TObject);
    procedure edJobnumPropertiesChange(Sender: TObject);
  private
    FMTOID: integer;
    FJobID: integer;
    { Private declarations }
    procedure GetParts(const aJobNum: String);
  public
    { Public declarations }
    property MTOID: integer read FMTOID write FMTOID;
    property JobID: integer read FJobID write FJobID;
  end;

var
  frmMTOAdd: TfrmMTOAdd;

implementation

uses udmMTO, ufrmMTO, uGasBinder;

{$R *.dfm}

procedure TfrmMTOAdd.btnPostClick(Sender: TObject);
var
  sJobNum, sPart: String;
begin
  sJobNum := edJobNum.Text;
  sPart   := cbParts.Text;

  qrySearch.Close;
  qrySearch.SQL.Clear;
  qrySearch.SQL.Add('SELECT ID FROM PCJobData WHERE JobNum = ''' + edJobNum.Text + '''');
  if sPart <> '' then qrySearch.SQL.Add('AND Part = ''' + sPart + '''');
  qrySearch.Open();
  if qrySearch.RecordCount < 1 then
  begin
    MessageDlg('Job # and Part not found. '+#13+#10+'Please try again.', mtWarning, [mbOK], 0);
    edJobNum.Clear;
    cbParts.Clear;
    edJobNum.SetFocus;
    exit;
  end
  else
    FJobID := qrySearch.FieldByName('ID').AsInteger;

  //INSERT RECORD
  datNewMTO.Close;
  datNewMTO.ParamByName('JobID').AsInteger := FJobID;
  datNewMTO.ParamByName('UserID').AsString := gasBinder.UserID;
  datNewMTO.Open();

  FMTOID := datNewMTO.Fields[0].AsInteger;
  datNewMTO.Close;

  Self.Close;
end;

procedure TfrmMTOAdd.edJobnumPropertiesChange(Sender: TObject);
begin
  GetParts(edJobNum.Text);
end;

procedure TfrmMTOAdd.GetParts(const aJobNum: String);
begin
//  cbParts.Properties.Items.Clear;
  qryParts.Close;
  qryParts.ParamByName('JobNum').AsString := aJobNum;
  qryParts.Open;

  cbParts.Enabled := qryParts.RecordCount <> 0;
//
//  while not qryParts.eof do
//  begin
//    cbParts.Properties.Items.Append(qryParts.FieldByName('Part').AsString);
//    qryParts.Next;
//  end;
//  qryParts.Close;
end;

end.
