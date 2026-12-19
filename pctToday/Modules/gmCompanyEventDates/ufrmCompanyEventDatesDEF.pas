unit ufrmCompanyEventDatesDEF;

interface

uses
  Winapi.Windows, Winapi.Messages, System.SysUtils, System.Variants, System.Classes, Vcl.Graphics,
  Vcl.Controls, Vcl.Forms, Vcl.Dialogs, Vcl.ExtCtrls, JvExExtCtrls,
  JvExtComponent, JvCaptionPanel, FireDAC.Stan.Intf, FireDAC.Stan.Option,
  FireDAC.Stan.Param, FireDAC.Stan.Error, FireDAC.DatS, FireDAC.Phys.Intf,
  FireDAC.DApt.Intf, FireDAC.Stan.Async, FireDAC.DApt, Vcl.ToolWin, Vcl.ActnMan,
  Vcl.ActnCtrls, System.Actions, Vcl.ActnList,
  Vcl.PlatformDefaultStyleActnCtrls, Data.DB, FireDAC.Comp.DataSet,
  FireDAC.Comp.Client, cxGraphics, dxUIAClasses, cxControls, cxLookAndFeels,
  cxLookAndFeelPainters, cxStyles, cxCustomData, cxFilter, cxData,
  cxDataStorage, cxEdit, cxNavigator, dxDateRanges, dxScrollbarAnnotations,
  cxDBData, cxCalendar, cxTextEdit, cxGridCustomTableView, cxGridTableView,
  cxGridDBTableView, cxGridLevel, cxClasses, cxGridCustomView, cxGrid,
  cxColorComboBox, dxColorEdit, cxDropDownEdit, Vcl.StdCtrls;

type
  TfrmCompanyEventDatesDEF = class(TForm)
    JvCaptionPanel1: TJvCaptionPanel;
    datEvents: TFDQuery;
    dsEvents: TDataSource;
    ActionManager1: TActionManager;
    acNew: TAction;
    acSave: TAction;
    acCancel: TAction;
    ActionToolBar1: TActionToolBar;
    tvEvents: TcxGridDBTableView;
    lvEvents: TcxGridLevel;
    grdEvents: TcxGrid;
    tvEventsID: TcxGridDBColumn;
    tvEventsCalendarDays: TcxGridDBColumn;
    tvEventsDescription: TcxGridDBColumn;
    tvEventsColorHex: TcxGridDBColumn;
    tvEventsShape: TcxGridDBColumn;
    Button1: TButton;
    ColorDialog1: TColorDialog;
    Edit1: TEdit;
    procedure ActionManager1Update(Action: TBasicAction; var Handled: Boolean);
    procedure acSaveExecute(Sender: TObject);
    procedure acCancelExecute(Sender: TObject);
    procedure acNewExecute(Sender: TObject);
    procedure FormShow(Sender: TObject);
    procedure FormClose(Sender: TObject; var Action: TCloseAction);
    procedure Button1Click(Sender: TObject);
  private
    function ColorToHex(const color: TColor): string;
    { Private declarations }
  public
    { Public declarations }
  end;

var
  frmCompanyEventDatesDEF: TfrmCompanyEventDatesDEF;

implementation

{$R *.dfm}

uses udmCompanyEvents;

procedure TfrmCompanyEventDatesDEF.acCancelExecute(Sender: TObject);
begin
  datEvents.Cancel;
end;

procedure TfrmCompanyEventDatesDEF.acNewExecute(Sender: TObject);
begin
  if datEvents.State in [dsEdit, dsinsert] then datEvents.Post;
  datEvents.Insert;
end;

procedure TfrmCompanyEventDatesDEF.acSaveExecute(Sender: TObject);
begin
  if datEvents.State in [dsEdit, dsinsert] then datEvents.Post;
end;

procedure TfrmCompanyEventDatesDEF.ActionManager1Update(Action: TBasicAction;
  var Handled: Boolean);
begin
  acSave.Enabled :=
    (datEvents.Active and (datEvents.State in [dsEdit, dsinsert]));
  acCancel.Enabled := acSave.Enabled;
end;

procedure TfrmCompanyEventDatesDEF.Button1Click(Sender: TObject);
begin
  if ColorDialog1.Execute then Edit1.Text := ColorToHex(ColorDialog1.Color);
end;

function TfrmCompanyEventDatesDEF.ColorToHex(const color: TColor): string;
begin
  result := '$' + IntToHex(ColorToRGB(color), 6);
end;

procedure TfrmCompanyEventDatesDEF.FormClose(Sender: TObject;
  var Action: TCloseAction);
begin
  if datEvents.State in [dsEdit, dsinsert] then
  begin
    if (MessageDlg('Save Changes?', mtConfirmation, [mbYes, mbNo], 0) = mrYes) then
      datEvents.Post
    else
      datEvents.Cancel;
  end;
end;

procedure TfrmCompanyEventDatesDEF.FormShow(Sender: TObject);
begin
  datEvents.Close;
  datEvents.Open();
end;

end.
