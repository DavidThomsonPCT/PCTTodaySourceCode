//Title: Change Orphan Spelling
//Used to change the spelling of an orphan contractor so that it matches the
//spelling of a contractor in the Contractor table.  Changes are made globally
//to all instances of the incorrect spelling.
unit ufrmChangeOrphanSpelling;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, JvComponent, JvComputerInfoEx, ADODB, DB, StdCtrls, cxGraphics,
  dxSkinsCore, cxLookAndFeels, cxLookAndFeelPainters;

type
  TfrmChangeOrphanSpelling = class(TForm)
    lblChngTo: TLabel;
    lblCurrSpelling: TLabel;
    edtCurrentSpelling: TEdit;
    btnChange: TButton;
    btnCancel: TButton;
    cbChangeTo: TcxComboBox;
    procedure FormShow(Sender: TObject);
    procedure btnChangeClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmChangeOrphanSpelling: TfrmChangeOrphanSpelling;

implementation

{$R *.dfm}

uses
  ufrmCheckContractors, uHandleQuotes, udmLeads, uGasBinder;

(*******************************************************************************
Function: FormShow
  Loads cbChangeTo with all the names in the Contractor table.

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmChangeOrphanSpelling.FormShow(Sender: TObject);
var
  slTempSL: TStringList;
begin
  try
    cbChangeTo.Properties.Items.Clear;
    cbChangeTo.Clear;
    slTempSL:= TStringList.Create;
    slTempSL.Text:= dmLeads.qryExtraQry2.SQL.Text;
    with dmLeads.qryExtraQry2 do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT DISTINCT Name FROM Contractor');
      Open;
      while not Eof do begin
        cbChangeTo.Properties.Items.Add(FieldByName('Name').AsString);
        Next;
      end;    // while
      Close;
      SQL.Text:= slTempSL.Text;
      Open;
    end;    // with
  finally
  	// free resources
    FreeAndNil(slTempSL);
  end;  // try/finally
end;

(*******************************************************************************
Function: btnChangeClick
  Makes sure input is valid then asks the user if they really want to make the
  change.  If so, all records within all appropriate tables are updated to
  reflect the changed spelling.

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmChangeOrphanSpelling.btnChangeClick(Sender: TObject);
var
  sStatement: String;
  Cursor: Pointer;
begin
  if (cbChangeTo.Text = '') or (cbChangeTo.Text = edtCurrentSpelling.Text) then begin
    MessageDlg('Please enter a different spelling.',MtError, [mbOK], 0);
    exit;
  end;
  frmContractorCheck.bChangesMade:= True;
  if cbChangeTo.Properties.Items.IndexOf(cbChangeTo.Text) > 0 then begin//already in the contractor table.
    sStatement:= ('UPDATE PCJobData SET Contractor = ''' +
                  HandleQuotes(cbChangeTo.Text) + ''' WHERE Contractor = ''' +
                  HandleQuotes(edtCurrentSpelling.Text) + '''');
    //dmLeads.dbMPCS.Execute(sStatement, nil, False, Cursor);
    with dmLeads.ADOCommand1 do begin
      CommandText:= sStatement;
      Execute;
    end;
  end else begin
    sStatement:= ('UPDATE PCJobData SET Contractor = ''' +
                  HandleQuotes(cbChangeTo.Text) + ''' WHERE Contractor = ''' +
                  HandleQuotes(edtCurrentSpelling.Text) + '''');
    //dmLeads.dbMPCS.Execute(sStatement, nil, False, Cursor);
    with dmLeads.ADOCommand1 do begin
      CommandText:= sStatement;
      Execute;
    end;
    sStatement:= ('INSERT INTO Contractor (Name, LastUpdateOn, LastUpdateBy) VALUES(''' +
                             HandleQuotes(cbChangeTo.Text) + ''',''' +
                             DateTimeToStr(Now) + ''',''' + GASBinder.UserID + ''')');
    //dmLeads.dbMPCS.Execute(sStatement, nil, False, Cursor);
    with dmLeads.ADOCommand1 do begin 
      CommandText:= sStatement;
      Execute;
    end;
  end;
  frmContractorCheck.btnRefreshGrid.Click;
  MessageDlg('Contractor name successfully changed',MtInformation, [mbOK], 0);
  Self.Close;
end;

end.
