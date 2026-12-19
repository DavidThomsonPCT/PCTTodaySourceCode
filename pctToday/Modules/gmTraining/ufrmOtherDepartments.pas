unit ufrmOtherDepartments;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, cxStyles, dxSkinscxPCPainter, cxCustomData, cxGraphics, cxFilter,
  cxData, cxDataStorage, cxEdit, DB, cxDBData, cxTextEdit, StdCtrls,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, ADODB, cxGridLevel,
  cxClasses, cxControls, cxGridCustomView, cxGrid, ExtCtrls, cxCurrencyEdit,
  cxLookAndFeels, cxLookAndFeelPainters, cxNavigator, dxDateRanges,
  cxDataControllerConditionalFormattingRulesManagerDialog,
  dxScrollbarAnnotations;

type
  TfrmOtherDeparmentsForm = class(TForm)
    Panel2: TPanel;
    tv: TcxGridDBTableView;
    lv: TcxGridLevel;
    grd: TcxGrid;
    dsOtherDepts: TDataSource;
    panel1: TPanel;
    qryOtherDepts: TADODataSet;
    tvEmployee: TcxGridDBColumn;
    tvDepartment: TcxGridDBColumn;
    tvTotalHours: TcxGridDBColumn;
    btnClose: TButton;
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure tvTotalHoursGetDisplayText(Sender: TcxCustomGridTableItem;
      ARecord: TcxCustomGridRecord; var AText: string);
    procedure btnCloseClick(Sender: TObject);
    procedure FormShow(Sender: TObject);
  private
    FEmployeeID: Integer;
    FWorkDate: String;
    function GetEmployeeID: Integer;
    function GetWorkDate: String;
    { Private declarations }
  public
    { Public declarations }
    property EmployeeID: Integer read GetEmployeeID write FEmployeeID;
    property WorkDate: String read GetWorkDate write FWorkDate;
  end;

var
  frmOtherDeparmentsForm: TfrmOtherDeparmentsForm;

implementation

uses udmTrainingMain;

{$R *.dfm}

{ TufrmCalendarEndRangeForm }

procedure TfrmOtherDeparmentsForm.btnCloseClick(Sender: TObject);
begin
  Close;
end;

procedure TfrmOtherDeparmentsForm.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  qryOtherDepts.Close;
end;

procedure TfrmOtherDeparmentsForm.FormShow(Sender: TObject);
begin
  qryOtherDepts.Close;
  qryOtherDepts.Parameters.ParamByName('EmployeeID').Value := FEmployeeID;
  qryOtherDepts.Parameters.ParamByName('Date').Value := FWorkDate;
  qryOtherDepts.Open;
  Self.Caption := qryOtherDepts.FieldByName('Employee').AsString + ' Other Hours';
end;

function TfrmOtherDeparmentsForm.GetEmployeeID: Integer;
begin
  Result := FEmployeeID;
end;

function TfrmOtherDeparmentsForm.GetWorkDate: String;
begin
  Result := FWorkDate;
end;

procedure TfrmOtherDeparmentsForm.tvTotalHoursGetDisplayText(
  Sender: TcxCustomGridTableItem; ARecord: TcxCustomGridRecord;
  var AText: string);
begin
  if AText <> '' then AText := AText + ' Hrs';
end;

end.
