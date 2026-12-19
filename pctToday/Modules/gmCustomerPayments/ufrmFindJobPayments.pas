unit ufrmFindJobPayments;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, ADODB, Grids, ExtCtrls, Buttons,
  Provider, DBClient, cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxStyles, cxCustomData,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridTableView,
  cxGridCustomTableView, cxGridDBTableView, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  cxCalendar, dxScrollbarAnnotations, cxCurrencyEdit, cxHyperLinkEdit, cxMemo,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, FireDAC.Stan.Intf,
  FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS,
  FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt,
  FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmFindJobPayments = class(TForm)
    pnlButton: TPanel;
    pnlBody: TPanel;
    dsJob: TDataSource;
    btnOk: TButton;
    btnCancel: TButton;
    Label2: TLabel;
    edtSearch: TEdit;
    pnlSearchResults: TJvCaptionPanel;
    grdSearch: TcxGrid;
    tvSearch: TcxGridDBTableView;
    lvSearch: TcxGridLevel;
    qryJob: TFDQuery;
    tvSearchID: TcxGridDBColumn;
    tvSearchJobNum: TcxGridDBColumn;
    tvSearchPart: TcxGridDBColumn;
    tvSearchLot_Num: TcxGridDBColumn;
    tvSearchBuyer: TcxGridDBColumn;
    tvSearchOwner: TcxGridDBColumn;
    tvSearchJob_Name: TcxGridDBColumn;
    tvSearchContractor: TcxGridDBColumn;
    tvSearchStreet_Num: TcxGridDBColumn;
    tvSearchStreet_Name: TcxGridDBColumn;
    tvSearchJob_Location: TcxGridDBColumn;
    tvSearchShipped: TcxGridDBColumn;
    tvSearchPlanned_Install_Date: TcxGridDBColumn;
    tvSearchHasProductLines: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnOkClick(Sender: TObject);
    procedure edtSearchEnter(Sender: TObject);
    procedure edtSearchExit(Sender: TObject);
    procedure edtSearchKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure tvSearchDblClick(Sender: TObject);
    procedure tvSearchEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
    FJobNum: Integer;
  public
    { Public declarations }
  end;

function FindJobPayments(aArgs: String; var aJobNum: integer): Boolean;

implementation

{$R *.dfm}

uses udmCustomerPayments;

function FindJobPayments(aArgs: String; var aJobNum: integer): Boolean;
var
  frmFindJobPayments: TfrmFindJobPayments;
begin
  Result := false;
  aJobNum := 0;

  frmFindJobPayments := TfrmFindJobPayments.Create(Application);
  with frmFindJobPayments do
  begin
    edtSearch.Text := aArgs;
    try
      qryJob.Close;
      qryJob.ParamByName('SEARCH').Value := edtSearch.Text;
      qryJob.Open;
      if qryJob.RecordCount = 1 then
      begin
        aJobNum := qryJob.FieldByName('JobNum').AsInteger;
        Result := true;
      end
      else
      begin
        btnOK.Enabled := qryJob.RecordCount > 0;
        if ShowModal = mrOk then
        begin
          AJobNum := FJobNum;
          Result := True;
        end;
      end;
    finally
      Free;
    end;
  end;
end;

procedure TfrmFindJobPayments.tvSearchDblClick(Sender: TObject);
begin
  btnOkClick(Sender);
end;

procedure TfrmFindJobPayments.tvSearchEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmFindJobPayments.edtSearchEnter(Sender: TObject);
begin
  btnOk.Default := false;
end;

procedure TfrmFindJobPayments.edtSearchExit(Sender: TObject);
begin
  btnOk.Default := true;
end;

procedure TfrmFindJobPayments.edtSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    qryJob.Close;
    qryJob.ParamByName('SEARCH').Value := edtSearch.Text;
    qryJob.Open;
    if (qryJob.RecordCount > 0) then grdSearch.SetFocus;
    btnOK.Enabled := qryJob.RecordCount > 0;
  end;
end;

procedure TfrmFindJobPayments.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if qryJob.Active then qryJob.Close;
end;

procedure TfrmFindJobPayments.btnOkClick(Sender: TObject);
begin
  FJobNum := qryJob.FieldByName('JobNum').AsInteger;
  ModalResult := mrOk;
end;

end.
