unit ufrmPCTCalendar;

interface

uses
  Windows, Messages, SysUtils, Variants, Classes, Graphics, Controls, Forms,
  Dialogs, PlannerMonthView, DBPlannerMonthView, ExtCtrls, DB,
  ADODB, Menus, JvMenus, JvComponentBase, JvSystemPopup, ComCtrls, JvExControls,
  JvGradient, Planner, uPCTSecureForm, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrmPCTCalendar = class(TForm)
    dsCAL: TDataSource;
    Panel1: TPanel;
    pnrPCTCalendar: TDBPlannerMonthView;
    qryCAL: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure pnrPCTCalendarItemText(Sender: TObject; PlannerItem: TPlannerItem;
      var Text: string);
  private
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmPCTCalendar: TfrmPCTCalendar;

implementation

{$R *.dfm}

uses udmInstallersPTO;

procedure TfrmPCTCalendar.FormClose(Sender: TObject; var Action: TCloseAction);
begin
//  inherited;
  qryCAL.Close;
end;

procedure TfrmPCTCalendar.FormShow(Sender: TObject);
begin
//  inherited;
  pnrPCTCalendar.Date := Date;
  qryCAL.Close;
  qryCAL.Open;
end;

procedure TfrmPCTCalendar.pnrPCTCalendarItemText(Sender: TObject;
  PlannerItem: TPlannerItem; var Text: string);
begin
//  inherited;
  if (Text = 'Holiday') or ((Text = 'Closure')) then
  begin
    PlannerItem.Font.Style := [fsbold];
    PlannerItem.Font.Color := clBlue;
  end;
  if Text = 'Weekend' then
  begin
    PlannerItem.Font.Style := [fsbold];
    PlannerItem.Font.Color := clRed;
  end;
end;

end.
