unit ufrmSyncfromCV;

interface

uses
  Winapi.Windows, Winapi.Messages,
  System.SysUtils, System.Variants, System.Classes, System.UITypes, System.Math,
  Vcl.Graphics, Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  Vcl.ComCtrls, Vcl.Grids, Vcl.DBGrids,
  Data.DB,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param, FireDAC.Stan.Error,
  FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf, FireDAC.Stan.Async,
  FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmSyncfromCV = class(TForm)
    pnlTop: TPanel;
    btnRunMerge: TButton;
    lblInserted: TLabel;
    lblInsertedCount: TLabel;
    lblUpdated: TLabel;
    lblUpdatedCount: TLabel;
    pcResults: TPageControl;
    tsInserted: TTabSheet;
    tsUpdated: TTabSheet;
    grdInserted: TDBGrid;
    grdUpdated: TDBGrid;
    qryMerge: TFDQuery;
    mtInserted: TFDMemTable;
    mtUpdated: TFDMemTable;
    dsInserted: TDataSource;
    dsUpdated: TDataSource;
    procedure btnRunMergeClick(Sender: TObject);
  private
    function GetConnection: TFDCustomConnection;
    procedure SetConnection(const Value: TFDCustomConnection);
    procedure RunMerge;
    procedure LoadAction(const AAction: string; ATarget: TFDMemTable);
    procedure SetupFields(ADataSet: TDataSet; AShowOldValues: Boolean);
    procedure MemoGetText(Sender: TField; var Text: string; DisplayText: Boolean);
    class function SpaceOut(const AName: string): string; static;
  public
    property Connection: TFDCustomConnection read GetConnection write SetConnection;
    class procedure Execute(AConnection: TFDCustomConnection);
  end;

var
  frmSyncfromCV: TfrmSyncfromCV;

implementation

{$R *.dfm}

{ TfrmSyncfromCV }

class procedure TfrmSyncfromCV.Execute(AConnection: TFDCustomConnection);
begin
  var LForm := TfrmSyncfromCV.Create(Application);
  try
    LForm.Connection := AConnection;
    LForm.ShowModal;
  finally
    LForm.Free;
  end;
end;

function TfrmSyncfromCV.GetConnection: TFDCustomConnection;
begin
  Result := qryMerge.Connection;
end;

procedure TfrmSyncfromCV.SetConnection(const Value: TFDCustomConnection);
begin
  qryMerge.Connection := Value;
end;

procedure TfrmSyncfromCV.btnRunMergeClick(Sender: TObject);
begin
  RunMerge;
end;

procedure TfrmSyncfromCV.RunMerge;
begin
  if qryMerge.Connection = nil then
    raise Exception.Create('No database connection has been assigned to the sync form.');

  btnRunMerge.Enabled := False;
  Screen.Cursor := crHourGlass;
  try
    qryMerge.Close;
    qryMerge.Open;
    qryMerge.FetchAll;

    LoadAction('INSERT', mtInserted);
    LoadAction('UPDATE', mtUpdated);

    qryMerge.Close;
  finally
    Screen.Cursor := crDefault;
    btnRunMerge.Enabled := True;
  end;

  SetupFields(mtInserted, False);
  SetupFields(mtUpdated, True);

  lblInsertedCount.Caption := mtInserted.RecordCount.ToString;
  lblUpdatedCount.Caption  := mtUpdated.RecordCount.ToString;

  // Jump to the tab that actually has something to show
  if (mtInserted.RecordCount = 0) and (mtUpdated.RecordCount > 0) then
    pcResults.ActivePage := tsUpdated
  else
    pcResults.ActivePage := tsInserted;
end;

procedure TfrmSyncfromCV.LoadAction(const AAction: string; ATarget: TFDMemTable);
begin
  qryMerge.Filter   := 'MergeAction = ' + QuotedStr(AAction);
  qryMerge.Filtered := True;
  try
    ATarget.Close;
    ATarget.CopyDataSet(qryMerge, [coStructure, coRestart, coAppend]);
    ATarget.First;
  finally
    qryMerge.Filtered := False;
    qryMerge.Filter   := '';
  end;
end;

procedure TfrmSyncfromCV.SetupFields(ADataSet: TDataSet; AShowOldValues: Boolean);
begin
  for var F in ADataSet.Fields do
  begin
    F.DisplayLabel := SpaceOut(F.FieldName);

    if SameText(F.FieldName, 'MergeAction') then
      F.Visible := False
    else if F.FieldName.StartsWith('Old', True) then
      F.Visible := AShowOldValues;

    // VARCHAR(MAX) comes through as a memo; show the text instead of "(MEMO)"
    if F.DataType in [ftMemo, ftWideMemo, ftFmtMemo] then
    begin
      F.OnGetText    := MemoGetText;
      F.DisplayWidth := 50;
    end
    else if F is TStringField then
      F.DisplayWidth := EnsureRange(F.Size, 8, 30);
  end;
end;

procedure TfrmSyncfromCV.MemoGetText(Sender: TField; var Text: string;
  DisplayText: Boolean);
begin
  Text := Sender.AsString;
  if DisplayText then
    Text := Text.Replace(#13#10, ' ').Replace(#10, ' ').Replace(#13, ' ');
end;

class function TfrmSyncfromCV.SpaceOut(const AName: string): string;
// "OldPartNumber" -> "Old Part Number"; leaves "CVID" / "UOM" alone
begin
  Result := '';
  for var I := 1 to Length(AName) do
  begin
    if (I > 1) and CharInSet(AName[I], ['A'..'Z'])
       and CharInSet(AName[I - 1], ['a'..'z']) then
      Result := Result + ' ';
    Result := Result + AName[I];
  end;
end;

end.
