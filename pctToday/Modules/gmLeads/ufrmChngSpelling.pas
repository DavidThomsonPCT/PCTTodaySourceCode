//Title: Change Contractor Spelling
// Used to change the spelling of a contractor.  Changes are cascaded globally to
// all records containing the current spelling.
unit ufrmChngSpelling;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, DB, ADODB, StdCtrls, StrUtils, JvComponent, JvComputerInfoEx,
  cxControls, cxContainer, cxEdit, cxTextEdit, cxMaskEdit, cxDropDownEdit,
  cxGraphics, dxSkinsCore, cxLookAndFeels, cxLookAndFeelPainters;

type
  TfrmChangeContSpelling = class(TForm)
    edtCurrentSpelling: TEdit;
    lblCurrSpelling: TLabel;
    lblChngTo: TLabel;
    btnChange: TButton;
    btnCancel: TButton;
    cbChangeTo: TcxComboBox;
    procedure btnChangeClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure edtCurrentSpellingKeyUp(Sender: TObject; var Key: Word;
      Shift: TShiftState);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
    stField,
    stTable: String;
    pCurrentContractor: PString;
  public
    { Public declarations }
    procedure LoadForm(stCurrentSpelling, stSentField, stSentTable: String; pSentContractor: PString);
  end;

var
  frmChangeContSpelling: TfrmChangeContSpelling;
  
implementation

uses
  uHandleQuotes, ufrmSimilarItems, uStrSimilar, udmLeads, uGasBinder;

{$R *.dfm}

