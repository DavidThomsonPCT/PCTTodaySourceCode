unit ufrmEmployeeSearch;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, Grids, DBGrids, DB, DBClient, Provider, ADODB, StdCtrls,
  ExtCtrls, cxStyles, cxCustomData, cxGraphics,
  cxFilter, cxData, cxDataStorage, cxEdit, cxDBData, cxGridTableView,
  cxGridCustomTableView, cxGridDBTableView, cxGridLevel, cxClasses, cxControls,
  cxGridCustomView, cxGrid, cxLookAndFeels, cxLookAndFeelPainters, cxNavigator,
  dxDateRanges, dxScrollbarAnnotations, cxTextEdit, cxCurrencyEdit, dxUIAClasses,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmEmployeeSearch = class(TForm)
    plTop: TPanel;
    plMain: TPanel;
    plBottom: TPanel;
    edtSearch: TEdit;
    dsSearch: TDataSource;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    tvFirstName: TcxGridDBColumn;
    tvLastName: TcxGridDBColumn;
    tvExtension: TcxGridDBColumn;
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
    tvEmployeeID: TcxGridDBColumn;
    tvFullName: TcxGridDBColumn;
    tvCellPhone: TcxGridDBColumn;
    tvDeskPhone: TcxGridDBColumn;
    tvWorkEmail: TcxGridDBColumn;
    tvJobTitle: TcxGridDBColumn;
    tvSpeedDial: TcxGridDBColumn;
    qrySearch: TFDQuery;
    tvLocation: TcxGridDBColumn;
    tvFKPlanID: TcxGridDBColumn;
    procedure dsSearchStateChange(Sender: TObject);
    procedure edtSearchChange(Sender: TObject);
    procedure tvDblClick(Sender: TObject);
    procedure tvEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
  private
    { Private declarations }
    procedure FireSql;
  public
    { Public declarations }
  end;

function FindSomeone(const aKey: String;var aPlanID: integer): Integer;

implementation

uses udmSeatingChart;

{$R *.dfm}
function FindSomeone(const aKey: String;var aPlanID: integer): Integer;
var
  frmEmployeeSearch: TfrmEmployeeSearch;
begin
  Result := -1;

  with TfrmEmployeeSearch.Create(Application) do
  begin
    try
      edtSearch.Text := aKey;
      FireSql;
      case qrySearch.RecordCount of
        1: Result := qrySearch.FieldByName('EmployeeID').AsInteger;
        else begin
          if (ShowModal = mrOk) then
          begin
            Result := qrySearch.FieldByName('EmployeeID').AsInteger;
            aPlanID := qrySearch.FieldByName('FKPlanID').AsInteger;
          end;
        end;
      end;
    finally
      Free;
    end;
  end;
end;

procedure TfrmEmployeeSearch.dsSearchStateChange(Sender: TObject);
begin
  btnSelect.Enabled := (qrySearch.Active) and (qrySearch.RecordCount > 0);
end;

procedure TfrmEmployeeSearch.edtSearchChange(Sender: TObject);
begin
  FireSql;
end;

procedure TfrmEmployeeSearch.FireSql;
begin
  try
    qrySearch.Close;
    qrySearch.ParamByName('Name').AsString := edtSearch.Text;
    qrySearch.Open;
  except on E: Exception do
    SHowMessage(e.Message);
  end;
end;

procedure TfrmEmployeeSearch.tvDblClick(Sender: TObject);
begin
  if (qrySearch.Active) and (qrySearch.RecordCount > 0) then ModalResult := mrOk;
end;

procedure TfrmEmployeeSearch.tvEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
