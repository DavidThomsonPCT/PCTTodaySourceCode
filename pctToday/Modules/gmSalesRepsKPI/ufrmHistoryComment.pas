unit ufrmHistoryComment;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Data.DB,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxTextEdit,
  cxMemo, cxDBEdit, Vcl.StdCtrls, Vcl.ExtCtrls, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, System.UITypes;

type
  TfrmHistoryComment = class(TForm)
    datHistory: TFDQuery;
    dsHistory: TDataSource;
    pnlComment: TJvCaptionPanel;
    Panel1: TPanel;
    btnOK: TButton;
    mComment: TcxDBMemo;
    procedure datHistoryNewRecord(DataSet: TDataSet);
    procedure datHistoryBeforePost(DataSet: TDataSet);
    procedure btnOKClick(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
  private
    FYear: integer;
    FSalesRep: String;
    FUserID: String;
    procedure GetHistoryData(const aYear: integer; const aSalesRep:String);
    { Private declarations }
  public
    { Public declarations }
    property Year: integer read FYear write FYear;
    property SalesRep: String read FSalesRep write FSalesRep;
    property UserID: String read FUserID write FUserID;
  end;

var
  frmHistoryComment: TfrmHistoryComment;

implementation

{$R *.dfm}

uses udmSalesRepsKPI;

procedure TfrmHistoryComment.btnOKClick(Sender: TObject);
begin
  if datHistory.State in [dsEdit, dsinsert] then datHistory.Post;
  Close;
end;

procedure TfrmHistoryComment.datHistoryBeforePost(DataSet: TDataSet);
begin
  if Length(DataSet.FieldByName('Comment').AsString) = 0 then
  begin
    MessageDlg('Please enter a Comment', mtError, [mbOK], 0);
    Abort;
  end;
end;

procedure TfrmHistoryComment.datHistoryNewRecord(DataSet: TDataSet);
begin
  DataSet.FieldByName('Year').AsInteger := FYear;
  DataSet.FieldByName('SalesRep').AsString := FSalesRep;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
end;

procedure TfrmHistoryComment.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datHistory.State in [dsEdit, dsinsert] then datHistory.Post;
end;

procedure TfrmHistoryComment.FormShow(Sender: TObject);
begin
  GetHistoryData(FYear, FSalesRep);
end;

procedure TfrmHistoryComment.GetHistoryData(const aYear: integer;
  const aSalesRep: String);
begin
  datHistory.Close;
  datHistory.ParamByName('Year').AsInteger := aYear;
  datHistory.ParamByName('SalesRep').AsString := aSalesRep;
  datHistory.Open();
  datHistory.Insert;
end;

end.
