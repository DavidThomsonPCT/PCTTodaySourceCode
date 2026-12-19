unit ufrmFindWindowCoveringJob;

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
  cxCalendar, dxScrollbarAnnotations, cxCurrencyEdit, cxHyperLinkEdit;

type
  TfrmFindWindowCoveringJob = class(TForm)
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
    tvWindowID: TcxGridDBColumn;
    tvContractor: TcxGridDBColumn;
    tvJob_Location: TcxGridDBColumn;
    tvCabinetJobStage: TcxGridDBColumn;
    tvWindowStage: TcxGridDBColumn;
    Panel1: TPanel;
    Label2: TLabel;
    edtMTO: TEdit;
    tvJobFolderLink: TcxGridDBColumn;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure btnOkClick(Sender: TObject);
    procedure tvDblClick(Sender: TObject);
    procedure edtMTOEnter(Sender: TObject);
    procedure edtMTOExit(Sender: TObject);
    procedure edtMTOKeyDown(Sender: TObject; var Key: Word; Shift: TShiftState);
    procedure tvEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
    FWindowID: Integer;
    FJobID: Integer;
  public
    { Public declarations }
  end;

function FindWindowCoveringJob(AArgs: String;
  var aWindowID, aJobID: integer): Boolean;

implementation

{$R *.dfm}

uses udmWindowCoveringTracking;

function FindWindowCoveringJob(AArgs: String;
  var aWindowID, aJobID: integer): Boolean;
var
  frmFindWindowCoveringJob: TfrmFindWindowCoveringJob;
begin
  Result := false;
  aWindowID := 0;
  AJOBID := 0;

  frmFindWindowCoveringJob := TfrmFindWindowCoveringJob.Create(Application);
  with frmFindWindowCoveringJob do
  begin
    edtMTO.Text := aArgs;
    try
      qryJob.Close;
      qryJob.Parameters.ParamByName('SEARCH').Value := edtMTO.Text;
      qryJob.Open;
      if qryJob.RecordCount = 1 then
      begin
        aWindowID := qryJob.FieldByName('WindowID').AsInteger;
        AJOBID := qryJob.FieldByName('JobID').AsInteger;
        Result := true;
      end
      else
      begin
        btnOK.Enabled := qryJob.RecordCount > 0;
        if ShowModal = mrOk then
        begin
          aWindowID := FWindowID;
          AJOBID := FJobID;
          Result := True;
        end;
      end;
    finally
      Free;
    end;
  end;
end;

procedure TfrmFindWindowCoveringJob.tvDblClick(Sender: TObject);
begin
  btnOkClick(Sender);
end;

procedure TfrmFindWindowCoveringJob.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem = tvJobFolderLink then AAllow := True;
end;

procedure TfrmFindWindowCoveringJob.edtMTOEnter(Sender: TObject);
begin
  btnOk.Default := false;
end;

procedure TfrmFindWindowCoveringJob.edtMTOExit(Sender: TObject);
begin
  btnOk.Default := true;
end;

procedure TfrmFindWindowCoveringJob.edtMTOKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    qryJob.Close;
    qryJob.Parameters.ParamByName('SEARCH').Value := edtMTO.Text;
    qryJob.Open;
    if (qryJob.RecordCount > 0) then grd.SetFocus;
    btnOK.Enabled := qryJob.RecordCount > 0;
  end;
end;

procedure TfrmFindWindowCoveringJob.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if qryJob.Active then qryJob.Close;
end;

procedure TfrmFindWindowCoveringJob.btnOkClick(Sender: TObject);
begin
  FWindowID := qryJob.FieldByName('WindowID').AsInteger;
  FJobID := qryJob.FieldByName('JobID').AsInteger;
  ModalResult := mrOk;
end;

end.
