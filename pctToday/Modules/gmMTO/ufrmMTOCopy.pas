unit ufrmMTOCopy;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter,
  cxData, cxDataStorage, cxEdit, cxNavigator, dxDateRanges,
  dxScrollbarAnnotations, Data.DB, cxDBData, cxContainer, cxTextEdit,
  cxCheckBox, Vcl.StdCtrls, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxMemo, cxDBEdit, cxGridLevel, cxClasses, cxGridCustomView,
  cxGrid, JvExExtCtrls, JvExtComponent, JvCaptionPanel, Datasnap.DBClient,
  Datasnap.Provider, Data.Win.ADODB, System.UITypes, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmMTOCopy = class(TForm)
    dsNewMTO: TDataSource;
    dsMTOOrders: TDataSource;
    ADOCommand1: TADOCommand;
    JvCaptionPanel1: TJvCaptionPanel;
    JvCaptionPanel2: TJvCaptionPanel;
    grdItems: TcxGrid;
    tvItems: TcxGridDBTableView;
    lvItems: TcxGridLevel;
    mNotes: TcxDBMemo;
    tvItemsMTO_ID: TcxGridDBColumn;
    tvItemsID: TcxGridDBColumn;
    tvItemsPartNum: TcxGridDBColumn;
    tvItemsPartDescription: TcxGridDBColumn;
    Panel1: TPanel;
    btnCopy: TButton;
    btnClose: TButton;
    dsMTO: TDataSource;
    dsNewMTOOrders: TDataSource;
    qryMTO: TFDQuery;
    datNewMTO: TFDQuery;
    datNewMTOOrders: TFDQuery;
    qryMTOOrders: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure btnCloseClick(Sender: TObject);
    procedure btnCopyClick(Sender: TObject);
    procedure datNewMTONewRecord(DataSet: TDataSet);
    procedure datNewMTOOrdersNewRecord(DataSet: TDataSet);
  private
    FMTOID: integer;
    FUserID: String;
    FNewMTOID: integer;
    { Private declarations }
  public
    { Public declarations }
    property MTOID: integer read FMTOID write FMTOID;
    property UserID: String read FUserID write FUserID;
    property NewMTOID: integer read FNewMTOID write FNewMTOID;
  end;

var
  frmMTOCopy: TfrmMTOCopy;

implementation

{$R *.dfm}

uses udmMTO;

{ TfrmMTOCopy }

procedure TfrmMTOCopy.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmMTOCopy.btnCopyClick(Sender: TObject);
var
  i, RecIdx : integer;
  PartNum, PartDesc: String;
  SQL : String;
begin
  if tvItems.Controller.SelectedRecordCount = 0 then
  begin
    if (MessageDlg('Nothing selected to Copy.', mtConfirmation, [mbOK, mbCancel], 0) = mrOk) then
    begin
      Close;
    end;
  end
  else
  begin
    if (MessageDlg('Copy selected Items?', mtConfirmation, [mbOK, mbCancel], 0) = mrOk) then
    begin
      datNewMTO.Close;
      datNewMTO.Open;
      datNewMTO.Insert;
      datNewMTO.Post;

      datNewMTOOrders.Close;
      datNewMTOOrders.Open;

      for i := 0 to tvItems.Controller.SelectedRecordCount - 1 do
      begin
        RecIdx := tvItems.Controller.SelectedRecords[i].RecordIndex;
        PartNum := VarToStr(tvItems.DataController.GetValue(RecIdx, tvItemsPartNum.Index));
        PartDesc := VarToStr(tvItems.DataController.GetValue(RecIdx, tvItemsPartDescription.Index));
        datNewMTOOrders.Insert;
        datNewMTOOrders.FieldByName('PartNum').AsString := PartNum;
        datNewMTOOrders.FieldByName('PartDescription').AsString := PartDesc;
        datNewMTOOrders.Post;
      end;
    end;
    FNewMTOID := datNewMto.FieldByName('ID').AsInteger;
    MessageDlg('New MTO# is '+IntToStr(FNewMTOID), mtInformation, [mbOK], 0);
    datNewMTO.Close;
    datNewMTOOrders.Close;
    Close;
  end;
end;

procedure TfrmMTOCopy.datNewMTONewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('JobID').AsString := qryMTO.FieldByName('JobID').AsString;
  DataSet.FieldByName('MTO_LoggedInDate').AsDateTime := Now;
  DataSet.FieldByName('MTO_LoggedInBy').AsString := FUserID;
  DataSet.FieldByName('MTO_Stage').AsString := '1 - MTOs in Progress';
  DataSet.FieldByName('MTO_Notes').AsString := qryMTO.FieldByName('MTO_Notes').AsString;
end;

procedure TfrmMTOCopy.datNewMTOOrdersNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('MTO_ID').AsString := datNewMTO.FieldByName('ID').AsString;
end;

procedure TfrmMTOCopy.FormShow(Sender: TObject);
begin
  qryMTO.Close;
  qryMTO.ParamByName('MTOID').AsInteger := FMTOID;
  qryMTO.Open;

  qryMTOOrders.Close;
  qryMTOOrders.ParamByName('MTOID').AsInteger := FMTOID;
  qryMTOOrders.Open;
end;

end.
