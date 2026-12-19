//Title: Change Selected Record Spelling
//Used to change the spelling of the contractor from a specified record.  The
//form is called from the contractor history grid in a right click event.  This
//way, we can move a single record from one contractor to another.
unit ufrmChangeSelectedRecordSpelling;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, JvComponent, JvComputerInfoEx, ADODB, DB, cxControls,
  cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit, StdCtrls,
  cxGraphics, dxSkinsCore, cxLookAndFeels, cxLookAndFeelPainters,
  System.UITypes;

type
  TfrmChangeSelectedRecordSpelling = class(TForm)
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
    sSelectedID: String;
  end;
  
var
  frmChangeSelectedRecordSpelling: TfrmChangeSelectedRecordSpelling;

implementation

uses ufrmContractorHistory, uHandleQuotes, udmLeads, uGasBinder,
  ufrmLeads;

{$R *.dfm}

(*******************************************************************************
Function: FormShow
  Loads cbChangeTo with all the names in the Contractor table.

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmChangeSelectedRecordSpelling.FormShow(Sender: TObject);
begin
  cbChangeTo.Properties.Items.Clear;
  cbChangeTo.Clear;
  with dmLeads.qryExtraQry2 do begin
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
procedure TfrmChangeSelectedRecordSpelling.btnChangeClick(Sender: TObject);
var
  sStatement: String;
begin
  if (cbChangeTo.Text = '') then begin
    MessageDlg('Please enter a different spelling.',MtError, [mbOK], 0);
    exit;
  end;
  //frmContractorCheck.bChangesMade:= True;

    sStatement:= ('UPDATE PCJobData SET Contractor = ''' +
                  HandleQuotes(cbChangeTo.Text) + ''' WHERE ID = ''' +
                  sSelectedID + '''');
    //dmLeads.dbMPCS.Execute(sStatement, nil, False, Cursor);
    with dmLeads.ADOCommand1 do begin //dbMPCS.Execute(sStatement, nil, False, Cursor);
      CommandText:= sStatement;
      Execute;
    end;

  if cbChangeTo.Properties.Items.IndexOf(cbChangeTo.Text) > 0 then begin//already in the contractor table.
    sStatement:= ('UPDATE PCJobData SET Contractor = ''' +
                  HandleQuotes(cbChangeTo.Text) + ''' WHERE ID = ''' +
                  sSelectedID + '''');
    //dmLeads.dbMPCS.Execute(sStatement, nil, False, Cursor);
    with dmLeads.ADOCommand1 do begin //dbMPCS.Execute(sStatement, nil, False, Cursor);
      CommandText:= sStatement;
      Execute;
    end;
  end else begin
    sStatement:= ('UPDATE PCJobData SET Contractor = ''' +
                  HandleQuotes(cbChangeTo.Text) + ''' WHERE ID = ''' +
                  sSelectedID + '''');
    //dmLeads.dbMPCS.Execute(sStatement, nil, False, Cursor);
    with dmLeads.ADOCommand1 do begin //dbMPCS.Execute(sStatement, nil, False, Cursor);
      CommandText:= sStatement;
      Execute;
    end;
    sStatement:= ('INSERT INTO Contractor (Name, LastUpdateOn, LastUpdateBy) VALUES(''' +
                             HandleQuotes(cbChangeTo.Text) + ''',''' +
                             DateTimeToStr(Now) + ''',''' + GASBinder.UserID + ''')');
    //dmLeads.dbMPCS.Execute(sStatement, nil, False, Cursor);
    with dmLeads.ADOCommand1 do begin //dbMPCS.Execute(sStatement, nil, False, Cursor);
      CommandText:= sStatement;
      Execute;
    end;
  end;
  frmLeads.btnRefreshGrid.Click;
  frmContractorHistory.btnRefreshGrid.Click;
  MessageDlg('Contractor name successfully changed',MtInformation, [mbOK], 0);
  Self.Close;
end;

end.
