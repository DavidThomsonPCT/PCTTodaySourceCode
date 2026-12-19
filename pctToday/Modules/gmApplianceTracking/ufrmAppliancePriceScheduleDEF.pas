unit ufrmAppliancePriceScheduleDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  Data.DB, cxDBData, cxGridLevel, cxClasses, cxGridCustomView,
  cxGridCustomTableView, cxGridTableView, cxGridDBTableView, cxGrid,
  Vcl.ExtCtrls, cxContainer, Vcl.StdCtrls, cxMemo, cxDBEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, cxTextEdit, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Data.Win.ADODB, System.Actions, Vcl.ActnList, Vcl.ComCtrls,
  Vcl.ToolWin, FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet, FireDAC.Comp.Client;

type
  TfrmAppliancePriceScheduleDEF = class(TForm)
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    btnSave: TToolButton;
    ToolButton2: TToolButton;
    btnCancel: TToolButton;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    dsPriceSchedule: TDataSource;
    pnlPRiceschedule: TJvCaptionPanel;
    edtID: TcxDBTextEdit;
    edtLoggedBy: TcxDBTextEdit;
    edtName: TcxDBTextEdit;
    edtClosedDate: TcxDBTextEdit;
    edtLoggedDate: TcxDBDateEdit;
    edtClosedBy: TcxDBDateEdit;
    edtDescription: TcxDBMemo;
    ID: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    datPriceSchedule: TFDQuery;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure FormShow(Sender: TObject);
    procedure datPriceScheduleNewRecord(DataSet: TDataSet);
  private
    FPriceScheduleID: integer;
    FUserID: string;
    procedure SetPriceSchedule(const Value: integer);
    procedure SetUserID(const Value: string);
    { Private declarations }
  public
    { Public declarations }
    property PriceScheduleID: integer read FPriceScheduleID write SetPriceSchedule;
    property UserID: string read FUserID write SetUserID;
  end;

var
  frmAppliancePriceScheduleDEF: TfrmAppliancePriceScheduleDEF;

implementation

{$R *.dfm}

uses udmApplianceTracking;

procedure TfrmAppliancePriceScheduleDEF.acCancelExecute(Sender: TObject);
begin
  datPriceSchedule.Cancel;
end;

procedure TfrmAppliancePriceScheduleDEF.acSaveExecute(Sender: TObject);
begin
  if datPriceSchedule.State in [dsEdit, dsInsert] then datPriceSchedule.Post;
end;

procedure TfrmAppliancePriceScheduleDEF.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled := datPriceSchedule.Active and (datPriceSchedule.State in [dsEdit, dsInsert]);
  acCancel.Enabled := datPriceSchedule.Active and (datPriceSchedule.State in [dsEdit, dsInsert]);
end;

procedure TfrmAppliancePriceScheduleDEF.datPriceScheduleNewRecord(
  DataSet: TDataSet);
begin
  DataSet.FieldByName('LoggedDate').AsDateTime := Now;
  DataSet.FieldByName('LoggedBy').AsString := FUserID;
end;

procedure TfrmAppliancePriceScheduleDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datPriceSchedule.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datPriceSchedule.Post;
    end
    else
    begin
      datPriceSchedule.Cancel;
    end;
  end;
end;

procedure TfrmAppliancePriceScheduleDEF.FormShow(Sender: TObject);
begin
  datPriceSchedule.Close;
  datPriceSchedule.ParamByName('PriceScheduleID').Value := FPriceScheduleID;
  datPriceSchedule.Open;
end;

procedure TfrmAppliancePriceScheduleDEF.SetPriceSchedule(const Value: integer);
begin
  FPriceScheduleID := Value;
end;

procedure TfrmAppliancePriceScheduleDEF.SetUserID(const Value: string);
begin
  FUserID := Value;
end;

end.
