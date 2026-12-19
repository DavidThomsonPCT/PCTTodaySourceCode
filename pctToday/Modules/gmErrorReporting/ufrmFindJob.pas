unit ufrmFindJob;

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
  JvExExtCtrls, JvExtComponent, JvCaptionPanel;

type
  TfrmFindJob = class(TForm)
    pnlButton: TPanel;
    pnlBody: TPanel;
    qryJob: TADODataSet;
    dsJob: TDataSource;
    btnOk: TButton;
    btnCancel: TButton;
    Label2: TLabel;
    edtSearch: TEdit;
    pnlSearchResults: TJvCaptionPanel;
    grdSearch: TcxGrid;
    tvSearch: TcxGridDBTableView;
    tvSearchJobID: TcxGridDBColumn;
    tvSearchJobNum: TcxGridDBColumn;
    tvSearchPart: TcxGridDBColumn;
    tvSearchJobNumPart: TcxGridDBColumn;
    tvSearchDescription: TcxGridDBColumn;
    tvSearchContractor: TcxGridDBColumn;
    tvSearchJob_Name: TcxGridDBColumn;
    tvSearchJob_Location: TcxGridDBColumn;
    tvSearchSales_Initial: TcxGridDBColumn;
    tvSearchJobFolderLink: TcxGridDBColumn;
    lvSearch: TcxGridLevel;
    tvSearchErrorID: TcxGridDBColumn;
    tvSearchWoNum: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnOkClick(Sender: TObject);
    procedure edtSearchEnter(Sender: TObject);
    procedure edtSearchExit(Sender: TObject);
    procedure edtSearchKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure tvSearchDblClick(Sender: TObject);
    procedure tvSearchEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvSearchJobFolderLinkGetDisplayText(
      Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
      var AText: string);
  private
    { Private declarations }
    FErrorID: Integer;
  public
    { Public declarations }
  end;

function FindJob(aArgs, aType: String; var aErrorID: integer): Boolean;

implementation

{$R *.dfm}

uses udmErrors;

function FindJob(aArgs, aType: String; var aErrorID: integer): Boolean;
var
  frmFindJob: TfrmFindJob;
begin
  Result := false;
  aErrorID := 0;

  frmFindJob := TfrmFindJob.Create(Application);
  with frmFindJob do
  begin
    edtSearch.Text := aArgs;
    try
      qryJob.Close;
      qryJob.Parameters.ParamByName('SEARCH').Value := edtSearch.Text;
      qryJob.Parameters.ParamByName('TYPE').Value := aType;
      qryJob.Open;
      if qryJob.RecordCount = 1 then
      begin
        AErrorID := qryJob.FieldByName('ErrorID').AsInteger;
        Result := true;
      end
      else
      begin
        btnOK.Enabled := qryJob.RecordCount > 0;
        if ShowModal = mrOk then
        begin
          AErrorID := FErrorID;
          Result := True;
        end;
      end;
    finally
      Free;
    end;
  end;
end;

procedure TfrmFindJob.tvSearchDblClick(Sender: TObject);
begin
  btnOkClick(Sender);
end;

procedure TfrmFindJob.tvSearchEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvSearchJobFolderLink then AALlow := True;
end;

procedure TfrmFindJob.tvSearchJobFolderLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  iRecordID: integer;
  sJobNum, sFolder: String;
begin
  iRecordID   := ARecord.RecordIndex;
  sFolder    := VarToStr(tvSearch.DataController.GetValue(iRecordID, tvSearchJobFolderLink.Index));
  if Length(sFolder) > 0 then
  begin
    sJobNum    := VarToStr(tvSearch.DataController.GetValue(iRecordID, tvSearchJobNumPart.Index));
    AText := sJobNum;
  end;
end;

procedure TfrmFindJob.edtSearchEnter(Sender: TObject);
begin
  btnOk.Default := false;
end;

procedure TfrmFindJob.edtSearchExit(Sender: TObject);
begin
  btnOk.Default := true;
end;

procedure TfrmFindJob.edtSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    qryJob.Close;
    qryJob.Parameters.ParamByName('SEARCH').Value := edtSearch.Text;
    qryJob.Parameters.ParamByName('TYPE').Value := 'All';
    qryJob.Open;
    if (qryJob.RecordCount > 0) then grdSearch.SetFocus;
    btnOK.Enabled := qryJob.RecordCount > 0;
  end;
end;

procedure TfrmFindJob.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if qryJob.Active then qryJob.Close;
end;

procedure TfrmFindJob.btnOkClick(Sender: TObject);
begin
  FErrorID := qryJob.FieldByName('ErrorID').AsInteger;
  ModalResult := mrOk;
end;

end.
