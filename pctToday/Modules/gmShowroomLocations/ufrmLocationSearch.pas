unit ufrmLocationSearch;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, DB, DBClient, Provider, StdCtrls,
  ExtCtrls, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, cxDBData, cxGridTableView,
  cxGridCustomTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGrid, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxTextEdit, cxCurrencyEdit, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  cxCheckBox;

type
  TfrmLocationSearch = class(TForm)
    plTop: TPanel;
    plMain: TPanel;
    plBottom: TPanel;
    edtSearch: TEdit;
    dsSearch: TDataSource;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    cxStyleRepository1: TcxStyleRepository;
    GridTableViewStyleSheetDevExpress: TcxGridTableViewStyleSheet;
    cxStyle1: TcxStyle;
    cxStyle2: TcxStyle;
    cxStyle3: TcxStyle;
    cxStyle4: TcxStyle;
    cxStyle5: TcxStyle;
    cxStyle6: TcxStyle;
    cxStyle7: TcxStyle;
    cxStyle8: TcxStyle;
    cxStyle9: TcxStyle;
    cxStyle10: TcxStyle;
    cxStyle11: TcxStyle;
    cxStyle12: TcxStyle;
    cxStyle13: TcxStyle;
    cxStyle14: TcxStyle;
    btnSelect: TButton;
    btnCancel: TButton;
    qrySearch: TFDQuery;
    tvID: TcxGridDBColumn;
    tvRoomID: TcxGridDBColumn;
    tvRoomName: TcxGridDBColumn;
    tvWallID: TcxGridDBColumn;
    tvWallName: TcxGridDBColumn;
    tvSectionID: TcxGridDBColumn;
    tvSectionName: TcxGridDBColumn;
    tvSlotID: TcxGridDBColumn;
    tvSlotName: TcxGridDBColumn;
    qrySearchID: TFDAutoIncField;
    qrySearchRoomID: TIntegerField;
    qrySearchRoomName: TStringField;
    qrySearchWallID: TIntegerField;
    qrySearchWallName: TStringField;
    qrySearchDirectionID: TIntegerField;
    qrySearchWallDirection: TStringField;
    qrySearchSectionID: TIntegerField;
    qrySearchSectionName: TIntegerField;
    qrySearchSlotID: TIntegerField;
    qrySearchSlotName: TBCDField;
    tvAssign: TcxGridDBColumn;
    cmdAssign: TFDCommand;
    qrySearchAssign: TBooleanField;
    procedure dsSearchStateChange(Sender: TObject);
    procedure edtSearchChange(Sender: TObject);
    procedure tvEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure btnSelectClick(Sender: TObject);
  private
    { Private declarations }
    FHotSpotID: integer;
    procedure FireSql;
  public
    { Public declarations }
  end;

function FindLocation(const aKey: String;const aHotSpotID: Integer): Integer;

implementation

uses udmShowroomLocations;

{$R *.dfm}
function FindLocation(const aKey: String;const aHotSpotID: Integer): Integer;
var
  frmLocationSearch: TfrmLocationSearch;
begin
  Result := -1;

  with TfrmLocationSearch.Create(Application) do
  begin
    try
      edtSearch.Text := aKey;
      FHotSpotID := aHotSpotID;
      FireSql;
      case qrySearch.RecordCount of
        1: Result := qrySearch.FieldByName('ID').AsInteger;
        else begin
          if (ShowModal = mrOk) then Result := qrySearch.FieldByName('ID').AsInteger;
        end;
      end;
    finally
      Free;
    end;
  end;
end;

procedure TfrmLocationSearch.btnSelectClick(Sender: TObject);
begin
  if qrySearch.State in [dsEdit, dsinsert] then qrySearch.Post;
  qrySearch.DisableControls;
  qrySearch.First;
  qrySearch.Filter := 'Assign = true';
  qrySearch.Filtered := True;
  while not qrySearch.eof do
  begin
      cmdAssign.CommandText.Add(
        'BEGIN TRY '+
        '  INSERT INTO ShowroomLocationHotSpot VALUES ('+ IntToStr(FHotSpotID)+', '+qrySearch.FieldByName('ID').AsString+') '+
        'END TRY '+
        'BEGIN CATCH '+
        ' PRINT '+QuotedStr('Do Nothing')+' '+
        'END CATCH ');
      cmdAssign.Execute();
    qrySearch.Next;
  end;
  qrySearch.First;
  qrySearch.EnableControls;
end;

procedure TfrmLocationSearch.dsSearchStateChange(Sender: TObject);
begin
  btnSelect.Enabled := (qrySearch.Active) and (qrySearch.RecordCount > 0);
end;

procedure TfrmLocationSearch.edtSearchChange(Sender: TObject);
begin
  FireSql;
end;

procedure TfrmLocationSearch.FireSql;
begin
  try
    qrySearch.Close;
    qrySearch.ParamByName('Location').AsString := edtSearch.Text;
    qrySearch.Open;
  except on E: Exception do
    SHowMessage(e.Message);
  end;
end;

procedure TfrmLocationSearch.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
//  AAllow := False;
//  if AItem = tvAssign then AAllow := True;
end;

end.
