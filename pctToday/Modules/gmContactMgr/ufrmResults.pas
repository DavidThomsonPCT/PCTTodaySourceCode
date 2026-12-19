unit ufrmResults;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, uPCTSecureForm, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, cxStyles, dxSkinsCore,
  dxSkinscxPCPainter, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, DB, cxDBData, cxGridLevel, cxClasses,
  cxControls, cxGridCustomView, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGrid, cxTextEdit, cxLookAndFeels, cxLookAndFeelPainters,
  cxNavigator, dxDateRanges;

type
  TfrmResults = class(TPCTSecureForm)
    cxGrid1DBTableView1: TcxGridDBTableView;
    cxGrid1Level1: TcxGridLevel;
    cxGrid1: TcxGrid;
    cxGrid1DBTableView1ID: TcxGridDBColumn;
    cxGrid1DBTableView1Company_Name: TcxGridDBColumn;
    cxGrid1DBTableView1Name: TcxGridDBColumn;
    cxGrid1DBTableView1Title: TcxGridDBColumn;
    cxGrid1DBTableView1Phone: TcxGridDBColumn;
    cxGrid1DBTableView1Phone_ext: TcxGridDBColumn;
    cxGrid1DBTableView1Cell: TcxGridDBColumn;
    cxGrid1DBTableView1Fax: TcxGridDBColumn;
    cxGrid1DBTableView1Email: TcxGridDBColumn;
    cxGrid1DBTableView1Street_Number: TcxGridDBColumn;
    cxGrid1DBTableView1Street_Name: TcxGridDBColumn;
    cxGrid1DBTableView1City: TcxGridDBColumn;
    cxGrid1DBTableView1Zip: TcxGridDBColumn;
    cxGrid1DBTableView1Assigned_Sales_Person: TcxGridDBColumn;
    cxGrid1DBTableView1Login_Date: TcxGridDBColumn;
    cxGrid1DBTableView1Login_By: TcxGridDBColumn;
    cxGrid1DBTableView1Contact_Type: TcxGridDBColumn;
    cxGrid1DBTableView1Address2: TcxGridDBColumn;
    cxGrid1DBTableView1NextFollowUp: TcxGridDBColumn;
    cxGrid1DBTableView1State: TcxGridDBColumn;
    cxGrid1DBTableView1Comments: TcxGridDBColumn;
    cxGrid1DBTableView1AddReturnDate: TcxGridDBColumn;
    cxGrid1DBTableView1AddFixDate: TcxGridDBColumn;
    cxGrid1DBTableView1CloseDate: TcxGridDBColumn;
    cxGrid1DBTableView1CloseBy: TcxGridDBColumn;
    cxGrid1DBTableView1Last_Update_On: TcxGridDBColumn;
    cxGrid1DBTableView1Last_Update_By: TcxGridDBColumn;
    procedure FormCreate(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmResults: TfrmResults;

implementation
uses udmContactMgr;
{$R *.dfm}


procedure TfrmResults.FormCreate(Sender: TObject);
begin
  FormRev := '0.9';
  inherited;
  WindowState := wsMaximized;
end;


procedure TfrmResults.FormShow(Sender: TObject);
begin
  inherited;
  //
end;

procedure TfrmResults.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  inherited;
  Action := caFree;
end;

end.
