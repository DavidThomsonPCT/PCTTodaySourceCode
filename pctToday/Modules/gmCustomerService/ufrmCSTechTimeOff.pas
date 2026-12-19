unit ufrmCSTechTimeOff;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, PCTPrint, Vcl.ComCtrls, Vcl.ToolWin,
  Vcl.ExtCtrls, System.Actions, Vcl.ActnList, cxGraphics, cxControls,
  cxLookAndFeels, cxLookAndFeelPainters, cxContainer, cxEdit, cxCurrencyEdit,
  cxDBEdit, cxSpinEdit, cxTimeEdit, cxDropDownEdit, cxTextEdit, cxMaskEdit,
  cxCalendar, Vcl.StdCtrls, Data.DB, JvExExtCtrls, JvExtComponent,
  JvCaptionPanel, Data.Win.ADODB, System.UITypes;

type
  TfrmCSTechTimeOff = class(TForm)
    ActionList1: TActionList;
    acSave: TAction;
    acCancel: TAction;
    pnlToolBar: TPanel;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    datTimeOff: TADODataSet;
    dsTimeOff: TDataSource;
    pnlTimeOff: TJvCaptionPanel;
    datTimeOffID: TAutoIncField;
    datTimeOffCSTechnician: TStringField;
    datTimeOffTimeOffDate: TDateTimeField;
    datTimeOffHoursOff: TFloatField;
    datTimeOffTimeOffType: TStringField;
    Label1: TLabel;
    edtCSTechnician: TcxDBTextEdit;
    Label2: TLabel;
    edtTimeOffDate: TcxDBDateEdit;
    Label4: TLabel;
    cbTimeOffType: TcxDBComboBox;
    Label5: TLabel;
    edtTimeOffTime: TcxDBTimeEdit;
    Label3: TLabel;
    edtHoursOff: TcxDBCurrencyEdit;
    procedure ActionList1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
  private
    FID: integer;
    { Private declarations }
  public
    { Public declarations }
    property ID: integer read FID write FID;
  end;

var
  frmCSTechTimeOff: TfrmCSTechTimeOff;

implementation

{$R *.dfm}

uses uDMWorkorder;

procedure TfrmCSTechTimeOff.acCancelExecute(Sender: TObject);
begin
  datTimeOff.Cancel;
end;

procedure TfrmCSTechTimeOff.acSaveExecute(Sender: TObject);
begin
  if datTimeOff.State in [dsEdit, dsInsert] then datTimeOff.Post;
end;

procedure TfrmCSTechTimeOff.ActionList1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled := datTimeOff.Active and (datTimeOff.State in [dsEdit, dsInsert]);
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCSTechTimeOff.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datTimeOff.State in [dsEdit, dsInsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then datTimeOff.Post;
  end;
end;

procedure TfrmCSTechTimeOff.FormShow(Sender: TObject);
begin
  datTimeOff.Close;
  datTimeOff.Parameters.ParamByName('ID').Value := FID;
  datTimeOff.Open;
end;

end.
