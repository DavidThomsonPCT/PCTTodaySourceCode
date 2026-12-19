unit ufrmAccountingContacts;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxTextEdit, cxHyperLinkEdit, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, Data.Win.ADODB, ShellApi, udmAccounting;

type
  TfrmAccountingContacts = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    qryJobContacts: TADODataSet;
    dsJobContacts: TDataSource;
    grdJobContacts: TcxGrid;
    tvJobContacts: TcxGridDBTableView;
    tvJobContactsJobID: TcxGridDBColumn;
    tvJobContactsID: TcxGridDBColumn;
    tvJobContactsRoleType: TcxGridDBColumn;
    tvJobContactsFirst_Name: TcxGridDBColumn;
    tvJobContactsLast_Name: TcxGridDBColumn;
    tvJobContactsPhone: TcxGridDBColumn;
    tvJobContactsCell: TcxGridDBColumn;
    tvJobContactsEmail: TcxGridDBColumn;
    tvJobContactsName: TcxGridDBColumn;
    tvJobContactsTitle: TcxGridDBColumn;
    tvJobContactsSort: TcxGridDBColumn;
    lvJobContacts: TcxGridLevel;
    procedure tvJobContactsEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure tvJobContactsMouseDown(Sender: TObject; Button: TMouseButton;
      Shift: TShiftState; X, Y: Integer);
  private
    FJobID: integer;
    FdmAccounting: TdmAccounting;
    procedure SetJobID(const Value: integer);
    { Private declarations }
  public
    { Public declarations }
    property JobID: integer read FJobID write SetJobID;
    property dmAccounting: TdmAccounting read FdmAccounting write FdmAccounting;
  end;

var
  frmAccountingContacts: TfrmAccountingContacts;

implementation

{$R *.dfm}


procedure TfrmAccountingContacts.FormShow(Sender: TObject);
begin
  qryJobContacts.Close;
  qryJobContacts.Parameters.ParamByName('JobID').Value := FJobID;
  qryJobContacts.Open;
end;

procedure TfrmAccountingContacts.SetJobID(const Value: integer);
begin
  FJobID := Value;
end;

procedure TfrmAccountingContacts.tvJobContactsEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmAccountingContacts.tvJobContactsMouseDown(Sender: TObject;
  Button: TMouseButton; Shift: TShiftState; X, Y: Integer);
var
  HitTest: TcxCustomGridHitTest;
  S: String;
begin
  if Button = mbLeft then
  begin
    HitTest := TcxGridDBTableView(TcxgridSite(Sender).GridView).ViewInfo.GetHitTest(X,Y);
    if (HitTest.HitTestCode = htCell) and
      (TcxGridRecordCellHitTest(HitTest).Item.PropertiesClass = TcxHyperLinkEditProperties) then
    begin
      S := trim(VarToStr(TcxGridRecordCellHitTest(HitTest).GridRecord.Values[TcxgridRecordCellHitTest(hitTest).Item.Index]));
      S := 'mailto:'+S;
    end;
    ShellExecute(Handle, PChar('open'), PChar(S),nil,nil,0);

  end;
end;

end.
