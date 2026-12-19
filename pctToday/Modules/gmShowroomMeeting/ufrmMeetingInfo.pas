unit ufrmMeetingInfo;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, Data.DB, Data.Win.ADODB,
  Vcl.ComCtrls, Vcl.ToolWin, System.Actions, Vcl.ActnList, Datasnap.DBClient,
  Datasnap.Provider, cxGraphics, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxContainer, cxEdit, cxDBEdit, cxTextEdit, cxMaskEdit,
  cxDropDownEdit, cxCalendar, Vcl.StdCtrls, cxMemo, cxSpinEdit, cxTimeEdit,
  JvExExtCtrls, JvExtComponent, JvCaptionPanel, cxPC, System.StrUtils, System.UITypes,
  dxBarBuiltInMenu, dxUIAClasses, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client;

type
  TfrmMeetingInfo = class(TForm)
    dsMeetingInfo: TDataSource;
    pnlToolBar: TPanel;
    alDB: TActionList;
    acSave: TAction;
    acCancel: TAction;
    ToolBar1: TToolBar;
    ToolButton1: TToolButton;
    btnPost: TToolButton;
    btnCancel: TToolButton;
    ToolButton4: TToolButton;
    btnSendInvites: TToolButton;
    dsCancelMeeting: TDataSource;
    cxPageControl1: TcxPageControl;
    tsCancel: TcxTabSheet;
    tsInfo: TcxTabSheet;
    pnlCancelInfo: TJvCaptionPanel;
    Label3: TLabel;
    Label4: TLabel;
    Label2: TLabel;
    edtCancelledBy: TcxDBTextEdit;
    edtCancelledDate: TcxDBDateEdit;
    mCancelledReason: TcxDBMemo;
    pnlMeetingInfo: TJvCaptionPanel;
    Label1: TLabel;
    Label5: TLabel;
    Label6: TLabel;
    Label7: TLabel;
    Label8: TLabel;
    Label14: TLabel;
    Label9: TLabel;
    Label10: TLabel;
    Label11: TLabel;
    Label12: TLabel;
    Label13: TLabel;
    Bevel1: TBevel;
    edtJobNum: TcxDBTextEdit;
    edtPart: TcxDBTextEdit;
    cxDBTextEdit2: TcxDBTextEdit;
    edtJobLocation: TcxDBTextEdit;
    edtContractorName: TcxDBTextEdit;
    mAttendees: TcxDBMemo;
    edtLogginDate: TcxDBDateEdit;
    edtLoggedInBy: TcxDBTextEdit;
    edtAppointmentDate: TcxDBDateEdit;
    edtMeetingtype: TcxDBTextEdit;
    edtMeetingLocation: TcxDBTextEdit;
    cxDBTimeEdit1: TcxDBTimeEdit;
    btnUncancel: TButton;
    ToolButton2: TToolButton;
    btnAdmin: TToolButton;
    datCancelMeeting: TFDQuery;
    qryMeetingInfo: TFDQuery;
    procedure FormShow(Sender: TObject);
    procedure alDBUpdate(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure btnUncancelClick(Sender: TObject);
    procedure btnAdminClick(Sender: TObject);
  private
    FShowroomMeetingID: integer;
    FUserID: String;
    FInfoOrCancel: String;
    FShowroomTourID: integer;
    FAdmin: boolean;
    procedure SetShowroomMeetingID(const Value: integer);
    procedure SetUserID(const Value: String);
    procedure SetInfoOrCancel(const Value: String);
    procedure SetShowroomTourID(const Value: integer);
    procedure SetAdmin(const Value: boolean);
    { Private declarations }
  public
    { Public declarations }
    property InfoOrCancel: String read FInfoOrCancel write SetInfoOrCancel;
    property ShowroomMeetingID: integer read FShowroomMeetingID write SetShowroomMeetingID;
    property ShowroomTourID: integer read FShowroomTourID write SetShowroomTourID;
    property UserID: String read FUserID write SetUserID;
    property Admin: boolean read FAdmin write SetAdmin;
  end;

var
  frmMeetingInfo: TfrmMeetingInfo;

implementation

{$R *.dfm}

uses udmShowroomMeeting;

{ TfrmCancelMeeting }

procedure TfrmMeetingInfo.acCancelExecute(Sender: TObject);
begin
  datCancelMeeting.Cancel;
  Close;
end;

procedure TfrmMeetingInfo.acSaveExecute(Sender: TObject);
begin
  if datCancelMeeting.State in [dsInsert,dsEdit] then datCancelMeeting.Post;
  Close;
end;

procedure TfrmMeetingInfo.alDBUpdate(Action: TBasicAction;
  var Handled: Boolean);
begin
  if (datCancelMeeting.Active)   then
  begin
    acSave.Enabled :=
     ((datCancelMeeting.State in [dsEdit, dsInsert]));

    acCancel.Enabled :=
     ((datCancelMeeting.State in [dsEdit, dsInsert]));
  end;
end;

procedure TfrmMeetingInfo.btnAdminClick(Sender: TObject);
begin
  btnUncancel.Enabled := btnAdmin.Down;
end;

procedure TfrmMeetingInfo.btnUncancelClick(Sender: TObject);
begin
  if (MessageDlg('Un-Cancel Meetnig?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
  begin
    if not(datCancelMeeting.State in [dsEdit]) then
    begin
      datCancelMeeting.Edit;
    end;
    datCancelMeeting.FieldByName('CancelledDate').Clear;
    datCancelMeeting.FieldByName('CancelledBy').Clear;
    datCancelMeeting.FieldByName('CancelledReason').Clear;
    datCancelMeeting.Post;
    Close;
  end;
end;

procedure TfrmMeetingInfo.FormShow(Sender: TObject);
begin
  btnAdmin.Enabled := FAdmin;
  btnUncancel.Enabled := btnAdmin.Down;

  cxPageControl1.HideTabs := True;
  if  ContainsText(FInfoOrCancel, 'cancel') then
  begin
    cxPageControl1.ActivePageIndex := 0;
    pnlToolBar.Visible := True;
    pnlCancelInfo.Visible := True;
    pnlMeetingInfo.Visible := False;
    datCancelMeeting.Close;

    if FShowroomMeetingID <> -2 then
    begin
      datCancelMeeting.SQL.Text :=
        'SELECT '+
        '   ShowroomMeetingID '+
        '  ,CancelledDate '+
        '  ,CancelledBy '+
        '  ,CancelledReason '+
        'FROM ShowroomMeeting '+
        'WHERE ShowroomMeetingID = :ShowroomMeetingID ';

      datCancelMeeting.ParamByName('ShowroomMeetingID').Value := FShowroomMeetingID;
      datCancelMeeting.Open;
    end
    else
    begin
      datCancelMeeting.SQL.Text :=
        'SELECT '+
        '   ShowroomTourID '+
        '  ,CancelledDate '+
        '  ,CancelledBy '+
        '  ,CancelledReason '+
        'FROM ShowroomTour '+
        'WHERE ShowroomTourID = :ShowroomTourID ';
      datCancelMeeting.ParamByName('ShowroomTourID').Value := FShowroomTourID;
      datCancelMeeting.Open;
    end;

    if datCancelMeeting.RecordCount = 1 then
    begin
      datCancelMeeting.Edit;
      datCancelMeeting.FieldByName('CancelledDate').AsDateTime := Now;
      datCancelMeeting.FieldByName('CancelledBy').AsString := FUserID;
      mCancelledReason.SetFocus;
    end;
  end
  else
  begin
    cxPageControl1.ActivePageIndex := 1;
    pnlToolBar.Visible := False;
    pnlCancelInfo.Visible := False;
    pnlMeetingInfo.Visible := True;
    qryMeetingInfo.Close;
    qryMeetingInfo.ParamByName('ShowroomMeetingID').Value := FShowroomMeetingID;
    qryMeetingInfo.Open;
  end;
end;

procedure TfrmMeetingInfo.SetAdmin(const Value: boolean);
begin
  FAdmin := Value;
end;

procedure TfrmMeetingInfo.SetInfoOrCancel(const Value: String);
begin
  FInfoOrCancel := Value;
end;

procedure TfrmMeetingInfo.SetShowroomMeetingID(const Value: integer);
begin
  FShowroomMeetingID := Value;
end;

procedure TfrmMeetingInfo.SetShowroomTourID(const Value: integer);
begin
  FShowroomTourID := Value;
end;

procedure TfrmMeetingInfo.SetUserID(const Value: String);
begin
  FUserID := Value;
end;

end.
