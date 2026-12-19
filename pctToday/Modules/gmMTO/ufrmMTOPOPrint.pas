unit ufrmMTOPOPrint;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, Data.DB, cxDBData,
  cxTextEdit, Datasnap.DBClient, Datasnap.Provider, cxGridLevel,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxClasses,
  cxGridCustomView, cxGrid, Vcl.StdCtrls, Vcl.ExtCtrls, Vcl.Grids, Vcl.DBGrids,
  cxCheckBox, dxmdaset, frxBarcode, frxClass, frxDBSet, dxScrollbarAnnotations,
  dxUIAClasses, frCoreClasses, System.UITypes, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmMTOPOPrint = class(TForm)
    pnlButton: TPanel;
    btnPOPrint: TButton;
    pnlMain: TPanel;
    grdPO: TcxGrid;
    tvPO: TcxGridDBTableView;
    lvPO: TcxGridLevel;
    dsMTOOrders: TDataSource;
    mPOPrint: TdxMemData;
    mPOPrintPONum: TStringField;
    mPOPrintPrint: TBooleanField;
    dsPOPrint: TDataSource;
    tvPORecId: TcxGridDBColumn;
    tvPOPONum: TcxGridDBColumn;
    tvPOPrint: TcxGridDBColumn;
    frxDBMTOPO: TfrxDBDataset;
    frxMTOPO: TfrxReport;
    qryPONumbers: TFDQuery;
    datMTOOrders: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure btnPOPrintClick(Sender: TObject);
    procedure frxMTOPOBeforePrint(Sender: TfrxReportComponent);
  private
    FMTOID: Integer;
    { Private declarations }
  public
    { Public declarations }
    property MTOID: Integer read FMTOID write FMTOID;
  end;

var
  frmMTOPOPrint: TfrmMTOPOPrint;

implementation

{$R *.dfm}

uses udmMTO;

{ TForm1 }

procedure TfrmMTOPOPrint.btnPOPrintClick(Sender: TObject);
var
  sIN: String;
begin
  datMTOOrders.Close;
  datMTOOrders.ParamByName('MTOID').Asinteger := FMTOID;
  datMTOOrders.Open;

  sIN := '';
  mPOPrint.First;
  while not mPOPrint.eof do
  begin
    if mPOPrint.FieldByName('Print').AsString = 'True' then
      sIN := sIN + QuotedStr(mPOPrint.FieldByName('PONum').AsString)+',';
    mPOPrint.Next;
  end;

  sIN := Copy(sIN,1,Length(sIN)-1);
  if Length(sIN) > 0 then
  begin
    datMTOOrders.Filter := 'PONum IN ('+sIN+')';
    datMTOOrders.Filtered := True;

    if frxMTOPO.PrepareReport then frxMTOPO.ShowPreparedReport;
    datMTOOrders.Filter := '';
    datMTOOrders.Filtered := False;
  end
  else
    MessageDlg('No PO''s Selected', mtInformation, [mbOK], 0);
end;

procedure TfrmMTOPOPrint.FormShow(Sender: TObject);
begin
  pnlMain.Enabled := FMTOID  > 0;
  btnPOPrint.Enabled := FMTOID  > 0;
  if FMTOID  > 0 then
  begin
    qryPONumbers.Close;
    qryPONumbers.ParamByName('MTOID').AsInteger := FMTOID;
    qryPONumbers.Open;

    mPOPrint.Close;
    mPOPrint.Open;

    qryPONumbers.First;
    while not qryPONumbers.eof do
    begin
      if not(mPOPrint.Locate('PONum',qryPONumbers.FieldByName('PONum').AsString,[])) then
      begin
        if Length(qryPONumbers.FieldByName('PONum').AsString) > 0 then
        begin
          mPOPrint.Insert;
          mPOPrint.FieldByName('PONum').AsString := qryPONumbers.FieldByName('PONum').AsString;
          mPOPrint.FieldByName('Print').AsBoolean := False;
          mPOPrint.Post;
        end;
      end;
      qryPONumbers.Next;
    end;
    qryPONumbers.Close;
  end
  else
  begin
    MessageDlg('No PO''s selected', mtInformation, [mbOK], 0);
  end;
end;

procedure TfrmMTOPOPrint.frxMTOPOBeforePrint(Sender: TfrxReportComponent);
begin
  if Sender is TfrxGroupFooter then
  begin
    if frxMTOPO.Engine.Freespace > 86.4 then
      frxMTOPO.Engine.CurY := frxMTOPO.Engine.PageHeight - 86.4;
  end;
end;

end.
