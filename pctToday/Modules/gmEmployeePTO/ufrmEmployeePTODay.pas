unit ufrmEmployeePTODay;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, Planner, DBPlanner, DB,
  ADODB, uPCTSecureForm;

type
  TfrmEmployeePTODay = class(TForm)
    datEmployeeDay: TADODataSet;
    dsEmployeeDay: TDataSource;
    DaySource: TDBDaySource;
    pnlDay: TPanel;
    plnDay: TDBPlanner;
    procedure FormShow(Sender: TObject);
  private
    FEmployeeID: Integer;
    FPTODate: TDateTime;
    procedure SetEmployeeID(const Value: Integer);
    procedure SetPTODate(const Value: TDateTime);
    { Private declarations }
  public
    { Public declarations }
    property EmployeeID: Integer read FEmployeeID write SetEmployeeID;
    property PTODate: TDateTime read FPTODate write SetPTODate;    
  end;

var
  frmEmployeePTODay: TfrmEmployeePTODay;

implementation

uses udmEmployeePTO;

{$R *.dfm}

procedure TfrmEmployeePTODay.FormShow(Sender: TObject);
var
  sb, se: integer;
begin
//  inherited;
  DaySource.Active := False;
  datEmployeeDay.Close;
  datEmployeeDay.Parameters.ParamByName('EmployeeID').Value := FEmployeeID;
  datEmployeeDay.Parameters.ParamByName('PTODate').Value := FPTODate;
  datEmployeeDay.Open;

  if datEmployeeDay.RecordCount = 1 then
  begin
    DaySource.Day := FPTODate;
    DaySource.Active := True;

    sb := plnDay.AbsTimeToCell(EncodeTime(06,0,0,0));
    se := plnDay.AbsTimeToCell(EncodeTime(06,30,0,0));
    plnDay.SelectCells(sb,se - 1,0);
    plnDay.GridTopRow := sb;
    plnDay.Caption.Title := ' <b>'+datEmployeeDay.FieldByName('FullName').AsString+'</b> - <b>'+DateToStr(FPTODate)+'</b>';
  end
  else
  begin
    plnDay.Caption.Title := ' <b>No Employee PTO</b>';
  end;
end;

procedure TfrmEmployeePTODay.SetEmployeeID(const Value: Integer);
begin
  FEmployeeID := Value;
end;

procedure TfrmEmployeePTODay.SetPTODate(const Value: TDateTime);
begin
  FPTODate := Value;
end;

end.
