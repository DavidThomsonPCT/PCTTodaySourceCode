unit ufrmFindJob;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, StdCtrls, DB, Grids, ExtCtrls, Buttons,
  Provider, DBClient, cxGraphics, cxControls, cxContainer, cxEdit, cxTextEdit,
  cxMaskEdit, cxDropDownEdit, cxStyles, cxCustomData, System.StrUtils,
  cxFilter, cxData, cxDataStorage, cxDBData, cxGridTableView,
  cxGridCustomTableView, cxGridDBTableView, cxGridLevel, cxClasses,
  cxGridCustomView, cxGrid, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, cxDataControllerConditionalFormattingRulesManagerDialog,
  cxCalendar, dxScrollbarAnnotations, cxCurrencyEdit, cxHyperLinkEdit, cxMemo,
  PCTExpandAll, PCTCollapseAll, PCTResetGrid, Vcl.ComCtrls, PCTRefreshButton,
  Vcl.ToolWin, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmFindJob = class(TForm)
    pnlButton: TPanel;
    pnlBody: TPanel;
    dsJob: TDataSource;
    btnOk: TButton;
    btnCancel: TButton;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    Panel1: TPanel;
    Label2: TLabel;
    edtMTO: TEdit;
    ToolBar1: TToolBar;
    qryJob: TFDQuery;
    tvJobID: TcxGridDBColumn;
    tvJobNumPart: TcxGridDBColumn;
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
    FJobID: Integer;
  public
    { Public declarations }
  end;

function FindJob(AArgs: String; var aJobID: integer): Boolean;

implementation

{$R *.dfm}

uses udmChangeFinalized;

function FindJob(AArgs: String; var aJobID: integer): Boolean;
var
  frmFindJob: TfrmFindJob;
begin
  Result := false;
  aJobID := 0;

  frmFindJob := TfrmFindJob.Create(Application);
  with frmFindJob do
  begin
    edtMTO.Text := aArgs;
    try
      qryJob.Close;
      qryJob.ParamByName('SEARCH').Value := edtMTO.Text;
      qryJob.Open;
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

procedure TfrmFindJob.tvDblClick(Sender: TObject);
begin
  btnOkClick(Sender);
end;

procedure TfrmFindJob.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

procedure TfrmFindJob.edtMTOEnter(Sender: TObject);
begin
  btnOk.Default := False;
end;

procedure TfrmFindJob.edtMTOExit(Sender: TObject);
begin
  btnOk.Default := True;
end;

procedure TfrmFindJob.edtMTOKeyDown(Sender: TObject; var Key: Word;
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

procedure TfrmFindJob.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if qryJob.Active then qryJob.Close;
end;

procedure TfrmFindJob.btnOkClick(Sender: TObject);
var
  iRecordID : integer;
begin
  iRecordID := tv.Controller.SelectedRecords[0].RecordIndex;
  FJobID := StrToIntDef(VarToStr(tv.DataController.GetValue(iRecordID, tvJobID.Index)),0);

  ModalResult := mrOk;
end;

end.
