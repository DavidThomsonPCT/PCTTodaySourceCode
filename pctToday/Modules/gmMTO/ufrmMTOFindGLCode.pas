unit ufrmMTOFindGLCode;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants,
  System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, Data.DB, cxDBData, cxGridCustomTableView,
  cxGridTableView, cxGridDBTableView, Datasnap.DBClient, Vcl.StdCtrls,
  cxGridLevel, cxClasses, cxGridCustomView, cxGrid, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog, Data.Win.ADODB,
  Vcl.ExtCtrls, cxTextEdit, dxScrollbarAnnotations, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmMTOFindGLCode = class(TForm)
    pnlButton: TPanel;
    pnlBody: TPanel;
    dsMTOGLCode: TDataSource;
    btnOk: TButton;
    btnCancel: TButton;
    Label2: TLabel;
    edtSearch: TEdit;
    grd: TcxGrid;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    tvAccount: TcxGridDBColumn;
    tvAccountDesc: TcxGridDBColumn;
    cxStyleRepository1: TcxStyleRepository;
    styHeader: TcxStyle;
    styOdd: TcxStyle;
    qryMTOGLCode: TFDQuery;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnOkClick(Sender: TObject);
    procedure tvDblClick(Sender: TObject);
    procedure edtSearchEnter(Sender: TObject);
    procedure edtSearchExit(Sender: TObject);
    procedure edtSearchKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
  private
    { Private declarations }
    Item: String;
  public
    { Public declarations }
  end;

function FindMTOGLCode(AArgs: String; var AItem: String): Boolean;

implementation

{$R *.dfm}

uses udmMTO;

function FindMTOGLCode(AArgs: String; var AItem: String): Boolean;
var
  frmMTOFindGLCode: TfrmMTOFindGLCode;
begin
  Result := false;
  AItem  := '';

  frmMTOFindGLCode := TfrmMTOFindGLCode.Create(Application);
  with frmMTOFindGLCode do
  begin
    edtSearch.Text := aArgs;
    try
      qryMTOGLCode.Close;
      qryMTOGLCode.ParamByName('SEARCH').AsString := edtSearch.Text;
      qryMTOGLCode.Open;
      if qryMTOGLCode.RecordCount = 1 then
      begin
        AItem := qryMTOGLCode.FieldByName('Account').AsString;
        Result := true;
      end else
      begin
        if ShowModal = mrOk then
        begin
          AItem := Item;
          Result := true;
        end;
      end;
    finally
      Free;
    end;
  end;
end;

procedure TfrmMTOFindGLCode.tvDblClick(Sender: TObject);
begin
  btnOkClick(Sender);
end;

procedure TfrmMTOFindGLCode.edtSearchEnter(Sender: TObject);
begin
  btnOk.Default := false;
end;

procedure TfrmMTOFindGLCode.edtSearchExit(Sender: TObject);
begin
  btnOk.Default := true;
end;

procedure TfrmMTOFindGLCode.edtSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    qryMTOGLCode.Close;
    qryMTOGLCode.ParamByName('SEARCH').AsString := edtSearch.Text;
    qryMTOGLCode.Open;
    if (qryMTOGLCode.RecordCount > 0) then grd.SetFocus;
  end;
end;

procedure TfrmMTOFindGLCode.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if qryMTOGLCode.Active then qryMTOGLCode.Close;
end;

procedure TfrmMTOFindGLCode.btnOkClick(Sender: TObject);
begin
  Item := qryMTOGLCode.FieldByName('Account').AsString;
  ModalResult := mrOk;
end;

end.
