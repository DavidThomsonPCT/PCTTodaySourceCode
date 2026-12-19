unit ufrmNewContact;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, cxButtons, cxLabel, Mask, DBCtrls, cxMaskEdit,
  cxDropDownEdit, cxDBEdit, cxControls, cxContainer, cxEdit, cxTextEdit,
  DB, ADODB, dxSkinsCore, dxSkinsDefaultPainters, cxGraphics, Menus,
  cxLookAndFeelPainters;

type
  TfrmNewContact = class(TForm)
    lblContactName: TLabel;
    edTitle: TcxDBTextEdit;
    lblTitle: TLabel;
    cbAssignedSalesPerson: TcxDBComboBox;
    lblAssignedSalesPerson: TLabel;
    edContactName: TcxDBTextEdit;
    lblNewContact: TcxLabel;
    btnOK: TcxButton;
    btnCancel: TcxButton;
    qryContractorInfo: TADOQuery;
    procedure FormShow(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmNewContact: TfrmNewContact;

implementation

{$R *.dfm}

uses
  ufrmTPDataEntry, uHandleQuotes, ufrmNJLDataEntry, udmLeads;

procedure TfrmNewContact.FormShow(Sender: TObject);
begin

  cbAssignedSalesPerson.Properties.Items:= frmTPDataEntry.cbAssignedSalesPerson.Properties.Items;

  edContactName.SetFocus;
end;

procedure TfrmNewContact.btnOKClick(Sender: TObject);
begin
  if edContactName.Text = '' then
    exit
  else if edTitle.Text = '' then
    exit
  else if cbAssignedSalesPerson.Text = '' then
    exit;
  with dmLeads.qryContactDetail do begin
    //if State = dsInsert then
    FieldValues['Contact_Type']:= frmTPDataEntry.sContactType;
    FieldValues['Login_Date']:= Now;
    if UpperCase(frmTPDataEntry.sContactType) = 'CONTRACTOR' then begin
      with qryContractorInfo do begin
        Close;
        SQL.Clear;
        SQL.Add('SELECT * FROM Contractor WHERE Name = ''' +
                HandleQuotes(frmTPDataEntry.sCompanyName) + '''');
        Open;
      end;    // with
      FieldValues['Company_Name']  := frmTPDataEntry.sCompanyName;
      FieldValues['Street_Number'] := qryContractorInfo.FieldByName('Street_Number').AsString;
      FieldValues['Street_Name']   := qryContractorInfo.FieldByName('Street_Name').AsString;
      FieldValues['Address2']      := qryContractorInfo.FieldByName('Address2').AsString;
      FieldValues['City']          := qryContractorInfo.FieldByName('City').AsString;
      FieldValues['Zip']           := qryContractorInfo.FieldByName('Zip').AsString;
      FieldValues['State']         := qryContractorInfo.FieldByName('State').AsString;
    end 
    else if UpperCase(frmTPDataEntry.sContactType) = 'NEW LEAD' then begin
      FieldValues['Lead_Number']   := dmLeads.qryNewJobLeads.FieldValues['Lead_Number'];
    end 
    else if UpperCase(frmTPDataEntry.sContactType) = 'JOB' then begin
      FieldValues['Lead_Number']   := frmTPDataEntry.fJobID;
    end;
    //Post;
    frmTPDataEntry.btnPost.Click;

  end;    // with
  ModalResult:= mrOK;
end;

end.
