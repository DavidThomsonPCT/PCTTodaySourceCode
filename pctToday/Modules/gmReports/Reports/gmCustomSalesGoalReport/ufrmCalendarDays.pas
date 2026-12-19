unit ufrmCalendarDays;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, FireDAC.Comp.DataSet, FireDAC.Comp.Client, cxGridLevel,
  cxClasses, cxGridCustomView, cxGrid, cxCalendar, cxTextEdit, cxContainer,
  cxMaskEdit, cxDropDownEdit, Vcl.StdCtrls, Vcl.ExtCtrls, System.DateUtils;

type
  TfrmCalendarDays = class(TForm)
    tvCal: TcxGridDBTableView;
    lvCal: TcxGridLevel;
    grdCal: TcxGrid;
    qryCalendar: TFDQuery;
    dsCalendar: TDataSource;
    tvCalCalendarDays: TcxGridDBColumn;
    tvCalPDSWorkDays: TcxGridDBColumn;
    tvCalMONTH: TcxGridDBColumn;
    tvCalYEAR: TcxGridDBColumn;
    Panel1: TPanel;
    Label1: TLabel;
    cbYear: TcxComboBox;
    procedure tvCalEditing(Sender: TcxCustomGridTableView;
      AItem: TcxCustomGridTableItem; var AAllow: Boolean);
    procedure FormShow(Sender: TObject);
    procedure cbYearPropertiesChange(Sender: TObject);
    procedure FormCreate(Sender: TObject);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCalendarDays: TfrmCalendarDays;

implementation

{$R *.dfm}

uses udmCustomSalesGoalReport;

procedure TfrmCalendarDays.cbYearPropertiesChange(Sender: TObject);
begin
  qryCalendar.Close;
  qryCalendar.ParamByName('Year').AsInteger := StrToIntDef(cbYear.Text,0);
  qryCalendar.Open();
end;

procedure TfrmCalendarDays.FormCreate(Sender: TObject);
begin
  TdxVisualRefinements.Reset;
end;

procedure TfrmCalendarDays.FormShow(Sender: TObject);
var
  iYear: integer;
begin
  iYear := YearOf(Now);
  cbYear.Properties.Items.Clear;
  cbYear.Properties.Items.Append(IntToStr(iYear));
  cbYear.Properties.Items.Append(IntToStr(iYear-1));
  cbYear.Properties.Items.Append(IntToStr(iYear-2));
  cbYear.ItemIndex := 0;
end;

procedure TfrmCalendarDays.tvCalEditing(Sender: TcxCustomGridTableView;
  AItem: TcxCustomGridTableItem; var AAllow: Boolean);
begin
  AAllow := False;
end;

end.
