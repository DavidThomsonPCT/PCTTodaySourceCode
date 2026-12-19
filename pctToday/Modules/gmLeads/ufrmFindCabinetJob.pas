unit ufrmFindCabinetJob;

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
  TfrmFindCabinetJob = class(TForm)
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
    tvSearchDescription: TcxGridDBColumn;
    tvSearchContractor: TcxGridDBColumn;
    tvSearchJob_Name: TcxGridDBColumn;
    tvSearchJob_Location: TcxGridDBColumn;
    tvSearchSales_Initial: TcxGridDBColumn;
    tvSearchJobFolderLink: TcxGridDBColumn;
    lvSearch: TcxGridLevel;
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
    FJobID: Integer;
  public
    { Public declarations }
  end;

function FindCabinetJob(AArgs: String; var aJobID: integer): Boolean;

implementation

{$R *.dfm}

uses udmLeads;

function FindCabinetJob(AArgs: String; var aJobID: integer): Boolean;
var
  frmFindCabinetJob: TfrmFindCabinetJob;
begin
  Result := false;
  aJobID := 0;

  frmFindCabinetJob := TfrmFindCabinetJob.Create(Application);
  with frmFindCabinetJob do
  begin
    edtSearch.Text := aArgs;
    try
      qryJob.Close;
      qryJob.Parameters.ParamByName('SEARCH').Value := edtSearch.Text;
      qryJob.Open;
      if qryJob.RecordCount = 1 then
      begin
        AJOBID := qryJob.FieldByName('JobID').AsInteger;
        Result := true;
      end
      else
      begin
        btnOK.Enabled := qryJob.RecordCount > 0;
        if ShowModal = mrOk then
        begin
          AJOBID := FJobID;
          Result := True;
        end;
      end;
    finally
      Free;
    end;
  end;
end;

procedure TfrmFindCabinetJob.tvSearchDblClick(Sender: TObject);
begin
  btnOkClick(Sender);
end;

procedure TfrmFindCabinetJob.tvSearchEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvSearchJobFolderLink then AALlow := True;
end;

procedure TfrmFindCabinetJob.tvSearchJobFolderLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  iRecordID: integer;
  sJobNum, sFolder: String;
begin
  iRecordID := ARecord.RecordIndex;
  sFolder := VarToStr(tvSearch.DataController.GetValue(iRecordID, tvSearchJobFolderLink.Index));
  if Length(sFolder) > 0 then
  begin
    sJobNum := VarToStr(tvSearch.DataController.GetValue(iRecordID, tvSearchJobNum.Index));
    AText := sJobNum;
  end;
end;

procedure TfrmFindCabinetJob.edtSearchEnter(Sender: TObject);
begin
  btnOk.Default := false;
end;

procedure TfrmFindCabinetJob.edtSearchExit(Sender: TObject);
begin
  btnOk.Default := true;
end;

procedure TfrmFindCabinetJob.edtSearchKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    qryJob.Close;
    qryJob.Parameters.ParamByName('SEARCH').Value := edtSearch.Text;
    qryJob.Open;
    if (qryJob.RecordCount > 0) then grdSearch.SetFocus;
    btnOK.Enabled := qryJob.RecordCount > 0;
  end;
end;

procedure TfrmFindCabinetJob.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if qryJob.Active then qryJob.Close;
end;

procedure TfrmFindCabinetJob.btnOkClick(Sender: TObject);
begin
  FJobID := qryJob.FieldByName('JobID').AsInteger;
  ModalResult := mrOk;
end;

end.
