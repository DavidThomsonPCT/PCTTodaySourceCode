unit ufrmPickUpForm;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.StdCtrls, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent, JvCaptionPanel,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxContainer, cxTextEdit, cxCurrencyEdit, cxButtonEdit, dxmdaset, frxClass,
  frxDBSet;

type
  TfrmPickUpForm = class(TForm)
    pnlSearch: TJvCaptionPanel;
    Panel1: TPanel;
    Label1: TLabel;
    Label2: TLabel;
    tvSearch: TcxGridDBTableView;
    lvSearch: TcxGridLevel;
    grdSearch: TcxGrid;
    qrySearch: TFDQuery;
    dsSearch: TDataSource;
    edtJobNum: TcxCurrencyEdit;
    edtPONum: TcxCurrencyEdit;
    tvSearchID: TcxGridDBColumn;
    tvSearchPO_Num: TcxGridDBColumn;
    tvSearchModelNumber: TcxGridDBColumn;
    tvSearchOrderQuantity: TcxGridDBColumn;
    tvSearchBrand: TcxGridDBColumn;
    tvSearchRoom: TcxGridDBColumn;
    tvSearchPartDescription: TcxGridDBColumn;
    tvSearchJobNum: TcxGridDBColumn;
    tvSearchPart: TcxGridDBColumn;
    tvSearchJob_Name: TcxGridDBColumn;
    tvSearchVendor: TcxGridDBColumn;
    tvSearchbtnAdd: TcxGridDBColumn;
    Panel2: TPanel;
    btnPrint: TButton;
    pnlPickUp: TJvCaptionPanel;
    grdPickUp: TcxGrid;
    tvPickUp: TcxGridDBTableView;
    cxGridDBColumn1: TcxGridDBColumn;
    cxGridDBColumn2: TcxGridDBColumn;
    cxGridDBColumn3: TcxGridDBColumn;
    cxGridDBColumn4: TcxGridDBColumn;
    cxGridDBColumn5: TcxGridDBColumn;
    cxGridDBColumn6: TcxGridDBColumn;
    cxGridDBColumn7: TcxGridDBColumn;
    cxGridDBColumn8: TcxGridDBColumn;
    cxGridDBColumn9: TcxGridDBColumn;
    cxGridDBColumn10: TcxGridDBColumn;
    cxGridDBColumn11: TcxGridDBColumn;
    cxGridDBColumn12: TcxGridDBColumn;
    lvPickUp: TcxGridLevel;
    mPickUp: TdxMemData;
    dsPickUp: TDataSource;
    frxReport1: TfrxReport;
    FDQuery1: TFDQuery;
    frxDBDataset1: TfrxDBDataset;
    mPickUpID: TIntegerField;
    mPickUpPO_Num: TIntegerField;
    mPickUpVendor: TStringField;
    mPickUpJobNum: TIntegerField;
    mPickUpPart: TStringField;
    mPickUpJob_Name: TStringField;
    mPickUpRoom: TStringField;
    mPickUpBrand: TStringField;
    mPickUpModelNumber: TStringField;
    mPickUpPartDescription: TStringField;
    mPickUpOrderQuantity: TIntegerField;
    btnClear: TButton;
    procedure edtJobNumKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure tvSearchbtnAddPropertiesButtonClick(Sender: TObject;
      AButtonIndex: Integer);
    procedure FormShow(Sender: TObject);
    procedure btnPrintClick(Sender: TObject);
    procedure btnClearClick(Sender: TObject);
  private
    procedure GetData;
    procedure GetPickUps(const aID: integer);
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPickUpForm: TfrmPickUpForm;

implementation

{$R *.dfm}

uses udmApplianceInventory;

procedure TfrmPickUpForm.btnClearClick(Sender: TObject);
begin
  mPickUp.Close;
end;

procedure TfrmPickUpForm.btnPrintClick(Sender: TObject);
begin
  if mPickUp.RecordCount > 0 then
  begin
    if frxReport1.PrepareReport then frxReport1.ShowPreparedReport;
  end
  else
  begin
    if (MessageDlg('Nothing to Print.'+#13+#10+'Print blank form?', mtWarning, [mbYes, mbNo], 0) = mrYes) then
      if frxReport1.PrepareReport then frxReport1.ShowPreparedReport;
  end;
end;

procedure TfrmPickUpForm.edtJobNumKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    GetData;
  end;
end;

procedure TfrmPickUpForm.FormShow(Sender: TObject);
begin
// Clone qrySearch
//  mPickUp.CopyFromDataSet(qrySearch);
//  mPickUp.Close;
end;

procedure TfrmPickUpForm.GetData;
begin
  qrySearch.Close;
  qrySearch.ParamByName('JobNum').AsInteger := Round(edtJobNum.Value);
  qrySearch.ParamByName('PONum').AsInteger := Round(edtPONum.Value);
  qrySearch.Open();
end;

procedure TfrmPickUpForm.GetPickUps(const aID: integer);
begin
  if not(mPickUp.Active) then mPickUp.Open;

  qrySearch.DisableControls;
  qrySearch.Filter := 'ID = '+IntToStr(aID);
  qrySearch.Filtered := True;
  while not qrySearch.eof do
  begin
    if not(mPickUp.Locate('ID',aID,[])) then
    begin
      mPickUp.Insert;
      mPickUp.FieldByName('ID').AsInteger := qrySearch.FieldByName('ID').AsInteger;
      mPickUp.FieldByName('PO_Num').AsInteger := qrySearch.FieldByName('PO_Num').AsInteger;
      mPickUp.FieldByName('JobNum').AsInteger := qrySearch.FieldByName('JobNum').AsInteger;
      mPickUp.FieldByName('OrderQuantity').AsInteger := qrySearch.FieldByName('OrderQuantity').AsInteger;
      mPickUp.FieldByName('Vendor').AsString := qrySearch.FieldByName('Vendor').AsString;
      mPickUp.FieldByName('Part').AsString := qrySearch.FieldByName('Part').AsString;
      mPickUp.FieldByName('Job_Name').AsString := qrySearch.FieldByName('Job_Name').AsString;
      mPickUp.FieldByName('Room').AsString := qrySearch.FieldByName('Room').AsString;
      mPickUp.FieldByName('Brand').AsString := qrySearch.FieldByName('Brand').AsString;
      mPickUp.FieldByName('ModelNumber').AsString := qrySearch.FieldByName('ModelNumber').AsString;
      mPickUp.FieldByName('PartDescription').AsString := qrySearch.FieldByName('PartDescription').AsString;
      mPickUp.Post;
    end;
    qrySearch.Next;
  end;
  qrySearch.Filtered := False;
  qrySearch.First;
  qrySearch.EnableControls;
end;

procedure TfrmPickUpForm.tvSearchbtnAddPropertiesButtonClick(Sender: TObject;
  AButtonIndex: Integer);
var
  iRecordID: Integer;
  iID: Integer;
begin
  if tvSearch.Controller.SelectedRecordCount < 1 then exit;
  iRecordID := tvSearch.Controller.SelectedRecords[0].RecordIndex;
  iID := StrToIntDef(VarToStr(tvSearch.DataController.GetValue(iRecordID, tvSearchID.Index)),0);
  GetPickUps(iID);
  qrySearch.Locate('ID',iId,[]);
end;

end.
