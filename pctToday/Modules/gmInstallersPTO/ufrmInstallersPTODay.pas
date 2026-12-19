unit ufrmInstallersPTODay;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, ExtCtrls, Menus, JvMenus, JvComponentBase,
  JvSystemPopup, ComCtrls, JvExControls, JvGradient, Planner, DBPlanner, DB,
  ADODB, uPCTSecureForm;

type
  TfrmInstallersPTODay = class(TForm)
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
  frmInstallersPTODay: TfrmInstallersPTODay;

implementation

uses udmInstallersPTO;

{$R *.dfm}

procedure TfrmInstallersPTODay.FormShow(Sender: TObject);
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

procedure TfrmInstallersPTODay.SetEmployeeID(const Value: Integer);
begin
  FEmployeeID := Value;
end;

procedure TfrmInstallersPTODay.SetPTODate(const Value: TDateTime);
begin
  FPTODate := Value;
end;

end.
