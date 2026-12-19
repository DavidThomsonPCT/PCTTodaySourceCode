unit ufrmFindApplianceJob;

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
  cxCalendar, dxScrollbarAnnotations, cxCurrencyEdit, cxHyperLinkEdit,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmFindApplianceJob = class(TForm)
    pnlButton: TPanel;
    pnlBody: TPanel;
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
    tvApplianceID: TcxGridDBColumn;
    tvContractor: TcxGridDBColumn;
    tvJob_Location: TcxGridDBColumn;
    tvCabinetJobStage: TcxGridDBColumn;
    tvApplianceStage: TcxGridDBColumn;
    Panel1: TPanel;
    Label2: TLabel;
    edtMTO: TEdit;
    tvJobFolderLink: TcxGridDBColumn;
    qryJob: TFDQuery;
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
    FApplianceID: Integer;
    FJobID: Integer;
  public
    { Public declarations }
  end;

function FindApplianceJob(AArgs: String;
  var aApplianceID, aJobID: integer): Boolean;

implementation

{$R *.dfm}

uses udmApplianceTracking;

function FindApplianceJob(AArgs: String;
  var aApplianceID, aJobID: integer): Boolean;
var
  frmFindApplianceJob: TfrmFindApplianceJob;
begin
  Result := false;
  aApplianceID := 0;
  AJOBID := 0;

  frmFindApplianceJob := TfrmFindApplianceJob.Create(Application);
  with frmFindApplianceJob do
  begin
    edtMTO.Text := aArgs;
    try
      qryJob.Close;
      qryJob.ParamByName('SEARCH').Value := edtMTO.Text;
      qryJob.Open;
      if qryJob.RecordCount = 1 then
      begin
        aApplianceID := qryJob.FieldByName('ApplianceID').AsInteger;
        AJOBID := qryJob.FieldByName('JobID').AsInteger;
        Result := true;
      end
      else
      begin
        btnOK.Enabled := qryJob.RecordCount > 0;
        if ShowModal = mrOk then
        begin
          aApplianceID := FApplianceID;
          AJOBID := FJobID;
          Result := True;
        end;
      end;
    finally
      Free;
    end;
  end;
end;

procedure TfrmFindApplianceJob.tvDblClick(Sender: TObject);
begin
  btnOkClick(Sender);
end;

procedure TfrmFindApplianceJob.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
  if AItem= tvJobFolderLink then AAllow := True;
end;

procedure TfrmFindApplianceJob.edtMTOEnter(Sender: TObject);
begin
  btnOk.Default := false;
end;

procedure TfrmFindApplianceJob.edtMTOExit(Sender: TObject);
begin
  btnOk.Default := true;
end;

procedure TfrmFindApplianceJob.edtMTOKeyDown(Sender: TObject; var Key: Word;
  Shift: TShiftState);
begin
  if Key = VK_RETURN then
  begin
    qryJob.Close;
    qryJob.ParamByName('SEARCH').Value := edtMTO.Text;
    qryJob.Open;
    if (qryJob.RecordCount > 0) then grd.SetFocus;
    btnOK.Enabled := qryJob.RecordCount > 0;
  end;
end;

procedure TfrmFindApplianceJob.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if qryJob.Active then qryJob.Close;
end;

procedure TfrmFindApplianceJob.btnOkClick(Sender: TObject);
begin
  FApplianceID := qryJob.FieldByName('ApplianceID').AsInteger;
  FJobID := qryJob.FieldByName('JobID').AsInteger;
  ModalResult := mrOk;
end;

end.
