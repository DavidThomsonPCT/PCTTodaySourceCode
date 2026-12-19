unit ufrmAlerts;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.StdCtrls, Vcl.ExtCtrls,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, Data.Win.ADODB, System.UITypes,
  FireDAC.Stan.Intf, FireDAC.Stan.Option, FireDAC.Stan.Error,
  FireDAC.Stan.Param, FireDAC.DatS, FireDAC.Phys.Intf, FireDAC.DApt.Intf,
  FireDAC.Stan.Async, FireDAC.Comp.Client;

type
  TfrmAlerts = class(TForm)
    pnlAlerts: TJvCaptionPanel;
    btnCabinetware: TButton;
    btnAccelicad: TButton;
    btnCutRite: TButton;
    cmdSendTextAlert: TFDCommand;
    procedure btnCabinetwareClick(Sender: TObject);
    procedure btnAccelicadClick(Sender: TObject);
    procedure btnCutRiteClick(Sender: TObject);
  private
    FUserID: String;
    procedure SetUserID(const Value: String);
    { Private declarations }
  public
    { Public declarations }
    property UserID: String read FUserID write SetUserID;
  end;

var
  frmAlerts: TfrmAlerts;

implementation

{$R *.dfm}

uses udmHelpDeskRequest;

procedure TfrmAlerts.btnAccelicadClick(Sender: TObject);
begin
  if (MessageDlg('Send alert to Helpdesk?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    cmdSendTextAlert.ParamByName('SentBy').Value := FUserID;
    cmdSendTextAlert.ParamByName('AlertSubject').Value := 'Accelicad Alert';
    cmdSendTextAlert.ParamByName('AlertBody').Value := 'Accelicad Crashed Alerts';
    cmdSendTextAlert.Execute();
  end;
end;

procedure TfrmAlerts.btnCabinetwareClick(Sender: TObject);
begin
  if (MessageDlg('Send alert to Helpdesk?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    cmdSendTextAlert.ParamByName('SentBy').Value := FUserID;
    cmdSendTextAlert.ParamByName('AlertSubject').Value := 'Cabinetware Alert';
    cmdSendTextAlert.ParamByName('AlertBody').Value := 'Cabinetware Crashed Alerts';
    cmdSendTextAlert.Execute();
  end;
end;

procedure TfrmAlerts.btnCutRiteClick(Sender: TObject);
begin
  if (MessageDlg('Send alert to Helpdesk?', mtInformation, [mbYes, mbNo], 0) = mrYes) then
  begin
    cmdSendTextAlert.ParamByName('SentBy').Value := FUserID;
    cmdSendTextAlert.ParamByName('AlertSubject').Value := 'CutRite Alert';
    cmdSendTextAlert.ParamByName('AlertBody').Value := 'CutRite Crashed Alerts';
    cmdSendTextAlert.Execute();
  end;
end;

procedure TfrmAlerts.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
