unit ufrmJobScheduleEdit;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, System.Actions, Vcl.ActnList,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Param,
  FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.DApt, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxMaskEdit, cxDropDownEdit,
  cxLookupEdit, cxDBLookupEdit, cxDBLookupComboBox, cxTextEdit, cxDBEdit,
  Vcl.StdCtrls, Data.DB, FireDAC.Comp.DataSet, FireDAC.Comp.Client,
  Vcl.ComCtrls, Vcl.ToolWin, System.UITypes, cxCalendar, cxSpinEdit,
  cxCurrencyEdit;

type
  TfrmJobScheduleEdit = class(TForm)
    pnlProject: TJvCaptionPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    Separator1: TToolButton;
    btnSave: TToolButton;
    btnCancel: TToolButton;
    ToolButton1: TToolButton;
    datProductJobSchedule: TFDQuery;
    dsProductJobSchedule: TDataSource;
    GroupBox1: TGroupBox;
    GroupBox2: TGroupBox;
    GroupBox3: TGroupBox;
    Label7: TLabel;
    edtMaterialDeliveryDate: TcxDBDateEdit;
    Label8: TLabel;
    Label9: TLabel;
    edtMaterialDeliveryActual: TcxDBDateEdit;
    edtMaterialDeliveryAdj: TcxDBCurrencyEdit;
    Label10: TLabel;
    edtInstallStartDate: TcxDBDateEdit;
    Label11: TLabel;
    Label12: TLabel;
    edtInstallStartActual: TcxDBDateEdit;
    edtInstallStartAdj: TcxDBCurrencyEdit;
    Label13: TLabel;
    edtInstallCompleteDate: TcxDBDateEdit;
    Label15: TLabel;
    edtInstallCompleteActual: TcxDBDateEdit;
    Label1: TLabel;
    edtInstallCompleteAdj: TcxDBCurrencyEdit;
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure datProductJobScheduleAfterPost(DataSet: TDataSet);
  private
    { Private declarations }
    FProjectID: integer;
    FJobID: integer;
    FProductLineID: integer;
    FUserID: string;
    procedure GetScheduleData;
  public
    { Public declarations }
    property JobID: integer read FJobID write FJobID;
    property ProjectID: integer read FProjectID write FProjectID;
    property ProductLineID: integer read FProductLineID write FProductLineID;
    property UserID: string read FUserID write FUserID;
  end;

var
  frmJobScheduleEdit: TfrmJobScheduleEdit;

implementation

{$R *.dfm}

uses udmOperations;

procedure TfrmJobScheduleEdit.acCancelExecute(Sender: TObject);
begin
  datProductJobSchedule.Cancel;
end;

procedure TfrmJobScheduleEdit.acSaveExecute(Sender: TObject);
begin
  if datProductJobSchedule.State in [dsEdit, dsInsert] then datProductJobSchedule.Post;
end;

procedure TfrmJobScheduleEdit.alDBUpdate(Action: TBasicAction; var Handled: Boolean);
begin
  acSave.Enabled :=
    datProductJobSchedule.Active and (datProductJobSchedule.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmJobScheduleEdit.datProductJobScheduleAfterPost(DataSet: TDataSet);
begin
  dmOperations.updJobScheduleJobID.ParamByName('JobID').AsInteger := FJobID;
  dmOperations.updJobScheduleJobID.ExecProc;
  GetScheduleData;
end;

procedure TfrmJobScheduleEdit.GetScheduleData;
begin
  datProductJobSchedule.Close;
  datProductJobSchedule.ParamByName('JobID').AsInteger := FJobID;
  datProductJobSchedule.ParamByName('ProjectID').AsInteger := FProjectID;
  datProductJobSchedule.ParamByName('ProductLineID').AsInteger := FProductLineID;
  datProductJobSchedule.Open;
end;

procedure TfrmJobScheduleEdit.FormClose(Sender: TObject; var Action: TCloseAction);
begin
  if datProductJobSchedule.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
    begin
      datProductJobSchedule.Post;
    end;
  end;
end;

procedure TfrmJobScheduleEdit.FormShow(Sender: TObject);
begin
  GetScheduleData;
end;

end.
