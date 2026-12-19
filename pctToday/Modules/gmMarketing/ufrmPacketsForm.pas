unit ufrmPacketsForm;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, dxSkinsCore,
  cxLookAndFeelPainters, StdCtrls,
  cxButtons, cxLabel, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxCalendar, uGasBinder, cxStyles,
  dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter, cxData,
  cxDataStorage, DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  cxLookAndFeels, dxCore, cxDateUtils, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Vcl.AppEvnts;

type
  TfrmPacketsForm = class(TPCTSecureForm)
    Panel1: TPanel;
    dbLastSent: TcxDateEdit;
    lblFrom: TcxLabel;
    btnCancel: TcxButton;
    btnOK: TcxButton;
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1ID: TcxGridDBColumn;
    cxGrid1DBTableView1LastSent: TcxGridDBColumn;
    cxGrid1DBTableView1LastSentBy: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure btnOKClick(Sender: TObject);
    procedure btnCancelClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
    sContactID, sContractor : String;
  end;

var
  frmPacketsForm: TfrmPacketsForm;

implementation
uses udmMarketing;
{$R *.dfm}

procedure TfrmPacketsForm.btnCancelClick(Sender: TObject);
begin
  inherited;
  Close;
end;

procedure TfrmPacketsForm.btnOKClick(Sender: TObject);
begin
  inherited;
  with dmMarketing.qrySendPacket do begin
       Close;
       Sql.Clear;
       Sql.Add('SELECT * FROM Leads_Contacts WHERE ID = ''' + sContactID + ''' ');
       Open;
       Edit;
//       FieldValues['ID'] := sContactID;
       FieldValues['LastSent'] :=  dbLastSent.Date;
       FieldValues['LastSentBy'] := gasBinder.UserID;
       Post;
      end;


     with dmMarketing.qryPacketHistory do begin
 //      end;
       Insert;
       FieldValues['LastSent'] :=  dbLastSent.Date;
       FieldValues['LastSentBy'] := gasBinder.UserID;
       FieldValues['ContactID'] := sContactID;
       Post;
  end;
  frmPacketsForm.Close;
end;

procedure TfrmPacketsForm.FormCreate(Sender: TObject);
begin
  Formrev := '0.0b';
  inherited;

end;

procedure TfrmPacketsForm.FormShow(Sender: TObject);
begin
  inherited;
//  frmPacketsForm.Caption := 'Send Marketing Packet: ' + sContractor;
  dmMarketing.qrySendPacket.Open;
  dmMarketing.qryPacketHistory.Open;
  with dmMarketing.qryHistory do begin
    Close;
    Sql.Clear;
    Sql.Add('SELECT * FROM MarketingPacket_History WHERE ContactID = ''' + sContactID + ''' ORDER BY LastSent DESC');
    Open;
  end;

end;

end.
