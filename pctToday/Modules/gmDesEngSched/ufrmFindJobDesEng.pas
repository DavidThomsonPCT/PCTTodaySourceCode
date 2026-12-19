unit ufrmFindJobDesEng;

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
  cxImageComboBox;

type
  TfrmFindJobDesEng = class(TForm)
    pnlButton: TPanel;
    pnlBody: TPanel;
    qryJob: TADODataSet;
    dsJob: TDataSource;
    btnOk: TButton;
    btnCancel: TButton;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    tvJobID: TcxGridDBColumn;
    tvJobNum: TcxGridDBColumn;
    tvPart: TcxGridDBColumn;
    tvJobNumPart: TcxGridDBColumn;
    tvJob_Name: TcxGridDBColumn;
    tvContractor: TcxGridDBColumn;
    tvJob_Location: TcxGridDBColumn;
    tvCabinetJobStage: TcxGridDBColumn;
    Panel1: TPanel;
    Label2: TLabel;
    edtJobNumber: TEdit;
    tvJobFolderLink: TcxGridDBColumn;
    tvDescription: TcxGridDBColumn;
    tvSales_Initial: TcxGridDBColumn;
    tvHasTasks: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnOkClick(Sender: TObject);
    procedure tvDblClick(Sender: TObject);
    procedure edtJobNumberEnter(Sender: TObject);
    procedure edtJobNumberExit(Sender: TObject);
    procedure edtJobNumberKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure tvEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure tvJobFolderLinkGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure qryJobAfterOpen(DataSet: TDataSet);
  private
    { Private declarations }
    FJobID: Integer;
  public
    { Public declarations }
  end;

function FindJobDesEng(AArgs: String; var aJobID: integer): Boolean;

implementation

{$R *.dfm}

uses udmDesEngSched;

function FindJobDesEng(AArgs: String;  var aJobID: integer): Boolean;
var
  frmFindJobDesEng: TfrmFindJobDesEng;
begin
  Result := false;
  aJobID := 0;

  frmFindJobDesEng := TfrmFindJobDesEng.Create(Application);
  with frmFindJobDesEng do
  begin
    edtJobNumber.Text := aArgs;
    try
      qryJob.Close;
      qryJob.Parameters.ParamByName('SEARCH').Value := edtJobNumber.Text;
      qryJob.Open;
      if qryJob.RecordCount = 1 then
      begin
        aJobID := qryJob.FieldByName('JobID').AsInteger;
        Result := true;
      end
      else
      begin
        btnOK.Enabled := qryJob.RecordCount > 0;
        if ShowModal = mrOk then
        begin
          aJobID := FJobID;
          Result := True;
        end;
      end;
    finally
      Free;
    end;
  end;
end;

procedure TfrmFindJobDesEng.tvDblClick(Sender: TObject);
begin
  if tv.Controller.SelectedRecordCount < 1 then exit;
  btnOkClick(Sender);
end;

procedure TfrmFindJobDesEng.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem= tvJobFolderLink then AAllow := True;
end;

procedure TfrmFindJobDesEng.tvJobFolderLinkGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
var
  iRecordID: integer;
  sJobNum, sFolder: String;
begin
  iRecordID   := ARecord.RecordIndex;
  sFolder    := VarToStr(tv.DataController.GetValue(iRecordID, tvJobFolderLink.Index));

  if Length(sFolder) > 0 then
  begin
  	sJobNum    := VarToStr(tv.DataController.GetValue(iRecordID, tvJobNum.Index));
  	AText := sJobNum;
  end;
end;

procedure TfrmFindJobDesEng.edtJobNumberEnter(Sender: TObject);
begin
  btnOk.Default := false;
end;

procedure TfrmFindJobDesEng.edtJobNumberExit(Sender: TObject);
begin
  btnOk.Default := true;
end;

procedure TfrmFindJobDesEng.edtJobNumberKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    qryJob.Close;
    qryJob.Parameters.ParamByName('SEARCH').Value := edtJobNumber.Text;
    qryJob.Open;
    if (qryJob.RecordCount > 0) then grd.SetFocus;
    btnOK.Enabled := qryJob.RecordCount > 0;
  end;
end;

procedure TfrmFindJobDesEng.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if qryJob.Active then qryJob.Close;
end;

procedure TfrmFindJobDesEng.qryJobAfterOpen(DataSet: TDataSet);
begin
  tv.DataController.Groups.FullExpand;
end;

procedure TfrmFindJobDesEng.btnOkClick(Sender: TObject);
begin
  FJobID := qryJob.FieldByName('JobID').AsInteger;
  ModalResult := mrOk;
end;

end.