(*******************************************************************************
Function: LoadForm
  Loads edtCurrentSpelling with the current spelling of the sent contractor.
  Also loads stField with stSentField, and stTable with stSentTable.
  pCurrentContractor is loaded with pSentContractor.

Parameters:
  stCurrentSpelling, stSentField, stSentTable: String; pSentContractor: PString

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmChangeContSpelling.LoadForm(stCurrentSpelling, stSentField,
    stSentTable: String; pSentContractor: PString);
begin
  edtCurrentSpelling.Text:= stCurrentSpelling;
  stField:= stSentField;
  stTable:= stSentTable;
  pCurrentContractor:= pSentContractor;
end;

(*******************************************************************************
Function: btnChangeClick
  Makes sure input is valid then asks the user if they really want to make the
  change.  If so, all records within all appropriate tables are updated to
  reflect the changed spelling.  A log file is then updated, located at
  \\pctshare\pcti$\Applications\ContractorSpellingChangeLog.txt

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmChangeContSpelling.btnChangeClick(Sender: TObject);
var
  slstTables, slstLogfile: TStringList;
  i: Integer;
  LogFile: TextFile;
  sLogFilename: String;
  bRemoveEntry: Boolean;
  sStatement: String;
  Cursor: Pointer;
begin
  bRemoveEntry:= False;
  // validate new spelling
  if (cbChangeTo.Text = '') or (cbChangeTo.Text = edtCurrentSpelling.Text)then begin
    messagedlg('Please enter a different spelling.', mtError, [mbOK],0);
  end 
  // begin the change
  else begin
    slstLogfile:= TStringList.Create;
    screen.Cursor:= crSQLWait;
    with dmLeads.qryExtraQry do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT ' + stField + ' FROM ' + stTable + ' WHERE ' + stField + ' = ''' + HandleQuotes(cbChangeTo.Text) + '''');
      Open;
      First;
      // check for existing name... if exists, ask if user wants to merge
      if not Eof then begin
        if FieldByName(stField).AsString = cbChangeTo.Text then begin
          if MessageDlg('This name already exists in the database.  Would you like to'
                      + ' merge these names?', mtConfirmation, [mbYes, mbNo],0) = mrNo then begin
            Screen.Cursor:= crArrow;
            exit;
          end;
          if MessageDlg('Are you sure you want to merge ''' + HandleQuotes(edtCurrentSpelling.Text) +
                      ''' with ''' + HandleQuotes(cbChangeTo.Text) + '''?  All job records will be ' +
                      'updated.  This operation cannot be undone.', mtConfirmation,
                      [mbYes, mbNo],0) = mrNo then begin
            Screen.Cursor:= crArrow;
            exit;
          end;
          bRemoveEntry:= True;
        end;
      end;
      
      slstLogfile.Clear;
      slstLogfile.Add('Changed ''' + HandleQuotes(edtCurrentSpelling.Text) + ''' to ''' + HandleQuotes(cbChangeTo.Text)
                      + ''' by ' + GASBinder.UserID + ' on ' + DateTimeToStr(Now));
      if bRemoveEntry then
        slstLogfile.Add('Removed ''' + edtCurrentSpelling.Text);

      slstTables:= TStringList.Create;    // List of all the tables that must
      slstTables.Clear;                   // be updated
      slstTables.Add('PcJobData');
      slstTables.Add('Leads_NewJobLeads');
      slstTables.Add('Leads_FollowUp');
      slstTables.Add('Leads_Contacts');
      slstTables.Add('Leads_ForcastLog');
      for I := 0 to slstTables.Count - 1 do begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT * FROM ' + slstTables[i] + ' WHERE Contractor = '''
                + HandleQuotes(edtCurrentSpelling.Text) + '''');
        if slstTables[I] = 'Leads_Contacts' then begin
          SQL.Clear;
          SQL.Add('SELECT * FROM ' + slstTables[i] + ' WHERE Company_Name = '''
                + HandleQuotes(edtCurrentSpelling.Text) + '''');
        end;
        Open;
        First;
        if not Eof then begin
          slstLogfile.Add('   Updated ' + slstTables[i] + ' table');
          sStatement:= ('UPDATE ' + slstTables[i] + ' SET Contractor = ''' +
                  HandleQuotes(cbChangeTo.Text) + ''' WHERE Contractor = ''' +
                  HandleQuotes(edtCurrentSpelling.Text) + '''');

          if slstTables[I] = 'Leads_Contacts' then
            sStatement:= ('UPDATE ' + slstTables[i] + ' SET Company_Name = ''' +
                  HandleQuotes(cbChangeTo.Text) + ''' WHERE Company_Name = ''' +
                  HandleQuotes(edtCurrentSpelling.Text) + '''');
          with dmLeads.ADOCommand1 do begin 
            CommandText:= sStatement;
            Execute;
          end;
        end;  // if
      end;    // for
      slstLogfile.Add('   Updated Contractor table');

      if bRemoveEntry then begin  //merging records, delete the old name
        sStatement:= ('DELETE FROM Contractor WHERE Name = ''' +
                                HandleQuotes(edtCurrentSpelling.Text) + '''');
        with dmLeads.ADOCommand1 do begin 
          CommandText:= sStatement;
          Execute;
        end;
      end else begin   //change the old name to something new
        sStatement:= ('UPDATE Contractor SET Name = ''' +
                HandleQuotes(cbChangeTo.Text) + ''' WHERE Name = ''' +
                HandleQuotes(edtCurrentSpelling.Text) + '''');
        with dmLeads.ADOCommand1 do begin 
          CommandText:= sStatement;
          Execute;
        end;
      end;
        
    end; // with

    // update logfile
    sLogFilename := '\\' + gasBinder.sAppServerName + '\pcti$\Applications\LogFiles\ContractorSpellingChangeLog.log'; 
    AssignFile(LogFile,sLogFilename);
    Append(LogFile);
    for I := 0 to slstLogfile.Count - 1 do    // Iterate    
      Writeln(LogFile, slstLogfile[i]);

    Writeln(LogFile, '');
    CloseFile(LogFile);

    with dmLeads.qryExtraQry do begin
      Close;
      SQL.Clear;
      SQL.Add('SELECT * FROM Contractor WHERE Name = ''' + HandleQuotes(cbChangeTo.Text) + '''');
      Open;
      Edit;
      FieldValues['LastUpdateOn']:= Now;
      FieldValues['LastUpdateBy']:= gasbinder.UserID;
      Post;
      Close;
    end;    // with

    slstLogfile.Free;
    slstTables.Free;
    pCurrentContractor^:= cbChangeTo.Text;
    Screen.Cursor:= crArrow;
    MessageDlg('Contractor name successfully changed.', mtInformation, [mbOK], 0);
    ModalResult:= mrOK;
  end;
end;

(*******************************************************************************
Function: FormClose
  clears edtCurrentSpelling and closes qryChange.

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmChangeContSpelling.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  edtCurrentSpelling.Clear;
  dmLeads.qryExtraQry.Close;
end;

(*******************************************************************************
Function: edtCurrentSpellingKeyUp
  Checks to see if key is escape key (only within edtCurrentSpelling).  If so,
  closes the form.

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmChangeContSpelling.edtCurrentSpellingKeyUp(Sender: TObject;
  var Key: Word; Shift: TShiftState);
begin
  if Key = 27 then // key is escape key
    Close;
end;

(*******************************************************************************
Function: FormShow
  sets focus to edtCurrentSpelling and Loads cbChangeTo with all names within
  the Contractor table.

Parameters:
  none

Returns:
  none

See Also:
*******************************************************************************)
procedure TfrmChangeContSpelling.FormShow(Sender: TObject);
begin
  edtCurrentSpelling.SetFocus;
  cbChangeTo.Properties.Items.Clear;
  cbChangeTo.Clear;
  with dmLeads.qryExtraQry do begin
    Close;
    SQL.Clear;
    SQL.Add('SELECT DISTINCT Name FROM Contractor');
    Open;
    while not Eof do
    begin
      cbChangeTo.Properties.Items.Add(Fields[0].AsString);
      Next;
    end;    // while
    Close;
  end;    // with
end;

end.
