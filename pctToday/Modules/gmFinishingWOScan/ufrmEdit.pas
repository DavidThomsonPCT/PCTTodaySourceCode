unit ufrmEdit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls, cxGraphics,
  cxControls, cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit,
  cxCurrencyEdit, cxTextEdit, dxUIAClasses, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client, Vcl.Menus, cxButtons,
  cxMemo, cxDBEdit, cxMaskEdit, cxDropDownEdit, cxCalendar, System.UITypes,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, System.StrUtils;

type
  TfrmEdit = class(TForm)
    Panel2: TPanel;
    datWOItem: TFDQuery;
    dsWOItem: TDataSource;
    edtFinishDate: TcxDBDateEdit;
    Label2: TLabel;
    mFinishNotes: TcxDBMemo;
    Label3: TLabel;
    btnSave: TcxButton;
    brtnCancel: TcxButton;
    pnlJobInfo: TJvCaptionPanel;
    qryJobInfo: TFDQuery;
    dsJobInfo: TDataSource;
    Label4: TLabel;
    edtJobNum: TcxDBCurrencyEdit;
    Label5: TLabel;
    Label6: TLabel;
    edtCommittedDeliveryDate: TcxDBDateEdit;
    Label7: TLabel;
    edtCategory: TcxDBTextEdit;
    cxDBMemo1: TcxDBMemo;
    Label8: TLabel;
    lbShippedQty: TLabel;
    edtQuantity: TcxDBCurrencyEdit;
    Label1: TLabel;
    edtID: TcxDBCurrencyEdit;
    Label9: TLabel;
    edtMfgDate: TcxDBDateEdit;
    edtPart: TcxDBTextEdit;
    procedure FormShow(Sender: TObject);
    procedure btnSaveClick(Sender: TObject);
    procedure brtnCancelClick(Sender: TObject);
    procedure datWOItemBeforePost(DataSet: TDataSet);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure qryJobInfoAfterOpen(DataSet: TDataSet);
  private
    FBarCode: integer;
    { Private declarations }
  public
    { Public declarations }
    property BarCode: integer read FBarCode write FBarCode;
  end;

var
  frmEdit: TfrmEdit;

implementation

{$R *.dfm}

uses udmFinishingWOScan;

{ TfrmEdit }

procedure TfrmEdit.brtnCancelClick(Sender: TObject);
begin
  datWOItem.Cancel;
  Close;
end;

procedure TfrmEdit.btnSaveClick(Sender: TObject);
begin
  if datWOItem.State in [dsInsert, dsEdit] then datWOItem.Post;
  Close;
end;

procedure TfrmEdit.datWOItemBeforePost(DataSet: TDataSet);
begin
  DataSet.FieldByName('FinishDate').AsDateTime := Now;
end;

procedure TfrmEdit.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datWOItem.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datWOItem.Post
    else
      datWOItem.Cancel;
  end;
end;

procedure TfrmEdit.FormShow(Sender: TObject);
begin
  qryJobInfo.Close;
  qryJobInfo.ParamByName('BarCode').AsInteger := FBarCode;
  qryJobInfo.Open();

  datWOItem.Close;
  datWOItem.ParamByName('BarCode').AsInteger := FBarCode;
  datWOItem.Open();


  datWOItem.Edit;
  datWOItem.FieldByName('FinishDate').AsDateTime := Now;

  mFinishNotes.SetFocus;
end;

procedure TfrmEdit.qryJobInfoAfterOpen(DataSet: TDataSet);
begin
  if ContainsText(qryJobInfo.FieldByName('Banner').AsString, 'Final') then
  begin
    pnlJobInfo.CaptionColor := $0050D092;
    pnlJobInfo.Caption := '                   Send To Final';
  end
  else
  begin
    pnlJobInfo.CaptionColor := $0000C0FF;
    pnlJobInfo.Caption := '               Send To Workorder';
  end;
end;

end.
