unit ufrmChangeSingleRecordContractor;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, JvComponent, JvComputerInfoEx, ADODB, DB, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, StdCtrls,
  cxGraphics, dxSkinsCore, dxSkinBlack, dxSkinBlue, dxSkinCaramel, dxSkinCoffee,
  dxSkinDarkRoom, dxSkinDarkSide, dxSkinFoggy, dxSkinGlassOceans,
  dxSkiniMaginary, dxSkinLilian, dxSkinLiquidSky, dxSkinLondonLiquidSky,
  dxSkinMcSkin, dxSkinMoneyTwins, dxSkinOffice2007Black, dxSkinOffice2007Blue,
  dxSkinOffice2007Green, dxSkinOffice2007Pink, dxSkinOffice2007Silver,
  dxSkinPumpkin, dxSkinSeven, dxSkinSharp, dxSkinSilver, dxSkinSpringTime,
  dxSkinStardust, dxSkinSummer2008, dxSkinsDefaultPainters, dxSkinValentine,
  dxSkinXmas2008Blue, JvComponentBase;

type
  TfrmChangeSelectedRecordSpelling = class(TForm)
    lblChngTo: TLabel;
    lblCurrSpelling: TLabel;
    edtCurrentSpelling: TEdit;
    btnChange: TButton;
    btnCancel: TButton;
    cbChangeTo: TcxComboBox;
    qryChange: TADOQuery;
    cmdChange: TADOCommand;
    JvComputerInfoEx1: TJvComputerInfoEx;
    procedure FormShow(Sender: TObject);
    procedure btnChangeClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sSelectedID: String;
  end;
  
var
  frmChangeSelectedRecordSpelling: TfrmChangeSelectedRecordSpelling;

implementation

uses ufrmContractorHistory, uHandleQuotes, ufrmLeads;

{$R *.dfm}

procedure TfrmChangeSelectedRecordSpelling.FormShow(Sender: TObject);
begin
  cbChangeTo.Properties.Items.Clear;
  cbChangeTo.Clear;
  with qryChange do
  begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT DISTINCT Name FROM Contractor');
    Open;
    while not Eof do
    begin
      cbChangeTo.Properties.Items.Add(FieldByName('Name').AsString);
      Next;
    end;    // while
    Close;
  end;    // with
end;

procedure TfrmChangeSelectedRecordSpelling.btnChangeClick(Sender: TObject);
begin
  if (cbChangeTo.Text = '') then begin
    MessageDlg('Please enter a different spelling.',MtError, [mbOK], 0);
    exit;
  end;
  //frmContractorCheck.bChangesMade:= True;

    cmdChange.CommandText:= ('UPDATE PCJobData SET Contractor = ''' +
                  HandleQuotes(cbChangeTo.Text) + ''' WHERE ID = ''' +
                  sSelectedID + '''');
    cmdChange.Execute;

  if cbChangeTo.Properties.Items.IndexOf(cbChangeTo.Text) > 0 then begin//already in the contractor table.
    cmdChange.CommandText:= ('UPDATE PCJobData SET Contractor = ''' +
                  HandleQuotes(cbChangeTo.Text) + ''' WHERE ID = ''' +
                  sSelectedID + '''');
    cmdChange.Execute;
  end else begin
    cmdChange.CommandText:= ('UPDATE PCJobData SET Contractor = ''' +
                  HandleQuotes(cbChangeTo.Text) + ''' WHERE ID = ''' +
                  sSelectedID + '''');
    cmdChange.Execute;
    cmdChange.CommandText:= ('INSERT INTO Contractor (Name, LastUpdateOn, LastUpdateBy) VALUES(''' +
                             HandleQuotes(cbChangeTo.Text) + ''',''' +
                             DateTimeToStr(Now) + ''',''' + JvComputerInfoEx1.Identification.LocalUserName + ''')');
    cmdChange.Execute;
  end;
  frmLeads.btnRefreshGrid.Click;
  frmContractorHistory.btnRefreshGrid.Click;
  MessageDlg('Contractor name successfully changed',MtInformation, [mbOK], 0);
  Self.Close;
end;

end.
